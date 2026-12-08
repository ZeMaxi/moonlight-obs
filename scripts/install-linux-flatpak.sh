#!/usr/bin/env bash
# Build + install Moonlight OBS for Flatpak OBS Studio (com.obsproject.Studio) and, optionally, the native
# Moonlight OBS Sender for this host. Designed for atomic distros (Bazzite, Silverblue/Kinoite, SteamOS...)
# where OBS is a Flatpak and the host has no compiler toolchain.
#
#   ./scripts/install-linux-flatpak.sh                 # build, test and install the OBS plugin
#   ./scripts/install-linux-flatpak.sh --with-sender   # ...and also the native Gaming PC Sender (needs podman)
#   ./scripts/install-linux-flatpak.sh --uninstall     # remove everything this script installed
#
# The plugin is compiled *inside* the OBS Flatpak sandbox (flatpak run --devel) so it links against the exact
# libobs / Qt / FFmpeg your OBS uses. Re-run this script after OBS moves to a new Flatpak runtime.
set -euo pipefail
umask 022

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OBS_APP="com.obsproject.Studio"
PLUGIN_DIR="${HOME}/.var/app/${OBS_APP}/config/obs-studio/plugins/moonlight-obs"
BUILD_DIR="${ROOT_DIR}/build_flatpak"
SENDER_BUILD_DIR="${ROOT_DIR}/build_sender_host"
BIN_DIR="${HOME}/.local/bin"
APP_DIR="${HOME}/.local/share/applications"
ICON_DIR="${HOME}/.local/share/icons/hicolor/512x512/apps"

WITH_SENDER=0
SKIP_TESTS=0
UNINSTALL=0
for arg in "$@"; do
  case "$arg" in
    --with-sender) WITH_SENDER=1 ;;
    --skip-tests) SKIP_TESTS=1 ;;
    --uninstall) UNINSTALL=1 ;;
    -h|--help)
      sed -n '2,12p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//'
      exit 0
      ;;
    *)
      echo "Unknown option: $arg" >&2
      exit 2
      ;;
  esac
done

if [[ "${UNINSTALL}" -eq 1 ]]; then
  rm -rf "${PLUGIN_DIR}"
  rm -f "${BIN_DIR}/moonlight-obs-sender" "${APP_DIR}/moonlight-obs-sender.desktop" \
    "${ICON_DIR}/moonlight-obs-sender.png"
  echo "Removed Moonlight OBS plugin and Sender. (Pairing data in OBS config and Sunshine were left untouched.)"
  exit 0
fi

if ! flatpak info "${OBS_APP}" >/dev/null 2>&1; then
  echo "ERROR: Flatpak OBS Studio (${OBS_APP}) is not installed." >&2
  echo "       For a native (non-Flatpak) OBS use scripts/build-linux.sh instead." >&2
  exit 1
fi

SDK_REF="$(flatpak info "${OBS_APP}" | awk -F': *' '/^ *Sdk:/{print $2}')"
if [[ -z "${SDK_REF}" ]] || ! flatpak info "${SDK_REF}" >/dev/null 2>&1; then
  echo "ERROR: OBS's build SDK (${SDK_REF:-unknown}) is not installed. Install it with:" >&2
  echo "       flatpak install flathub ${SDK_REF:-org.freedesktop.Sdk}" >&2
  exit 1
fi

if [[ ! -f "${ROOT_DIR}/deps/moonlight-common-c/src/Limelight.h" ]]; then
  echo "=== Fetching git submodules ==="
  git -C "${ROOT_DIR}" submodule update --init --recursive
fi

echo "=== Building OBS plugin inside ${OBS_APP} (SDK ${SDK_REF}) ==="
TEST_CMD="true"
if [[ "${SKIP_TESTS}" -eq 0 ]]; then
  TEST_CMD="./moonlight-obs-tests"
