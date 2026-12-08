<a href="https://paragontweaks.net"><img src="assets/banner.jpg" alt="Paragon Tweaks" width="100%" /></a>

> Built by **[Paragon Tweaks](https://paragontweaks.net)**. Want full-system FPS, latency, BIOS, and network tuning for your gaming and streaming PCs? Check out **[PTU (Paragon Tweaking Utility)](https://paragontweaks.net/utilities)** at https://paragontweaks.net/utilities.

# <img src="assets/app.png" alt="Moonlight OBS" width="38" align="absmiddle" /> Moonlight OBS

[![Latest Release](assets/badge-release.svg)](https://github.com/Paragon-Tweaks/moonlight-obs/releases/latest)
[![License](https://img.shields.io/badge/License-GPLv3-1f1f1f?style=flat-square&labelColor=111111)](LICENSE)
![Platform](https://img.shields.io/badge/Platform-Windows%2010%2F11%20%26%20Linux%20x64-1f1f1f?style=flat-square&labelColor=111111)
![OBS Studio](https://img.shields.io/badge/OBS%20Studio-31.1%20%2F%2032%20%2F%2033-1f1f1f?style=flat-square&labelColor=111111)
![Languages](https://img.shields.io/badge/Languages-14%20Supported-1f1f1f?style=flat-square&labelColor=111111)
![Plugin Size](https://img.shields.io/badge/Plugin%20Size-1.3%20MB-1f1f1f?style=flat-square&labelColor=111111)

Stream your Gaming PC straight into OBS Studio on your Streaming PC over your local network with **~3 ms delay**, **no capture card**, **no NDI lag**, and **no extra windows to capture**. One installer sets up both your **Gaming PC** and your **Streaming PC** in under 2 minutes.

**[Download Latest Release (`MoonlightOBS-Setup-<version>.exe`)](https://github.com/Paragon-Tweaks/moonlight-obs/releases/latest)** | **[Changelog](CHANGELOG.md)**

One signed Windows installer for both PCs: pick **Gaming PC** to auto-install/tune Sunshine + the native **Moonlight OBS Sender** pairing app (no browser or SSL warnings needed), or **Streaming PC** to install the universal **OBS Studio 31.1 / 32 / 33** plugin.

<table>
  <tr>
    <td align="center" valign="top" width="52%">
      <img src="assets/screenshots/source-properties.png" alt="Moonlight Source Properties in OBS Studio showing 3.1 ms delay" width="100%" /><br />
      <sub><strong>OBS Source Properties &amp; Live 3.1 ms Delay Readout</strong></sub>
    </td>
    <td align="center" valign="top" width="48%">
      <img src="assets/screenshots/host-settings.png" alt="Moonlight OBS Settings for LAN discovery, pairing, and updates" width="100%" /><br />
      <sub><strong>One-Time LAN Discovery, Pairing &amp; Update Settings</strong></sub>
    </td>
  </tr>
  <tr>
    <td align="center" valign="top" width="52%">
      <img src="assets/screenshots/sender-main.png" alt="Moonlight OBS Sender Gaming PC companion app with native PIN pairing and GPU auto-optimizer" width="100%" /><br />
      <sub><strong>Moonlight OBS Sender (Gaming PC Companion App)</strong></sub>
    </td>
    <td align="center" valign="top" width="48%">
      <img src="assets/screenshots/sender-advanced.png" alt="Moonlight OBS Sender Advanced Encoder Tuning preset dropdown" width="100%" /><br />
      <sub><strong>Zero-FPS-Impact GPU Encoder Preset Selector</strong></sub>
    </td>
  </tr>
</table>

---

## Why Use Moonlight OBS?

Most dual-PC streamers either buy a $200+ capture card (which often breaks G-Sync, FreeSync, or high-refresh DSC monitors), run NDI / DistroAV (heavy CPU usage and noticeable delay), or Window Capture a separate Moonlight window (extra frame delay and messy audio routing).

**Moonlight OBS** builds Moonlight directly into OBS as a native video and audio source, and ships with a dedicated Gaming PC pairing and auto-tuning app so you never have to touch Sunshine's web interface.

| Method | Typical Delay | Extra Window? | Gaming PC Load | Capture Card Needed? |
| :--- | :--- | :--- | :--- | :--- |
| **Moonlight OBS** | **~3 to 5 ms** *(3.1 ms tested)* | **No** | **Minimal (GPU encoder)** | **No** |
| Moonlight Window Capture | ~15 to 25 ms | Yes | Minimal (GPU encoder) | No |
| DistroAV / NDI | ~30 to 60 ms | No | High CPU and bandwidth | No |
| Capture Card | ~15 to 40 ms | No | None (breaks VRR / DSC) | Yes ($150 to $400) |

---

## Key Features

- **One Installer for Both PCs**: Run `MoonlightOBS-Setup.exe` on your **Gaming PC** and your **Streaming PC**. It automatically installs Sunshine + **Moonlight OBS Sender** on your Gaming PC, installs the OBS plugin on your Streaming PC, opens the scoped LAN Windows Firewall rules on all network profiles, and starts everything for you.
- **Universal OBS 31.1 / 32 / 33 Support**: Works out of the box on OBS Studio 31.1, 32.x, and 33.x, and automatically switches decoder backends when you update OBS later.
- **No Browser Needed to Pair**: **Moonlight OBS Sender** sits on your Gaming PC, shows your real Ethernet LAN IP, and pops up a 4-digit PIN box the instant OBS clicks Pair. Zero browser tabs, zero SSL warnings, zero manual Sunshine password setup (plus a one-click **Reset Password & Config** button if you ever forgot an old Sunshine login). Works via auto-reloading LAN discovery or direct IP across different subnets and VLANs.
- **Zero-FPS-Impact GPU Auto-Optimizer**: Automatically detects your Gaming PC GPU (NVIDIA, AMD, or Intel) and picks the sharpest dedicated hardware encoder preset (**NVENC P7**, **AMD AMF Quality**, or **Intel QuickSync Slow**) with Spatial AQ / Pre-Analysis off so your gaming FPS stays untouched. Includes a preset dropdown under **Advanced...** and automatically re-tunes Sunshine if you ever upgrade or swap GPUs.
- **No Extra Window**: Add **Moonlight Source** right inside OBS (`Sources -> + -> Moonlight Source`), just like a capture card. Video and game audio stay in sync on the same source, and you can right-click the source directly to open **Pair / Manage Gaming PC**.
- **Tear-Free Direct GPU Decoding with AV1 Safety Guard**: Supports **AV1**, **HEVC (H.265)**, **H.264**, and **10-bit HDR** directly on OBS's exact GPU adapter using a synchronized 8-slot reader-aware zero-copy ring buffer, adaptive frame pacing, and HEVC/AV1 Reference Frame Invalidation (prevents tearing and packet-loss FPS drops), while automatically hiding AV1 on Streaming PC GPUs that cannot hardware-decode it.
- **Made for Dual-PC Gaming**:
  - **Built-In Black-Bar Crop & Stretched Res**: Automatically detects and crops pillarbox or letterbox black bars on the GPU (or use instant 4:3, 5:4, and 16:10 presets) so stretched resolutions fill your OBS canvas cleanly without baked-in black borders.
  - **Keep Audio Playing on Gaming PC** is on by default, so your gaming headset never gets muted.
  - **Keep Games Running on Disconnect** is on by default, so closing OBS or switching scenes never closes your game.
  - **Input Disabled by Default**: Keyboard, mouse, and virtual controller input are turned off on the host so OBS can never interfere with your game.
  - **Auto-Reconnect** picks the stream right back up if your Gaming PC reboots or switches displays.
  - Supports **Stereo, 5.1, and 7.1** audio.
- **Full Windows & Linux Support:** Runs natively on **Windows 10/11 x64** (D3D11 zero-copy + universal FFmpeg 7/8 backends + Win32 Sender) and **Linux x86_64** (VA-API / NVDEC / software system FFmpeg + Qt6 Sender + `.deb` and portable `.tar.gz` packages). Mix and match freely (Windows Gaming PC -> Linux OBS Streaming PC, Linux Gaming PC -> Windows OBS Streaming PC, or same-OS).
- **14 Languages Built In:** Full native localization across the OBS Studio plugin, **Moonlight OBS Sender** (Windows & Linux, with `--lang=<code>` override), and the Windows installer: **English, Deutsch (German), Español (Spanish), Français (French), Italiano (Italian), Português (Brasil), Polski (Polish), Русский (Russian), Українська (Ukrainian), Türkçe (Turkish), 日本語 (Japanese), 한국어 (Korean), 简体中文 (Simplified Chinese), and 繁體中文 (Traditional Chinese)**.
- **Clean GitHub Auto-Updater**:
  - Checks for updates once when OBS starts and shows a popup only when a newer version is out.
  - Click **Dismiss This Version** and it will never pop up for that version again on your PC until the next release comes out.
  - Includes a manual **Check for Updates** button and startup toggle in `Tools -> Moonlight Settings`.

---

## Easy Setup Guide (2 Minutes)

> **Before you start:** Plug both your **Gaming PC** and **Streaming PC** into your router with Ethernet cables (Wi-Fi works, but wired Ethernet gives the lowest delay and zero stutters). You do **not** need to install Sunshine or anything else beforehand; the installer does everything for you.

### Step 1: Install on Your Gaming PC
1. Download **`MoonlightOBS-Setup-<version>.exe`** from the **[Latest Release](https://github.com/Paragon-Tweaks/moonlight-obs/releases/latest)** on your **Gaming PC** and run it.
2. When asked **"Which PC is this?"**, choose **Gaming PC** and click **Next** through to **Finish**.
   - The installer automatically downloads and installs **Sunshine** (the background capture service), tunes your GPU encoder for maximum stream quality with zero gaming FPS loss, sets up Windows Firewall for your home network, and opens the **Moonlight OBS Sender** companion app.
3. Wait a few seconds until **Moonlight OBS Sender** shows a green dot (**Sunshine Ready**).
   - *Already had Sunshine installed from before?* If it shows **Sign in to Sunshine**, type your old Sunshine login once, **or** click **Reset Password & Config** to wipe the old login and set everything up cleanly for you.
4. Leave **Moonlight OBS Sender** open on your Gaming PC while you finish Step 2 and Step 3.

### Step 2: Install on Your Streaming PC (OBS Studio)
1. Close **OBS Studio** on your **Streaming PC**.
2. Download and run that same **`MoonlightOBS-Setup-<version>.exe`** on your **Streaming PC**.
3. When asked **"Which PC is this?"**, choose **Streaming PC** and click **Next** through to **Finish**.
   - *(Portable OBS users: download `moonlight-obs-<version>-windows-x64.zip` instead and extract the `moonlight-obs` folder into `C:\ProgramData\obs-studio\plugins\`.)*
4. Open **OBS Studio** (`31.1`, `32.x`, or `33.x`).

### Step 3: Pair Your Two PCs (One-Time Setup)
1. In OBS Studio on your **Streaming PC**, click **Tools -> Moonlight Settings** in the top menu bar.
2. Wait a couple seconds for your Gaming PC to appear under **Discover & Pair New Host PC**. Click it, then click **Pair Selected Discovered Host...**.
   - *Not showing up automatically (different subnet / VLAN)?* Look at the **LAN IP** shown near the top of **Moonlight OBS Sender** on your Gaming PC (for example `192.168.1.50`), type that IP into **Host IP / Hostname** in OBS, and click **Pair by IP...**.
3. OBS will pop up a **4-digit PIN**.
4. Switch to **Moonlight OBS Sender** on your **Gaming PC**: a PIN entry box will appear automatically. Type those 4 digits in and click **Pair Now**.
5. Done! You can close **Moonlight OBS Sender** now. Sunshine runs silently in the background automatically, even after restarting your PC.

### Step 4: Add Your Gaming PC into OBS
1. In OBS Studio, under **Sources**, click **`+`** -> **Moonlight Source** -> **OK**.
2. Pick your paired PC under **Host PC**, leave **Application** on **Desktop**, and set your preferred **Resolution**, **FPS**, and **Bitrate** (`80` to `150 Mbps` works great on wired Ethernet; leave **Video Codec** on **Auto**).
3. Click **OK**. Your Gaming PC video and game audio will show up right away!
   - *Playing a stretched resolution (4:3, 5:4, 16:10, `1440x1080`, etc.) and seeing black bars on the sides?* Open your Moonlight Source properties -> **Video Settings** -> set **Black Bars / Stretched Res** to **Auto-Crop & Stretch to Fill (Stretched Res)** (or pick a 4:3, 5:4, or 16:10 preset).

### Linux Setup (Ubuntu / Debian `.deb` or Portable `.tar.gz`)
- **Ubuntu / Debian (`.deb`):** Download `moonlight-obs-<version>-x86_64-linux-gnu.deb` from **[Latest Release](https://github.com/Paragon-Tweaks/moonlight-obs/releases/latest)** and install:
  ```bash
  sudo apt install ./moonlight-obs-<version>-x86_64-linux-gnu.deb
  ```
  This installs the OBS Studio plugin (`moonlight-obs.so` + all 14 locales) and the **Moonlight OBS Sender** Qt6 companion app (`moonlight-obs-sender`) for Linux Gaming PCs.
- **Arch / Fedora / SteamOS / Other Distros (Portable `.tar.gz`):** Download `moonlight-obs-<version>-linux-x86_64.tar.gz`, extract it, and run `./install-user.sh` to install the plugin into `~/.config/obs-studio/plugins/moonlight-obs` and `moonlight-obs-sender` into `~/.local/bin`.
- **Flatpak OBS Studio (Bazzite, Fedora Silverblue / Kinoite, SteamOS, or any distro using OBS from Flathub):** The `.deb` / `.tar.gz` plugin cannot load inside the Flatpak sandbox. Build and install it against your Flatpak OBS instead (needs only the matching SDK, e.g. `flatpak install flathub org.freedesktop.Sdk//26.08`):
  ```bash
  git clone --recursive https://github.com/Paragon-Tweaks/moonlight-obs.git && cd moonlight-obs
  ./scripts/install-linux-flatpak.sh                # OBS plugin (Streaming PC)
  ./scripts/install-linux-flatpak.sh --with-sender  # also the native Sender (Gaming PC, uses podman)
  ```
  Restart OBS afterwards. Re-run the script whenever Flathub moves OBS to a new runtime. On Bazzite, install Sunshine with `ujust setup-sunshine` (Flatpak or Homebrew; both are detected by the Sender). Run `moonlight-obs-sender --status` to see the detected Sunshine install, its state, and the LAN IP to type into OBS.
- **Linux Gaming PC Note:** Install [Sunshine](https://github.com/LizardByte/Sunshine/releases) via your distro package (`.deb` / `/usr/bin/sunshine`, `/usr/local/bin/sunshine`, `/opt/sunshine`, or `/snap/bin/sunshine`; `moonlight-obs-sender` verifies system-installed Sunshine binaries before authenticating), then run `moonlight-obs-sender --setup-sunshine` (or launch **Moonlight OBS Sender** from your application menu) to tune your GPU encoder and pair with OBS Studio without touching a browser.

### Quick Questions
- **Do I need to open Moonlight OBS Sender every time I stream?** No. After pairing once, Sunshine starts automatically in the background whenever your Gaming PC boots. You only need to open **Moonlight OBS Sender** again if you want to pair another PC, tweak your hardware encoder preset (**Advanced...**), or click **Reset Password & Config**.
- **Will this hurt my Gaming PC's FPS?** No. Spatial AQ and Pre-Analysis are kept off so video encoding stays strictly on your GPU's separate hardware encoder chip without touching 3D game rendering.
- **Can I still hear my game in my gaming headset?** Yes. **Keep Audio Playing on Gaming PC** is on by default, so your headset and OBS both get game audio at the same time.
- **How do I manage or re-pair hosts later?** Right-click your **Moonlight Source** in OBS and choose **Pair / Manage Gaming PC...**, or open **Tools -> Moonlight Settings**.

---

## Building from Source & Releasing

Requires **Visual Studio 2022 C++ Build Tools** (CMake 3.28+, Windows 10/11 SDK) and **Inno Setup 6** (`winget install JRSoftware.InnoSetup`) to build the `.exe` installer.

```powershell
git clone --recursive https://github.com/Paragon-Tweaks/moonlight-obs.git
cd moonlight-obs
```

### Local Test Build & Installer

Double-click **`scripts\build-unsigned.bat`** or run in PowerShell:

```powershell
# Build universal OBS 31/32/33 plugin + Gaming PC Sender, run FF7 & FF8 tests, and package dist\
.\scripts\build-release.ps1 -Unsigned -NoPublish -AllowDirty

# Install the built universal plugin DLLs straight into C:\ProgramData\obs-studio\plugins\moonlight-obs
.\scripts\install-local.ps1
```

### Building on Linux (Ubuntu 24.04+)

```bash
sudo add-apt-repository -y ppa:obsproject/obs-studio
sudo apt-get update
sudo apt-get install -y obs-studio libsimde-dev cmake ninja-build pkg-config \
  qt6-base-dev libavcodec-dev libavutil-dev libswscale-dev \
  libmbedtls-dev libssl-dev nlohmann-json3-dev libcurl4-openssl-dev libva-dev libdrm-dev

./scripts/build-linux.sh
```

This configures, compiles `moonlight-obs.so` and `moonlight-obs-sender`, runs the full automated verification suite (including all 14 locale parity checks), and outputs `.deb` and portable `.tar.gz` packages into `dist/`.

### Signed Release & Publish

Official releases are code-signed locally with a Sectigo USB token (`signtool.exe`), Inno Setup 6, and GitHub CLI (`gh`):

- **`scripts\build-signed-local.bat`**: Builds, tests (FFmpeg 7 + FFmpeg 8), signs all binaries and the installer, and packages locally into `dist\` without publishing.
- **`scripts\build-and-release.bat`**: Builds, tests, signs, pushes the `v<version>` tag, and publishes the GitHub Release (`MoonlightOBS-Setup-<version>.exe`, portable `.zip`, and `SHA256SUMS.txt`).

GitHub Actions ([`.github/workflows/release.yml`](.github/workflows/release.yml)) automatically builds and runs the full test suite on **Windows x64** (both FFmpeg 7 / OBS 31-32 and FFmpeg 8 / OBS 33) and **Ubuntu 24.04 Linux x86_64** on every push to `main` and pull request. Tag pushes do not overwrite signed releases.

---

## Credits

Moonlight OBS is built on open-source work from:

- **[moonlight-common-c](https://github.com/moonlight-stream/moonlight-common-c)** and **[moonlight-qt](https://github.com/moonlight-stream/moonlight-qt)** (Moonlight Game Streaming Project)
- **[Sunshine](https://github.com/LizardByte/Sunshine)** (LizardByte)
- **[OBS Studio](https://github.com/obsproject/obs-studio)** and **`obs-plugintemplate`**
- **[DistroAV](https://github.com/DistroAV/DistroAV)**
- **[pugixml](https://github.com/zeux/pugixml)** and **[mjansson/mdns](https://github.com/mjansson/mdns)**

## License

Copyright (c) 2026 Tulantro LLC (Paragon Tweaks) - @TheTulantro @ParagonTweaks.

Licensed under the **GNU General Public License v3.0 or later** (`GPL-3.0-or-later`). See [LICENSE](LICENSE) for the full text.
