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
        let action: Selector
        let title: String
        switch menuKind {
        case .contextualMenuForItems:
            // Right-click on one or more files or folders.
            action = #selector(copySelectedPaths(_:))
            title = localized("复制路径", "Copy Path")
        case .contextualMenuForContainer:
            // Right-click on empty space inside a Finder window: copy that folder's path.
            action = #selector(copyFolderPath(_:))
            title = localized("复制当前文件夹路径", "Copy Folder Path")
        default:
            return nil
        }

        let menu = NSMenu(title: "")
        let item = NSMenuItem(title: title, action: action, keyEquivalent: "")
        item.target = self
        menu.addItem(item)
        return menu
    }

    @objc private func copySelectedPaths(_ sender: Any?) {
        guard let urls = FIFinderSyncController.default().selectedItemURLs(), !urls.isEmpty else {
            return
        }
        copy(urls)
    }

    @objc private func copyFolderPath(_ sender: Any?) {
        guard let folder = FIFinderSyncController.default().targetedURL() else { return }
        copy([folder])
    }

    private func copy(_ urls: [URL]) {
        let paths = urls.map(\.path).joined(separator: "\n")
        let pasteboard = NSPasteboard.general
        pasteboard.clearContents()
        pasteboard.setString(paths, forType: .string)
    }
}

/// Chinese for zh* system languages, English otherwise.
private func localized(_ zh: String, _ en: String) -> String {
    (Locale.preferredLanguages.first ?? "").lowercased().hasPrefix("zh") ? zh : en
}