fi
flatpak run --devel --filesystem="${ROOT_DIR}" --command=bash "${OBS_APP}" -c "
  set -euo pipefail
  export PKG_CONFIG_PATH=/app/lib/pkgconfig:/app/share/pkgconfig
  cmake -S '${ROOT_DIR}' -B '${BUILD_DIR}' -G Ninja -DCMAKE_BUILD_TYPE=RelWithDebInfo \
    -DCMAKE_PREFIX_PATH=/app -DMOONLIGHT_OBS_BUILD_SENDER=OFF -DMOONLIGHT_OBS_BUILD_TESTS=ON >/dev/null
  cmake --build '${BUILD_DIR}' --parallel
  cd '${BUILD_DIR}'
  echo '=== Running test suite inside the OBS sandbox ==='
  ${TEST_CMD}
  strip --strip-unneeded -o moonlight-obs.stripped.so moonlight-obs.so
"

if pgrep -x obs >/dev/null 2>&1; then
  echo "NOTE: OBS is running; the new plugin is used after you restart OBS."
fi

echo "=== Installing plugin to ${PLUGIN_DIR} ==="
mkdir -p "${PLUGIN_DIR}/bin/64bit"
rm -rf "${PLUGIN_DIR}/data"
# Install via temp file + rename so a running OBS keeps its mapped copy intact
install -m 755 "${BUILD_DIR}/moonlight-obs.stripped.so" "${PLUGIN_DIR}/bin/64bit/.moonlight-obs.so.new"
mv -f "${PLUGIN_DIR}/bin/64bit/.moonlight-obs.so.new" "${PLUGIN_DIR}/bin/64bit/moonlight-obs.so"
cp -a "${ROOT_DIR}/data" "${PLUGIN_DIR}/data"

if [[ "${WITH_SENDER}" -eq 1 ]]; then
  if ! command -v podman >/dev/null 2>&1; then
    echo "ERROR: --with-sender needs podman to compile the native Sender." >&2
    exit 1
  fi
  # shellcheck disable=SC1091
  . /etc/os-release
  case "${ID_LIKE:-} ${ID:-}" in
    *fedora*) IMAGE="registry.fedoraproject.org/fedora:${VERSION_ID%%.*}" ;;
    *)
      echo "ERROR: --with-sender currently supports Fedora-based hosts (Bazzite, Silverblue, Kinoite...)." >&2
      echo "       On Debian/Ubuntu use the .deb, or build with -DMOONLIGHT_OBS_SENDER_ONLY=ON." >&2
      exit 1
      ;;
  esac
  echo "=== Building native Moonlight OBS Sender in ${IMAGE} ==="
  podman run --rm --security-opt label=disable -v "${ROOT_DIR}:/src" -w /src "${IMAGE}" bash -c '
    set -euo pipefail
    dnf -y -q install cmake ninja-build gcc-c++ qt6-qtbase-devel libcurl-devel openssl-devel json-devel >/dev/null 2>&1 || { echo "dnf install failed" >&2; exit 1; }
    cmake -S . -B build_sender_host -G Ninja -DCMAKE_BUILD_TYPE=Release -DMOONLIGHT_OBS_SENDER_ONLY=ON >/dev/null
    cmake --build build_sender_host
    strip --strip-unneeded build_sender_host/moonlight-obs-sender'
  if ldd "${SENDER_BUILD_DIR}/moonlight-obs-sender" | grep -q "not found"; then
    echo "ERROR: Sender is missing host libraries:" >&2
    ldd "${SENDER_BUILD_DIR}/moonlight-obs-sender" | grep "not found" >&2
    exit 1
  fi
  mkdir -p "${BIN_DIR}" "${APP_DIR}" "${ICON_DIR}"
  install -m 755 "${SENDER_BUILD_DIR}/moonlight-obs-sender" "${BIN_DIR}/moonlight-obs-sender"
  sed "s|^Exec=.*|Exec=${BIN_DIR}/moonlight-obs-sender|" \
    "${ROOT_DIR}/packaging/linux/moonlight-obs-sender.desktop" > "${APP_DIR}/moonlight-obs-sender.desktop"
  cp -f "${ROOT_DIR}/assets/app.png" "${ICON_DIR}/moonlight-obs-sender.png"
  echo "Installed Sender: ${BIN_DIR}/moonlight-obs-sender"
  "${BIN_DIR}/moonlight-obs-sender" --status || true
fi

echo "=== Done ==="
echo "Restart OBS Studio, then use Tools -> Moonlight Settings to pair, and Sources -> + -> Moonlight Source."
