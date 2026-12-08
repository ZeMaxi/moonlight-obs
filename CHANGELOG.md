# Changelog

All notable changes to **Moonlight OBS** are documented here.

## [Unreleased]

### Flatpak OBS & Atomic Distro Support (Bazzite, Silverblue/Kinoite, SteamOS)
- **Flatpak OBS Studio Plugin Install:** Added `scripts/install-linux-flatpak.sh`, which compiles the plugin *inside* the `com.obsproject.Studio` Flatpak sandbox (`flatpak run --devel`) against OBS's own libobs, Qt and FFmpeg, runs the full test suite there, and installs to `~/.var/app/com.obsproject.Studio/config/obs-studio/plugins/moonlight-obs`. `--with-sender` also builds a native host Sender in a matching Fedora podman container; `--uninstall` removes both.
- **Sender Finds Flatpak & Homebrew Sunshine:** The Linux Sender now detects Sunshine installed as the Flathub Flatpak (`dev.lizardbyte.app.Sunshine`, config in `~/.var/app/.../config/sunshine`, unit `app-dev.lizardbyte.app.Sunshine.service`) or via Homebrew (`homebrew.sunshine.service`), as used by Bazzite's `ujust setup-sunshine`. Flatpak Sunshine processes are verified through their sandbox `.flatpak-info` app ID in addition to the existing socket-UID checks and SPKI TLS pinning.
- **Sender-Only Build Option:** New `-DMOONLIGHT_OBS_SENDER_ONLY=ON` CMake option builds just `moonlight-obs-sender` (Qt6 + libcurl + OpenSSL, no libobs/FFmpeg).
- **`moonlight-obs-sender --status`:** Read-only diagnostics printing the detected Sunshine install, service state and LAN IP.
- **Toolchain Fixes:** Builds on OpenSSL 4.0 (`const X509_PUBKEY*`) and GCC 16 (`-Wfree-nonheap-object` false positive on braced `std::vector<std::string>` temporaries).

## [0.3.0] - 2026-12-08

### Full Linux Support (OBS Studio Plugin + Gaming PC Sender)
- **Native Linux OBS Studio Plugin (`moonlight-obs.so`):** Full Linux x86_64 support for OBS Studio 31.1 / 32.x / 33.x using in-process system FFmpeg decoding (**VA-API** -> **NVDEC/CUDA** -> multi-threaded software fallback), OpenGL BGRA rendering, CPU black-bar/stretched-res auto-crop, POSIX `getifaddrs()` multi-NIC mDNS LAN discovery, `libcurl` HTTPS update checking, and MbedTLS 2.28 / 3.x dual compatibility.
- **Native Linux Gaming PC Companion App (`moonlight-obs-sender`):** Flat-dark Qt6 Gaming PC companion app matching the Windows Sender UI and security model: `/proc/net/tcp` socket-UID + canonical `/proc/<pid>/exe` loopback listener verification and SPKI SHA-256 TLS pinning to `~/.config/sunshine/credentials/cacert.pem` before sending Sunshine credentials, `libcurl` loopback HTTPS pairing/unpair/cancel and first-run password-claim API (`POST /api/password`, no CLI passwords), GET+merge+POST `/api/config` preservation, `systemd --user` unit enablement + double-forked detached launch, `/sys/class/drm` + `lspci` GPU detection, `~/.config/sunshine/sunshine.conf` NVENC/VA-API tuning with `origin_web_ui_allowed = pc`, and `0600`/`0700` symlink-safe credential storage.
- **Linux Packaging & CI:** Added `scripts/build-linux.sh` and Ubuntu 24.04 CI in `.github/workflows/release.yml`, producing Debian/Ubuntu `.deb` packages (`moonlight-obs` plugin + all 14 locales + `moonlight-obs-sender` + `.desktop` launcher + icon) and portable `.tar.gz` bundles with `install-user.sh` for Arch, Fedora, SteamOS, and other distros.

### 14-Language Localization (i18n)
- **OBS Studio Plugin & Moonlight OBS Sender (Windows & Linux):** Localized OBS source properties, host settings, pairing, and update dialogs plus the Windows and Linux **Moonlight OBS Sender** UI (including encoder preset labels/details and confirmation dialogs) into **14 native languages**: English (`en-US`), German (`de-DE`), Spanish (`es-ES`), French (`fr-FR`), Italian (`it-IT`), Brazilian Portuguese (`pt-BR`), Polish (`pl-PL`), Russian (`ru-RU`), Ukrainian (`uk-UA`), Turkish (`tr-TR`), Japanese (`ja-JP`), Korean (`ko-KR`), Simplified Chinese (`zh-CN`), and Traditional Chinese (`zh-TW`).
- **Automatic Locale Detection & Override:** OBS plugin follows OBS Studio's configured language automatically; Windows and Linux Sender auto-detect the OS display language and support `--lang=<code>` (e.g., `--lang=tr`, `--lang=de`, `--lang=zh-CN`).
- **Multilingual Windows Installer:** Added 12 native Inno Setup installer languages (`English`, `German`, `Spanish`, `French`, `Italian`, `Brazilian Portuguese`, `Polish`, `Russian`, `Ukrainian`, `Turkish`, `Japanese`, `Korean`) with translated role selection prompts while installing all 14 OBS plugin locale files.
- **Automated Locale Verification:** Added automated parity tests validating 100% key coverage across all 14 OBS `.ini` files and all 14 Sender string tables.

