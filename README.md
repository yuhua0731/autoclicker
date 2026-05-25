# AutoClicker

Local-only macOS auto clicker.

## Run

```bash
./scripts/build_app.sh
open dist/AutoClicker.app
```

## Controls

- Interval: milliseconds between clicks, clamped to `10...60000`.
- Button: left or right mouse button.
- Start/Stop: app button or `Control + Option + Command + A`.
- Hotkey: configurable in the app.
- Permission: grant macOS Accessibility permission when prompted.

## Build and Test

```bash
swift build
swift test
```
