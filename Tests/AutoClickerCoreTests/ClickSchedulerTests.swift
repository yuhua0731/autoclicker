import Testing
@testable import AutoClickerCore

private final class RecordingClickPerformer: ClickPerforming {
    private(set) var buttons: [MouseButton] = []

    func click(button: MouseButton) {
        buttons.append(button)
    }
}

@Test func startImmediatelyPerformsOneClick() {
    let performer = RecordingClickPerformer()
    let scheduler = ClickScheduler(performer: performer)

    scheduler.start(configuration: ClickConfiguration(intervalMilliseconds: 1, button: .right))
    scheduler.stop()

    #expect(performer.buttons == [.right])
}

@Test func startingAgainReplacesThePreviousRun() {
    let performer = RecordingClickPerformer()
    let scheduler = ClickScheduler(performer: performer)

    scheduler.start(configuration: ClickConfiguration(intervalMilliseconds: 100, button: .left))
    scheduler.start(configuration: ClickConfiguration(intervalMilliseconds: 100, button: .right))
    scheduler.stop()

    #expect(performer.buttons == [.left, .right])
    #expect(!scheduler.isRunning)
}