**Full Changelog**: https://github.com/Paragon-Tweaks/moonlight-obs/compare/v0.2.2...v0.3.0

---

## [0.2.2] - 2026-12-07

### In-App Auto-Updater Fix
- **Fixed One-Click Installer Download Redirects:** Fixed the OBS in-app updater falsely rejecting GitHub Releases download redirects (`release-assets.githubusercontent.com`) with `"Update download was redirected to an untrusted location"` when GitHub's signed Azure SAS query string contained `%2F` (`application%2Foctet-stream`). Encoded path-traversal checks (`%2e`, `%2f`, `%5c`) are now scoped strictly to the host and path portion before `?` / `#`, while full HTTPS host pinning, Authenticode verification (`CN=London Green`), and file-lock protection remain enforced.

**Full Changelog**: https://github.com/Paragon-Tweaks/moonlight-obs/compare/v0.2.1...v0.2.2

---

## [0.2.1] - 2026-12-07

### Pairing Reliability Improvements
- **Instant PIN Prompts on Unfocused Gaming PCs:** Fixed a 15-second background polling stall in **Moonlight OBS Sender** so the 4-digit PIN box pops up within ~1.5 seconds even when Sender is open behind a game or desktop (and polls every 4 seconds when minimized).
- **Newest Request Selection & Zombie PIN Cleanup:** Fixed **Moonlight OBS Sender** selecting the oldest stale pending pairing entry instead of the newest active request after a retry. Sender now refreshes `/api/pin` right before submitting your PIN (strictly matched by client IP so concurrent LAN pairings can never cross-submit) and automatically cleans up older stale same-IP entries on Pair and Cancel.
- **Clear HTTP 409 Duplicate-Session Recovery:** If a previous pairing dialog was closed in OBS while Sunshine still holds that session open (HTTP 409), OBS now shows clear guidance to click **Cancel** on the PIN prompt in **Moonlight OBS Sender** and click **Try Again**.
- **Faster Refused-Port Detection on Windows:** Fixed Windows Winsock `select()` missing `exceptfds` on non-blocking TCP connects and added a shared `addrinfo` deadline, so stopped/refused hosts fail fast with an accurate `Connection refused` message instead of stalling until timeout.
- **Stage 5 HTTPS Retry & Loopback Resilience:** Added bounded 3x retry (250 ms cancellable backoff with full pinned-cert enforcement) on Stage 5 HTTPS `pairchallenge`, single retry on Stage 0 `ConnectFailed`, WinHTTP keep-alive retry on Sunshine restarts (re-verifying the Sunshine service PID first), automatic one-time `sender.dat` reload on 401, and preserved green success feedback banners across post-action polls.

### Unpair & Installer UX Polish
- **Clear Unpair Ownership:** Kept the **Unpair** button on the Gaming PC (**Moonlight OBS Sender**, where Sunshine actually revokes paired clients) and replaced the misleading **Remove** button in OBS Settings with a **`How to unpair?`** hover tooltip. Once unpaired on the Gaming PC, OBS automatically moves that PC out of **Paired Gaming PCs** into **Discover & Pair New Gaming PC** as `Ready to Pair` (with a right-click **Forget Offline PC...** option for permanently retired offline PCs).
- **Installer Role Selection:** Defaulted fresh installs to **Streaming PC** and moved **Install both roles on this PC (for testing)** to a separate checkbox at the bottom of the role page (with `/ROLE=streaming|gaming|both` CLI support).
- **OBS Settings & Sender Polish:** Fixed the top Paired table not clearing when removing the last host, improved contrast for muted dark-theme labels in OBS Settings and Update dialogs, fixed clipped table headers, fixed Sender listbox selection tracking by UUID instead of list index, and added safe detached worker shutdown in Sender.

### Video Pacing & Reconnect Stability
- **Accurate Deferred D3D11 Zero-Copy Timestamps:** Deferred GPU frames now preserve their true blt-submit arrival time instead of getting stamped back-to-back with the next frame, keeping adaptive jitter estimation and FIFO pacing accurate.
- **Smoother Matched-FPS Cadence:** Added guarded single-frame-per-tick FIFO advancement when Gaming PC FPS matches OBS FPS to reduce boundary duplicate+drop micro-judder while keeping 120 / 144 / 240 FPS -> 60 FPS downsampling and Lowest Latency mode untouched.
- **Audio-Aware Stall Watchdog & Clean Pacing Resets:** Extended the video stall recycle timeout from 8 s to 25 s (with periodic 5 s IDR nudges) while real non-PLC audio packets are flowing so static desktops, UAC prompts, and loading screens do not trigger false reconnects, while dead links still recycle in 8 s. Also resets stale adaptive delay on reconnect, on CPU fallback, and flushes unlatched GPU FIFO slots on `DisconnectKeepLast`.

