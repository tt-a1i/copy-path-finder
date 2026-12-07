<div align="center">
  <img src="docs/images/app-icon.png" width="112" alt="Copy Path app icon">
  <h1>Copy Path for Finder</h1>
  <p><strong>One right-click. The full POSIX path. Nothing else.</strong></p>
  <p>
    <a href="README.md">简体中文</a> · <strong>English</strong> · <a href="https://tt-a1i.github.io/copy-path-finder/">Website</a>
  </p>
  <p>
    <img alt="macOS 13+" src="https://img.shields.io/badge/macOS-13%2B-111827?logo=apple&amp;logoColor=white">
    <img alt="Swift 5" src="https://img.shields.io/badge/Swift-5-F05138?logo=swift&amp;logoColor=white">
    <img alt="Finder Sync" src="https://img.shields.io/badge/Finder-Sync-16A5F8">
    <a href="LICENSE"><img alt="MIT license" src="https://img.shields.io/badge/License-MIT-22C55E"></a>
  </p>
</div>

![Copy Path for Finder — select a file, open the context menu, and copy its full path](docs/images/readme-hero.png)

Copy Path is a tiny native macOS utility that adds **复制路径** (Copy Path) directly to Finder's contextual menu. It copies absolute POSIX paths such as `/Users/me/Documents/report.csv` to the clipboard—without opening Terminal, an inspector, or a submenu.

## Download and install

[Download the v1.1.0 Universal build](https://github.com/tt-a1i/copy-path-finder/releases/download/v1.1.0/CopyPath-1.1.0-macOS-universal.zip) for Apple Silicon and Intel Macs running macOS 13 or later.

> [!IMPORTANT]
> The current download uses a local ad-hoc signature and is **not Apple-notarized**. If Gatekeeper blocks the first launch, verify the [SHA-256 checksum](https://github.com/tt-a1i/copy-path-finder/releases/download/v1.1.0/SHA256SUMS.txt), then Control-click the app and choose **Open**, or allow it under **System Settings → Privacy & Security**. Build from source below if you prefer not to use an unnotarized binary.

1. Unzip the download and move `CopyPath.app` to `/Applications`.
2. Open the app once and click **启用 Finder 扩展** (Enable Finder Extension).
3. Enable **复制路径 Finder 扩展** in macOS settings.
4. In Finder, right-click one or more files or folders and choose **复制路径**.

## Install with an AI agent

Paste this into Codex, Claude Code, or another agent with terminal/desktop access:

```text
Install Copy Path for Finder v1.1.0 on this Mac. Follow the complete installation specification at:
https://raw.githubusercontent.com/tt-a1i/copy-path-finder/main/docs/AI_AGENT_INSTALL.md

Execute the work instead of only giving me commands. Preflight the Mac, download only from the official GitHub Release, compare the fixed SHA-256, then verify the extracted app's codesign integrity, version, bundle IDs, and Universal architectures before installing it in /Applications. If an older copy exists, report it and create a recoverable backup instead of overwriting it. Do not remove quarantine attributes or silently bypass Gatekeeper. Ask for my explicit approval when macOS requires Open Anyway, enabling the Finder extension, or restarting Finder, and help me complete those steps. Finish by verifying extension registration and report the installed version, architectures, checksum, install path, backup path, and any remaining user action. Continue until installation is complete unless a real system-authorization step requires me.
```

[See the complete AI-agent prompt and acceptance checks](docs/AI_AGENT_INSTALL.md#english)

## Why it is useful

- **Right where you need it.** The command sits in Finder's top-level context menu.
- **Files and folders.** It works with ordinary local items and mounted volumes.
- **Multiple selections.** Every selected path is copied on its own line.
- **The folder you are in.** Right-click empty space in a Finder window and choose **Copy Folder Path**.
- **English and Chinese.** The menu and app follow your system language.
- **Native and focused.** A small Swift app plus a Finder Sync extension; no background service.
- **Private by design.** No network access, analytics, account, or file-content reading.

For multiple items, the clipboard receives newline-separated paths:

```text
/Users/me/Documents/brief.md
/Users/me/Documents/research.pdf
```

## Build from source

Requirements: macOS 13 or later and Xcode Command Line Tools (or Xcode).

```bash
git clone https://github.com/tt-a1i/copy-path-finder.git
cd copy-path-finder

xcodebuild \
  -project CopyPath.xcodeproj \
  -scheme CopyPath \
  -configuration Release \
  -destination 'generic/platform=macOS' \
  -derivedDataPath build \
  CODE_SIGN_STYLE=Manual \
  CODE_SIGN_IDENTITY=- \
  build
```

Then copy `build/Build/Products/Release/CopyPath.app` to `/Applications`, open it, and enable the extension.

The command above creates a local ad-hoc signature. For redistribution, use your own Developer ID certificate and Apple's notarization process. You can also open `CopyPath.xcodeproj` in Xcode, select the **CopyPath** scheme, configure your signing team, and build normally.

## Privacy and permissions

Copy Path deliberately has a narrow job:

| It does | It does not |
| --- | --- |
| Read the URLs of items currently selected in Finder | Read file contents |
| Convert those URLs to POSIX path strings | Send network requests |
| Write the resulting strings to the system clipboard | Collect telemetry or personal data |

Both the host app and Finder extension use the macOS App Sandbox. The project declares no network entitlements.

## Notes and limitations

- Finder Sync extensions can cover ordinary local folders and mounted volumes. Some File Provider locations—such as cloud-backed virtual domains—may keep control of their own Finder integration.
- If the menu does not appear, open the app and use **管理 Finder 扩展** (Manage Finder Extension) to confirm that the extension is enabled, then relaunch Finder if necessary.
- Builds made with the command above are not notarized. Review the source and build locally, or sign and notarize your own distribution.

## Project layout

```text
CopyPathApp/       Host app and extension-status UI
CopyPathFinder/    Finder contextual-menu extension
Assets/            Reproducible app-icon generator
docs/images/       README artwork
```

## Contributing

Small, focused pull requests are welcome. Please keep the utility native, dependency-free, and privacy-preserving. For bugs, include your macOS version, the Finder location involved, and whether the extension is shown as enabled.

## License

[MIT](LICENSE) © 2026 tt-a1i
