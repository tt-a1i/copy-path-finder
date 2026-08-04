import AppKit
import FinderSync

final class AppDelegate: NSObject, NSApplicationDelegate {
    private var window: NSWindow?
    private let statusIcon = NSImageView()
    private let statusLabel = NSTextField(labelWithString: "")
    private let detailLabel = NSTextField(wrappingLabelWithString: "")
    private let settingsButton = NSButton()

    func applicationDidFinishLaunching(_ notification: Notification) {
        let window = NSWindow(
            contentRect: NSRect(x: 0, y: 0, width: 520, height: 340),
            styleMask: [.titled, .closable],
            backing: .buffered,
            defer: false
        )
        window.title = "复制路径"
        window.center()
        window.isReleasedWhenClosed = false

        let title = NSTextField(labelWithString: "Finder 右键复制路径")
        title.font = .systemFont(ofSize: 24, weight: .semibold)
        title.alignment = .center

        statusIcon.symbolConfiguration = NSImage.SymbolConfiguration(pointSize: 17, weight: .semibold)
        statusIcon.setContentHuggingPriority(.required, for: .horizontal)

        statusLabel.font = .systemFont(ofSize: 15, weight: .medium)

        let statusRow = NSStackView(views: [statusIcon, statusLabel])
        statusRow.orientation = .horizontal
        statusRow.alignment = .centerY
        statusRow.spacing = 7

        detailLabel.font = .systemFont(ofSize: 14)
        detailLabel.textColor = .secondaryLabelColor
        detailLabel.alignment = .center
        detailLabel.maximumNumberOfLines = 3

        settingsButton.target = self
        settingsButton.action = #selector(openExtensionSettings)
        settingsButton.bezelStyle = .rounded
        settingsButton.controlSize = .large
        settingsButton.keyEquivalent = "\r"
        settingsButton.image = NSImage(systemSymbolName: "puzzlepiece.extension", accessibilityDescription: "Finder 扩展")
        settingsButton.imagePosition = .imageLeading

        let uninstallHint = NSTextField(
            wrappingLabelWithString: "停用或卸载：先在扩展设置中关闭本扩展，再将“复制路径”应用移到废纸篓。"
        )
        uninstallHint.font = .systemFont(ofSize: 12)
        uninstallHint.textColor = .tertiaryLabelColor
        uninstallHint.alignment = .center
        uninstallHint.maximumNumberOfLines = 2

        let stack = NSStackView(views: [title, statusRow, detailLabel, settingsButton, uninstallHint])
        stack.orientation = .vertical
        stack.alignment = .centerX
        stack.setCustomSpacing(14, after: title)
        stack.setCustomSpacing(12, after: statusRow)
        stack.setCustomSpacing(22, after: detailLabel)
        stack.setCustomSpacing(24, after: settingsButton)
        stack.translatesAutoresizingMaskIntoConstraints = false

        guard let contentView = window.contentView else { return }
        contentView.addSubview(stack)

        NSLayoutConstraint.activate([
            stack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 44),
            stack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -44),
            stack.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            detailLabel.widthAnchor.constraint(equalTo: stack.widthAnchor),
            uninstallHint.widthAnchor.constraint(equalTo: stack.widthAnchor),
            settingsButton.widthAnchor.constraint(greaterThanOrEqualToConstant: 180)
        ])

        self.window = window
        refreshExtensionState()
        window.makeKeyAndOrderFront(nil)
        NSApp.activate(ignoringOtherApps: true)
    }

    func applicationDidBecomeActive(_ notification: Notification) {
        refreshExtensionState()
    }

    func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool {
        true
    }

    private func refreshExtensionState() {
        let isEnabled = FIFinderSyncController.isExtensionEnabled

        statusLabel.stringValue = isEnabled ? "Finder 扩展已启用" : "Finder 扩展尚未启用"
        statusIcon.image = NSImage(
            systemSymbolName: isEnabled ? "checkmark.circle.fill" : "exclamationmark.circle.fill",
            accessibilityDescription: statusLabel.stringValue
        )
        statusIcon.contentTintColor = isEnabled ? .systemGreen : .systemOrange
        detailLabel.stringValue = isEnabled
            ? "在 Finder 中右键一个或多个文件，选择“复制路径”。多个路径会按行复制到剪贴板。"
            : "请打开 Finder 扩展设置并启用“复制路径 Finder 扩展”，然后返回本应用确认状态。"
        settingsButton.title = isEnabled ? "管理 Finder 扩展" : "启用 Finder 扩展"
    }

    @objc private func openExtensionSettings() {
        FIFinderSyncController.showExtensionManagementInterface()
    }
}

@main
enum CopyPathApplication {
    static func main() {
        let application = NSApplication.shared
        let delegate = AppDelegate()
        application.delegate = delegate
        application.setActivationPolicy(.regular)
        application.run()
    }
}
