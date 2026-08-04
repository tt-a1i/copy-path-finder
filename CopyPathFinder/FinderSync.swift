import AppKit
import FinderSync

final class FinderSync: FIFinderSync {
    override init() {
        super.init()

        // Register the filesystem root so the action is available for ordinary
        // local files and mounted volumes. File Provider locations may still be
        // controlled by their owning provider extension.
        FIFinderSyncController.default().directoryURLs = [URL(fileURLWithPath: "/")]
    }

    override func menu(for menuKind: FIMenuKind) -> NSMenu? {
        guard menuKind == .contextualMenuForItems else { return nil }

        let menu = NSMenu(title: "")
        let item = NSMenuItem(
            title: "复制路径",
            action: #selector(copySelectedPaths(_:)),
            keyEquivalent: ""
        )
        item.target = self
        menu.addItem(item)
        return menu
    }

    @objc private func copySelectedPaths(_ sender: Any?) {
        guard let urls = FIFinderSyncController.default().selectedItemURLs(), !urls.isEmpty else {
            return
        }

        let paths = urls.map(\.path).joined(separator: "\n")
        let pasteboard = NSPasteboard.general
        pasteboard.clearContents()
        pasteboard.setString(paths, forType: .string)
    }
}
