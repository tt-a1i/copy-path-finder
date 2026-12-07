<div align="center">
  <img src="docs/images/app-icon.png" width="112" alt="复制路径应用图标">
  <h1>Finder 复制路径</h1>
  <p><strong>右键一下，复制完整路径。仅此而已。</strong></p>
  <p>
    <strong>简体中文</strong> · <a href="README_EN.md">English</a> · <a href="https://tt-a1i.github.io/copy-path-finder/">官网</a>
  </p>
  <p>
    <img alt="macOS 13+" src="https://img.shields.io/badge/macOS-13%2B-111827?logo=apple&amp;logoColor=white">
    <img alt="Swift 5" src="https://img.shields.io/badge/Swift-5-F05138?logo=swift&amp;logoColor=white">
    <img alt="Finder Sync" src="https://img.shields.io/badge/Finder-Sync-16A5F8">
    <a href="LICENSE"><img alt="MIT 许可证" src="https://img.shields.io/badge/License-MIT-22C55E"></a>
  </p>
</div>

![Finder 复制路径——选中文件，打开右键菜单，复制完整路径](docs/images/readme-hero.png)

Copy Path 是一个轻量的原生 macOS 工具，在 Finder 右键菜单中直接加入 **复制路径**。无需打开终端、简介面板或子菜单，即可将 `/Users/me/Documents/report.csv` 这样的完整 POSIX 路径复制到剪贴板。

## 下载与安装

[下载 v1.1.0 Universal 版本](https://github.com/tt-a1i/copy-path-finder/releases/download/v1.1.0/CopyPath-1.1.0-macOS-universal.zip)（同时支持 Apple Silicon 与 Intel，macOS 13+）。

> [!IMPORTANT]
> 当前下载包使用本地临时签名，**未经 Apple 公证**。首次打开若被 Gatekeeper 阻止，请在确认 [SHA-256 校验和](https://github.com/tt-a1i/copy-path-finder/releases/download/v1.1.0/SHA256SUMS.txt) 后，右键应用选择“打开”，或前往“系统设置 → 隐私与安全性”选择“仍要打开”。若介意此限制，请按下文从源码构建。

1. 解压下载包，将 `CopyPath.app` 移入 `/Applications`。
2. 首次打开应用，点击 **启用 Finder 扩展**。
3. 在 macOS 设置中启用 **复制路径 Finder 扩展**。
4. 在 Finder 中右键一个或多个文件、文件夹，选择 **复制路径**。

## 交给 AI Agent 安装

把下面整段复制给 Codex、Claude Code 或其他能操作终端/桌面的 Agent：

```text
请在这台 Mac 上安装 Copy Path for Finder v1.1.0。完整安装规范在：
https://raw.githubusercontent.com/tt-a1i/copy-path-finder/main/docs/AI_AGENT_INSTALL.md

严格按文档执行，不要只给我命令：完成环境预检、从官方 GitHub Release 下载、核对固定 SHA-256、解压后验证 codesign/版本/Bundle ID/双架构，再安装到 /Applications。若已有旧版本，先报告并创建可恢复备份，不要直接覆盖。不要使用 xattr 删除隔离属性或静默绕过 Gatekeeper；需要“仍要打开”、启用 Finder 扩展或重启 Finder 时，明确请求我的确认并协助完成。最后验证扩展注册状态，并给出版本、架构、校验和、安装位置、备份位置和仍需人工操作的回执。除非确实需要我的系统授权，否则持续执行到安装完成。
```

[查看完整 AI Agent 安装提示词与验收标准](docs/AI_AGENT_INSTALL.md)

## 为什么值得装

- **就在右键菜单里。** 无需进入二级菜单，选中文件即可使用。
- **同时支持文件和文件夹。** 适用于普通本地项目及挂载卷。
- **支持多选。** 每个路径占一行，一次复制全部选中项。
- **复制当前文件夹。** 在 Finder 窗口空白处右键，选择 **复制当前文件夹路径**。
- **中英双语。** 菜单与应用界面跟随系统语言。
- **原生且专注。** 仅包含一个 Swift 主应用和一个 Finder Sync 扩展，没有后台服务。
- **隐私优先。** 不联网、不收集数据、不读取文件内容。

多选时，剪贴板中会得到按行分隔的路径：

```text
/Users/me/Documents/brief.md
/Users/me/Documents/research.pdf
```

## 从源码构建

需要 macOS 13 或更高版本，以及 Xcode Command Line Tools（或完整 Xcode）。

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

构建完成后，将 `build/Build/Products/Release/CopyPath.app` 复制到 `/Applications`，打开应用并启用扩展。

上面的命令使用本地临时签名，适合自行使用。如果要向他人分发，请使用自己的 Developer ID 证书签名，并完成 Apple 公证。你也可以直接在 Xcode 中打开 `CopyPath.xcodeproj`，选择 **CopyPath** Scheme、配置签名团队后正常构建。

## 隐私与权限

Copy Path 只做一件事，并刻意保持最小权限：

| 它会做什么 | 它不会做什么 |
| --- | --- |
| 获取 Finder 当前选中项的 URL | 读取文件内容 |
| 将 URL 转换为 POSIX 路径字符串 | 发起网络请求 |
| 将路径字符串写入系统剪贴板 | 收集遥测或个人数据 |

主应用与 Finder 扩展均启用了 macOS App Sandbox，项目没有声明网络权限。

## 注意事项

- Finder Sync 扩展适用于普通本地目录和挂载卷。部分由 File Provider 管理的云端虚拟目录可能由其所属应用控制 Finder 集成，因此不一定显示本菜单。
- 如果菜单没有出现，请打开主应用，点击 **管理 Finder 扩展**，确认扩展已启用；必要时重新启动 Finder。
- 使用上述命令得到的本地构建未经 Apple 公证。建议检查源码后自行构建；如需分发，请使用 Developer ID 签名并完成公证。

## 项目结构

```text
CopyPathApp/       主应用与扩展状态界面
CopyPathFinder/    Finder 右键菜单扩展
Assets/            可复现的应用图标生成器
docs/images/       README 图片素材
```

## 参与贡献

欢迎提交小而专注的 Pull Request。请尽量保持项目原生、零依赖和隐私友好。报告问题时，请附上 macOS 版本、对应的 Finder 位置，以及系统中显示的扩展启用状态。

## 开源许可

[MIT](LICENSE) © 2026 tt-a1i
