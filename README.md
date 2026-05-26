# AutoClicker

<p align="center">
  <img src="docs/assets/app-icon.png" width="128" alt="AutoClicker icon">
</p>

AutoClicker is a local-only macOS auto clicker with a configurable interval, mouse button, and global hotkey.

![AutoClicker window](docs/assets/app-window.png)

## Install

Download `AutoClicker-1.1.0.dmg` from the GitHub Releases page, open it, and drag `AutoClicker.app` into Applications.

AutoClicker needs macOS Accessibility permission before it can send clicks. Use the in-app `Grant` button or enable it in System Settings > Privacy & Security > Accessibility.

## Controls

- `Interval`: milliseconds between clicks, clamped to `10...60000`.
- `Button`: left or right mouse button.
- `Start` / `Stop`: app button or the global hotkey.
- `Hotkey`: defaults to `Control + Option + Command + A`.

## Build

```bash
swift test
./scripts/build_app.sh
./scripts/package_dmg.sh
```

Build outputs are written to `dist/`.
