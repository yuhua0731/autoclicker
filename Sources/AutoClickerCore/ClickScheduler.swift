import Foundation

public protocol ClickPerforming: AnyObject {
    func click(button: MouseButton)
}

public final class ClickScheduler {
    private let performer: ClickPerforming
    private let queue = DispatchQueue(label: "autoclicker.scheduler")
    private var timer: DispatchSourceTimer?

    public private(set) var isRunning = false

    public init(performer: ClickPerforming) {
        self.performer = performer
    }

    deinit {
        stop()
    }

    public func start(configuration: ClickConfiguration) {
        stop()
        isRunning = true
        performer.click(button: configuration.button)

        let timer = DispatchSource.makeTimerSource(queue: queue)
        timer.schedule(
            deadline: .now() + .milliseconds(configuration.intervalMilliseconds),
            repeating: .milliseconds(configuration.intervalMilliseconds)
        )
        timer.setEventHandler { [weak self] in
            self?.performer.click(button: configuration.button)
        }
        self.timer = timer
        timer.resume()
    }

    public func stop() {
        timer?.setEventHandler {}
        timer?.cancel()
        timer = nil
        isRunning = false
    }
}
