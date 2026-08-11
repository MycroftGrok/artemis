# Artemis Qt — ArmadaOS ARM64

This fork of [Artemis Qt](https://github.com/wjbeckett/artemis) is an enhanced client for [Apollo](https://github.com/ClassicOldSong/Apollo), [Sunshine](https://github.com/LizardByte/Sunshine), and NVIDIA GameStream-compatible servers. It brings Artemis Android features to native Linux, with **ArmadaOS on the AYN Odin 3 Ultra as the primary development target**.

Artemis Qt remains based on [Moonlight Qt](https://github.com/moonlight-stream/moonlight-qt). Platform work is prioritized in this order:

1. **ArmadaOS ARM64** — primary target, tested on the Odin 3 Ultra
2. **Bazzite** — planned after the ArmadaOS client is stable
3. **CachyOS** — planned after the ArmadaOS client is stable

> **Development status:** the ArmadaOS port is experimental. The installer builds a native `aarch64` Flatpak locally on the handheld so it does not rely on FEX or modify ArmadaOS's immutable system image.

## Install on ArmadaOS

On the Odin 3 Ultra, switch to **Desktop Mode**, open **Konsole**, paste this single command, and press Enter:

```bash
curl -fsSL https://raw.githubusercontent.com/MycroftGrok/artemis/armadaos-port/scripts/install-armadaos.sh | bash
```

The installer automatically:

- verifies that the device is running ARM64 ArmadaOS or compatible Fedora Linux;
- installs the Flatpak build environment in the user account;
- downloads the latest `armadaos-port` source and pinned submodules;
- builds Artemis natively for ARM64 with H.264, HEVC, AV1, V4L2, Vulkan, DRM, and VA-API support;
- installs the application and desktop launcher; and
- launches Artemis when installation finishes.

No system packages are layered and no development setup is required. Re-run the same command to rebuild and update Artemis.

After installation, launch Artemis from the application menu or run:

```bash
artemis
```

Install without launching afterward:

```bash
curl -fsSL https://raw.githubusercontent.com/MycroftGrok/artemis/armadaos-port/scripts/install-armadaos.sh | bash -s -- --no-launch
```

Remove Artemis:

```bash
curl -fsSL https://raw.githubusercontent.com/MycroftGrok/artemis/armadaos-port/scripts/install-armadaos.sh | bash -s -- --uninstall
```

## 🎮 ArmadaOS / Odin 3 Ultra

This fork is being developed **ArmadaOS-first**, with the **AYN Odin 3 Ultra** as the primary ARM64 Linux target.

The goal is a native Artemis Qt client for Apollo on ArmadaOS with no FEX/x86 emulation required. Bazzite and CachyOS support follow after the ArmadaOS build is stable.

### One-command install

On the Odin 3 Ultra, boot ArmadaOS, open **Konsole**, paste this command, and press Enter:

```bash
curl -fsSL https://raw.githubusercontent.com/MycroftGrok/artemis/armadaos-port/scripts/install-armadaos.sh -o /tmp/artemis-armadaos-install.sh && bash /tmp/artemis-armadaos-install.sh
```

The installer automatically:

- verifies native ARM64 ArmadaOS/Fedora
- configures the user Flathub remote
- installs Flatpak Builder and the required KDE SDK/runtime
- downloads the current `armadaos-port` build recipe
- builds Artemis natively for ARM64
- installs Artemis as a per-user Flatpak
- creates an `artemis` terminal launcher
- launches Artemis when installation completes

To discard a previous build cache and rebuild from scratch:

```bash
curl -fsSL https://raw.githubusercontent.com/MycroftGrok/artemis/armadaos-port/scripts/install-armadaos.sh -o /tmp/artemis-armadaos-install.sh && bash /tmp/artemis-armadaos-install.sh --clean
```

## 🙏 Attribution

Artemis Qt is built upon the excellent foundation of [**Moonlight Qt**](https://github.com/moonlight-stream/moonlight-qt) by the [Moonlight Team](https://github.com/moonlight-stream). We extend our sincere gratitude to the original developers for creating such a robust and well-architected streaming client.

**Key Credits:**
- **Core streaming technology** - [Moonlight Qt](https://github.com/moonlight-stream/moonlight-qt)
- **Enhanced features inspiration** - [Artemis Android](https://github.com/ClassicOldSong/moonlight-android) by [ClassicOldSong](https://github.com/ClassicOldSong)
- **Server compatibility** - [Apollo](https://github.com/ClassicOldSong/Apollo) and [Sunshine](https://github.com/LizardByte/Sunshine) projects

[![ArmadaOS branch](https://img.shields.io/badge/primary%20target-ArmadaOS%20ARM64-blue)](https://github.com/MycroftGrok/artemis/tree/armadaos-port)
[![Device](https://img.shields.io/badge/test%20device-AYN%20Odin%203%20Ultra-blue)](https://github.com/MycroftGrok/artemis/tree/armadaos-port)

## 💖 Support the Project

If you find Artemis Qt useful and want to support continued development, you can:

[![ko-fi](https://ko-fi.com/img/githubbutton_sm.svg)](https://ko-fi.com/wjbeckett)

Your support helps cover development time, testing on multiple platforms, and keeping the project maintained. Every contribution, no matter how small, is greatly appreciated! 🙏

**Other ways to support:**
- ⭐ **Star the repository** to show your appreciation
- 🐛 **Report bugs** and help improve the experience for everyone
- 🔄 **Share Artemis** with other gamers and streamers
- 💻 **Contribute code** or documentation improvements

## ✨ Artemis Features

Artemis Qt includes all the features of Moonlight Qt, plus these enhanced capabilities:

### 🎯 Phase 1 (Foundation) - Complete
- **📋 Clipboard Sync** - Seamlessly sync clipboard content between client and server - ✅ **COMPLETE**
- **⚡ Server Commands** - Execute custom commands on the Apollo/Sunshine server - ✅ **COMPLETE**
- **🔐 OTP Pairing** - One-Time Password pairing for enhanced security - ✅ **COMPLETE**
- **🎮 Quick Menu** - In-stream overlay menu for easy access to controls - ✅ **COMPLETE**

### 🎮 Phase 2 (Client Controls) - Complete
- **🖥️ Fractional Refresh Rate** - Client-side control for custom refresh rates (e.g., 90Hz, 120Hz) - ✅ **COMPLETE**
- **📐 Resolution Scaling** - Client-side resolution scaling for better performance - ✅ **COMPLETE**
- **🖼️ Virtual Display Control** - Choose whether to use virtual displays - ✅ **COMPLETE**

### 🆕 Phase 3 (UUID & Modern Features) - Complete
- **🆔 UUID-Based App Launching** - Modern app identification system for Apollo/Sunshine servers - ✅ **COMPLETE**
- **🔄 Automatic Fallback** - Seamlessly falls back to legacy app IDs when UUIDs unavailable - ✅ **COMPLETE**
- **🎨 Visual Rebranding** - Official Artemis icons and art:// protocol compatibility with Apollo Android - ✅ **COMPLETE**
- **🚀 Development Builds** - Automated development builds with changelogs for all platforms - ✅ **COMPLETE**

### 🚀 Phase 4 (Advanced) - In Progress
- **📱 App Ordering** - Custom app ordering without compatibility mode
- **🔍 Permission Viewing** - View and manage server-side permissions - ✅ **COMPLETE**
- **🎯 Input-Only Mode** - Stream input without video for remote control scenarios

## Handheld-first Linux client

The current port is being developed first for the **AYN Odin 3 Ultra running ArmadaOS**, a Fedora bootc distribution for ARM handhelds that can be installed alongside Android. The client is built natively for `aarch64`; FEX is not used.

Primary handheld goals include:

- native Snapdragon/Adreno hardware video decoding;
- stable KDE Wayland and Gamescope operation;
- Odin built-in controller support;
- touchscreen, keyboard, mouse, vibration, and motion input where supported;
- efficient H.264, HEVC, and AV1 streaming; and
- direct compatibility with Apollo-specific Artemis features.

The inherited embedded UI, touch navigation, power-conscious rendering, and gamepad shortcuts remain available for Steam Deck-style interfaces.

## 🎮 Keyboard and Gamepad Shortcuts

### Quick Menu Toggle

**Keyboard:** `Ctrl + Alt + Shift + \`

**Gamepad:** `Select + L1 + R1 + Y`

> **💡 Pro Tip:** The Quick Menu provides instant access to clipboard sync, server commands, streaming controls, and more - all without leaving your game!

### Other Shortcuts

**Keyboard Shortcuts** (All require `Ctrl + Alt + Shift` prefix):
- `\` - **Toggle Quick Menu** (NEW!)
- `Q` - Quit stream
- `E` - Quit stream and exit application
- `S` - Toggle performance stats overlay
- `X` - Toggle fullscreen
- `M` - Toggle mouse capture mode
- `Z` - Toggle input capture
- `C` - Toggle cursor visibility
- `V` - Paste clipboard text
- `L` - Toggle pointer region lock
- `D` - Minimize window

**Gamepad Shortcuts:**
- `Select + L1 + R1 + Y` - **Toggle Quick Menu** (NEW!)
- `Start + Select + L1 + R1` - Quit stream
- `Select + L1 + R1 + X` - Toggle performance stats overlay
- Long press `Start` - Toggle mouse emulation mode

> **Note:** The Quick Menu provides easy access to clipboard sync, server commands, and other streaming controls during your session.

## Platform support

**Primary development target:**

- **ArmadaOS ARM64** — native local Flatpak build for the Odin 3 Ultra using the one-command installer above

**Planned secondary targets:**

- **Bazzite** — after ArmadaOS functionality is stable
- **CachyOS** — after ArmadaOS functionality is stable

**Inherited upstream targets:**

- Windows x64 and ARM64
- macOS universal builds
- Linux x86-64
- Steam Deck

Upstream development releases remain available from the [original Artemis Qt releases page](https://github.com/wjbeckett/artemis/releases). Those builds are not the ArmadaOS port.

### macOS installation notes
Development builds may show "Artemis.app is damaged" due to macOS security features. To fix this:

**Option 1 (Recommended):**
```bash
# Remove quarantine attributes
xattr -cr /path/to/Artemis.app
```

**Option 2:**
1. Go to **System Preferences** > **Security & Privacy** > **General**
2. Click **"Allow Anyway"** when prompted about Artemis
3. Try launching the app again

This is normal for development builds and doesn't indicate actual damage to the application.  

> **🔥 Latest Development Features:**
> - **🖥️ Windows ARM64 Support** - Native builds for Windows on ARM devices
> - **🎮 Enhanced Quick Menu** - New keyboard (`Ctrl+Alt+Shift+\`) and gamepad shortcuts (`Select+L1+R1+Y`)
> - Permission viewing from the client
> - Complete Artemis rebranding with official icons and art:// protocol support
> - UUID-based app launching for modern Apollo/Sunshine servers
> - Enhanced error handling and logging
> - Improved compatibility with latest server versions

## 🎮 Moonlight Features (Inherited)
 - Hardware accelerated video decoding on Windows, Mac, and Linux
 - H.264, HEVC, and AV1 codec support (AV1 requires Sunshine and a supported host GPU)
 - YUV 4:4:4 support (Sunshine only)
 - HDR streaming support
 - 7.1 surround sound audio support
 - 10-point multitouch support (Sunshine only)
 - Gamepad support with force feedback and motion controls for up to 16 players
 - Support for both pointer capture (for games) and direct mouse control (for remote desktop)
 - Support for passing system-wide keyboard shortcuts like Alt+Tab to the host

## Building and development

### ArmadaOS user installation

Use the one-command installer at the top of this README. It builds and installs the native ARM64 Flatpak without changing the bootc system image.

### Developer checkout

```bash
git clone --branch armadaos-port https://github.com/MycroftGrok/artemis.git
cd artemis
git submodule update --init --recursive
```

For a direct native development build on a mutable Fedora system, install the dependencies below and run the corrected Artemis project file:

```bash
qmake6 artemis.pro CONFIG+=release CONFIG+=disable-prebuilts
make -j$(nproc)
```

The resulting Linux executable is `app/artemis`.

### Manual Build Requirements

#### All Platforms
- **Qt 6.7+** (Qt 6.8+ recommended)
- **FFmpeg 4.0+**
- **SDL2** and **SDL2_ttf**
- **OpenSSL**
- **Opus codec**

#### Platform-Specific Requirements

**Windows:**
- Visual Studio 2022 with MSVC
- 7-Zip (for packaging)

**macOS:**
- Xcode 14+
- Homebrew: `brew install qt6 ffmpeg opus sdl2 sdl2_ttf create-dmg`

**Linux:**
```bash
# Ubuntu/Debian
sudo apt install qt6-base-dev qt6-declarative-dev libqt6svg6-dev \
  qml6-module-qtquick-controls qml6-module-qtquick-templates \
  qml6-module-qtquick-layouts libegl1-mesa-dev libgl1-mesa-dev \
  libopus-dev libsdl2-dev libsdl2-ttf-dev libssl-dev \
  libavcodec-dev libavformat-dev libswscale-dev libva-dev \
  libvdpau-dev libxkbcommon-dev wayland-protocols libdrm-dev

# Fedora/RHEL
sudo dnf5 install qt6-qtbase-devel qt6-qtdeclarative-devel \
  qt6-qtsvg-devel openssl-devel SDL2-devel SDL2_ttf-devel \
  ffmpeg-devel libva-devel libvdpau-devel opus-devel \
  pulseaudio-libs-devel alsa-lib-devel libdrm-devel
```

### Build Commands
```bash
# Initialize submodules
git submodule update --init --recursive

# Configure and build
qmake6 artemis.pro CONFIG+=release CONFIG+=disable-prebuilts
make -j$(nproc)  # Linux
make -j$(sysctl -n hw.ncpu)  # macOS
nmake  # Windows
```

## 🎮 Features Comparison

| Feature | Moonlight Qt | Artemis Qt |
|---------|--------------|------------|
| GameStream/Sunshine Support | ✅ | ✅ |
| Hardware Video Decoding | ✅ | ✅ |
| HDR Streaming | ✅ | ✅ |
| 7.1 Surround Sound | ✅ | ✅ |
| Multi-touch Support | ✅ | ✅ |
| **Clipboard Sync** | ❌ | ✅ |
| **Server Commands** | ❌ | ✅ |
| **OTP Pairing** | ❌ | ✅  |
| **Quick Menu** | ❌ | ✅ |
| **Fractional Refresh Rates** | ❌ | ✅ |
| **Resolution Scaling** | ❌ | ✅ |
| **Virtual Display Control** | ❌ | ✅ |
| **UUID-Based App Launching** | ❌ | ✅ |
| **Development Builds** | ❌ | ✅ |
| **Permission Viewing** | ❌ | ✅ |
| **Custom App Ordering** | ❌ | 📋 |
| **Input-Only Mode** | ❌ | 📋 |

Legend: ✅ Available, 🚧 In Development, 📋 Planned

## 🆕 What's New

### Recent Improvements
- **Windows ARM64 Support** - ✨ **NEW!** Native ARM64 builds for Windows on ARM devices (Surface Pro X, Copilot+ PCs)
- **🎮 Enhanced Quick Menu** - Improved keyboard shortcut (`Ctrl+Alt+Shift+\`) and gamepad combo (`Select+L1+R1+Y`)
- **Permission Viewing** - View server-side permissions for clients
- **Complete Visual Rebranding** - Official Artemis icons and branding from Apollo developer, art:// protocol support
- **UUID-Based App Launching** - Modern app identification system that works seamlessly with Apollo/Sunshine servers
- **🔄 Smart Fallback System** - Automatically uses legacy app IDs when UUIDs aren't available
- **🔐 OTP Pairing** - Enhanced security with One-Time Password authentication
- **🚀 Automated Development Builds** - Get the latest features with automatic changelogs for all platforms
- **📋 Better Error Handling** - Improved logging and error messages for troubleshooting

### What's Coming Next
- **📱 Custom App Ordering** - Organize your game library exactly how you want
- **🎯 Input-Only Mode** - Remote control without video streaming for lightweight scenarios

### Development process

Current development focuses on native ArmadaOS ARM64 support and testing on the Odin 3 Ultra. Bazzite and CachyOS support will follow once the ArmadaOS build, video decoding, input, and Gamescope integration are stable.

The `armadaos-port` installer always builds the latest branch revision locally. Upstream Artemis development releases remain useful as behavior references, but they are separate from this Fedora ARM64 port.

## 🤝 Contributing

We welcome contributions! Here's how to get started:

1. **Fork the repository**
2. **Create a feature branch**: `git checkout -b feature/amazing-feature`
3. **Make your changes** and test thoroughly
4. **Commit your changes**: `git commit -m 'Add amazing feature'`
5. **Push to the branch**: `git push origin feature/amazing-feature`
6. **Open a Pull Request**

### Development Guidelines
- Follow the existing code style
- Add tests for new features
- Update documentation as needed
- Test on multiple platforms when possible

## 🔗 Related Projects

- **[Artemis Android](https://github.com/ClassicOldSong/moonlight-android)** - The original Artemis for Android
- **[Apollo Server](https://github.com/ClassicOldSong/Apollo)** - Enhanced GameStream server
- **[Moonlight Qt](https://github.com/moonlight-stream/moonlight-qt)** - The upstream project
- **[Sunshine](https://github.com/LizardByte/Sunshine)** - Open-source GameStream server

## 📄 License

This project is licensed under the GPL v3 License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- **[ClassicOldSong](https://github.com/ClassicOldSong)** - Creator of Artemis Android and Apollo server
- **[Moonlight Team](https://github.com/moonlight-stream)** - For the excellent foundation
- **[LizardByte](https://github.com/LizardByte)** - For the Sunshine server
- **All contributors** who help make this project better

---

**Made with ❤️ for the gaming community**
