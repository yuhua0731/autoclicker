import Testing
@testable import AutoClickerCore

@Test func interfaceTextSwitchesBetweenEnglishAndChinese() {
    #expect(AppLanguage.english.text.startButton == "Start")
    #expect(AppLanguage.english.text.permissionNeeded == "Accessibility needed")
    #expect(AppLanguage.chinese.text.startButton == "开始")
    #expect(AppLanguage.chinese.text.permissionNeeded == "需要辅助功能权限")
}

@Test func languageDefaultsFromPreferredLanguages() {
    #expect(AppLanguage.systemDefault(preferredLanguages: ["zh-Hans-CN"]) == .chinese)
    #expect(AppLanguage.systemDefault(preferredLanguages: ["en-US"]) == .english)
    #expect(AppLanguage.systemDefault(preferredLanguages: []) == .english)
}
