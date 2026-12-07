import Foundation

enum AppLanguage: String {
    case system = "system"
    case en = "en"
    case zh = "zh"
}

enum L10n {
    static var isChinese: Bool {
        switch Preferences.shared.appLanguage {
        case .zh:
            return true
        case .en:
            return false
        case .system:
            let preferred = Locale.preferredLanguages.first?.lowercased() ?? "en"
            return preferred.hasPrefix("zh")
        }
    }

    static func t(_ en: String, zh: String) -> String {
        isChinese ? zh : en
    }

    static var appVersion: String {
        Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "1.1.0"
    }
}
