# AutoClicker Design

## Goal

Build a local-only macOS auto clicker named AutoClicker.

## Scope

- SwiftUI macOS app.
- Click interval setting in milliseconds.
- Left or right mouse button.
- Start and stop from the app.
- Global hotkey to toggle clicking.
- Accessibility permission status and prompt.
- No network, telemetry, licensing, account, or commercial features.

## Architecture

- `AutoClickerCore` owns testable configuration and scheduling.
- `AutoClickerApp` owns SwiftUI, Accessibility checks, global hotkey registration, and CGEvent posting.
- `ClickScheduler` depends on a `ClickPerforming` protocol so tests can verify timing without posting real mouse events.

## Testing

- Unit-test configuration bounds.
- Unit-test scheduler start, stop, and single active timer behavior.
- Build the executable with `swift build`.
