import Testing
@testable import AutoClickerCore

@Test func intervalIsClampedToSupportedRange() {
    #expect(ClickConfiguration(intervalMilliseconds: 1).intervalMilliseconds == 10)
    #expect(ClickConfiguration(intervalMilliseconds: 80).intervalMilliseconds == 80)
    #expect(ClickConfiguration(intervalMilliseconds: 120_000).intervalMilliseconds == 60_000)
}

@Test func defaultConfigurationUsesLeftButtonAndSafeInterval() {
    let configuration = ClickConfiguration()

    #expect(configuration.intervalMilliseconds == 100)
    #expect(configuration.button == .left)
}