**Full Changelog**: https://github.com/Paragon-Tweaks/moonlight-obs/compare/v0.2.0...v0.2.1

---

## [0.2.0] - 2026-12-07

### Universal OBS Studio 31.1 / 32 / 33 Support
- Works out of the box on **OBS Studio 31.1, 32.x, and 33.x** from a single install by automatically loading the matching **FFmpeg 7** (OBS 31-32) or **FFmpeg 8** (OBS 33) decoder backend.
- Updating OBS later no longer breaks your Moonlight Source.

### New Gaming PC Companion App (`Moonlight OBS Sender`)
- **One Installer for Both PCs:** Run `MoonlightOBS-Setup-0.2.0.exe` on your **Gaming PC** to auto-install and tune Sunshine alongside the new flat-dark native **Moonlight OBS Sender** app (~700 KB, zero extra runtimes), or pick **Streaming PC** to install the universal OBS plugin.
- **No Browser Needed to Pair:** Displays your real Ethernet LAN IP and pops up a 4-digit PIN box as soon as OBS clicks Pair (no browser tabs, no SSL warnings, no manual Sunshine password setup).
- **Zero-FPS-Impact GPU Auto-Optimizer:** Automatically detects NVIDIA, AMD, and Intel GPUs, keeps CUDA/3D shaders untouched (Spatial AQ and Pre-Analysis off), and defaults to the slowest dedicated hardware encoder preset (**NVENC P7**, **AMD AMF Quality**, **Intel QuickSync Slow**) for maximum stream sharpness. Includes a custom preset dropdown under **Advanced...** (`Auto`, `P7` down to `P1` on NVIDIA, plus matching AMD/Intel presets) and automatic re-tuning if you ever swap GPUs.
- **One-Click Reset:** Added a **Reset Password & Config** button for Gaming PCs with forgotten Sunshine web passwords.

### Built-In Black Bars & Stretched Resolution Support
- Added **Black Bars / Stretched Res** under **Moonlight Source -> Video Settings** so stretched resolutions (`1440x1080`, `1720x1080`, `1280x960`, 16:10, etc.) no longer show baked-in black pillarboxes when stretching to fill OBS.
- Includes zero-stall GPU **Auto-Crop Black Bars (Match Active Video Size)**, **Auto-Crop & Stretch to Fill (Stretched Res)**, and instant **4:3**, **5:4**, and **16:10** crop/stretch presets (supports both SDR BGRA8 and HDR10 RGBA16F).

### Performance, Frame Pacing & Tear-Free GPU Pipeline
- Upgraded the D3D11 zero-copy path to a **reader-aware 8-slot ring buffer** with non-spinning GPU completion sync, eliminating screen tearing and stalls.
- Added an **adaptive 4-frame FIFO** paced on OBS's video tick with audio timestamp sync, plus true fractional framerate support (`59.94`, `119.88`, etc.).
- Added **GPU hardware decode capability gating** (automatically hides AV1 on Streaming PC GPUs without hardware AV1 decode and falls back cleanly for unsupported HEVC 10-bit profiles), faster corrupt-frame IDR recovery, live `[Host Encode Slow]` diagnostics, and Opus packet-loss silence concealment.
- Added automatic background discovery/polling backoff while streaming to keep idle CPU near zero.

### Networking & OBS Workflow Polish
- Added **Direct IP cross-subnet / VLAN** probing and pairing alongside auto-reloading LAN discovery tables.
- Right-click any **Moonlight Source** in OBS and click **Pair / Manage Gaming PC...** to open host settings directly.
- Added custom transparent multi-size **Moonlight OBS** app icons across the installer and Sender.

### Security Hardening
- **Pinned Sunshine Installer:** Downloads official Sunshine `v2026.914.233613` with strict SHA-256 verification before running.
- **Scoped Windows Firewall Rules:** Gaming PC rules are scoped strictly to `sunshine.exe` and private LAN ranges (`10/8`, `172.16/12`, `192.168/16`, `169.254/16`) across all network profiles (`profile=any`), keeping Public Ethernet adapters and cross-subnet/VLAN setups working while blocking public internet sources.
- **Loopback-Only Pairing & Hardened Credentials:** Explicitly sets `origin_pin_allowed = pc` (including on upgrades), protects `C:\ProgramData\MoonlightOBS` with locked-down ACLs + per-user DPAPI migration, uses junction-safe uninstall cleanup, verifies the local Sunshine service process before authenticating, and enforces pinned mutual-TLS certificate verification on OBS host updates.
- **Verified Auto-Updater & Hardened Binaries:** Auto-updater restricts downloads to official GitHub HTTPS release hosts, verifies Authenticode signatures (with chain revocation and exact publisher matching) under a file lock before launch, and builds all binaries with `/guard:cf`, `/CETCOMPAT`, and `/sdl`.

**Full Changelog**: https://github.com/Paragon-Tweaks/moonlight-obs/compare/v0.1.0...v0.2.0
