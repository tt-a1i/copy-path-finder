# 更新日志

本项目遵循[语义化版本](https://semver.org/lang/zh-CN/)。

## 未发布

- 在 Finder 窗口空白处右键，新增“复制当前文件夹路径”。
- 菜单与主应用界面支持英文，跟随系统语言。

## 1.1.0 — 2026-08-05

首个公开发行版本。

- 在 Finder 顶层右键菜单中加入“复制路径”。
- 支持文件、文件夹及多选；多条路径按行写入剪贴板。
- 主应用可显示 Finder 扩展启用状态，并打开系统扩展管理界面。
- 支持 Apple Silicon 与 Intel Mac，最低系统版本为 macOS 13。
- 主应用与扩展启用 App Sandbox，不声明网络权限。
- 加入中英文 README、MIT 许可证、应用图标与开源构建说明。

### 分发说明

GitHub Release 中的 Universal 应用使用本地临时签名，未经 Apple 公证。源码构建方式与首次打开说明见 [README](README.md)。

---

# Changelog

This project follows [Semantic Versioning](https://semver.org/).

## Unreleased

- Adds **Copy Folder Path** when you right-click empty space in a Finder window.
- The menu and app now follow the system language (English or Chinese).

## 1.1.0 — 2026-08-05

First public release.

- Adds Copy Path to Finder's top-level contextual menu.
- Supports files, folders, and multiple selections with one path per line.
- Shows the Finder extension state and opens the official extension management UI.
- Supports Apple Silicon and Intel Macs on macOS 13 or later.
- Sandboxes both the host app and extension and declares no network entitlement.
- Includes bilingual documentation, an MIT license, app artwork, and source-build instructions.

### Distribution note

The Universal app attached to the GitHub Release uses an ad-hoc signature and is not Apple-notarized. See the [English README](README_EN.md) for build and first-launch instructions.
