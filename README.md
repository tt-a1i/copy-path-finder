<div align="center">
  <img src="docs/images/app-icon.png" width="112" alt="Copy Path app icon">
  <h1>Copy Path for Finder</h1>
  <p><strong>One right-click. The full POSIX path. Nothing else.</strong></p>
  <p>
    <img alt="macOS 13+" src="https://img.shields.io/badge/macOS-13%2B-111827?logo=apple&amp;logoColor=white">
    <img alt="Swift 5" src="https://img.shields.io/badge/Swift-5-F05138?logo=swift&amp;logoColor=white">
    <img alt="Finder Sync" src="https://img.shields.io/badge/Finder-Sync-16A5F8">
    <a href="LICENSE"><img alt="MIT license" src="https://img.shields.io/badge/License-MIT-22C55E"></a>
  </p>
</div>

![Copy Path for Finder — select a file, open the context menu, and copy its full path](docs/images/readme-hero.png)

Copy Path is a tiny native macOS utility that adds **复制路径** (Copy Path) directly to Finder's contextual menu. It copies absolute POSIX paths such as `/Users/me/Documents/report.csv` to the clipboard—without opening Terminal, an inspector, or a submenu.

## Why it is useful

- **Right where you need it.** The command sits in Finder's top-level context menu.
- **Files and folders.** It works with ordinary local items and mounted volumes.
- **Multiple selections.** Every selected path is copied on its own line.
- **Native and focused.** A small Swift app plus a Finder Sync extension; no background service.
- **Private by design.** No network access, analytics, account, or file-content reading.

## Use it

1. Put `CopyPath.app` in `/Applications` and open it once.
2. Click **启用 Finder 扩展** (Enable Finder Extension).
3. Enable **复制路径 Finder 扩展** in macOS settings.
4. In Finder, right-click one or more files or folders and choose **复制路径**.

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

Then copy `build/Build/Products/Release/CopyPath.app` to `/Applications`, open it, and enable the extension. The command above creates a local ad-hoc signature. For redistribution, use your own Developer ID certificate and Apple's notarization process.

You can also open `CopyPath.xcodeproj` in Xcode, select the **CopyPath** scheme, configure your signing team, and build normally.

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

<details>
<summary><strong>中文说明</strong></summary>

Copy Path 是一个轻量的原生 macOS Finder 扩展。安装并启用后，在 Finder 中右键一个或多个文件、文件夹，选择“复制路径”，即可把完整 POSIX 路径复制到剪贴板；多选时每行一个路径。

项目不联网、不读取文件内容、不收集遥测。源码构建默认使用本地临时签名，适合自行使用；若要分发二进制，请使用 Developer ID 签名并完成 Apple 公证。

</details>

## License

[MIT](LICENSE) © 2026 tt-a1i
