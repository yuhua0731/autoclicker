# AutoClicker Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Build a local-only macOS auto clicker named AutoClicker.

**Architecture:** A Swift Package contains a testable core library and a SwiftUI executable app. Core scheduling calls a protocol, while the app provides CGEvent clicking, Accessibility prompts, and a global toggle hotkey.

**Tech Stack:** Swift Package Manager, SwiftUI, AppKit, ApplicationServices, Carbon, XCTest.

---

### Task 1: Package and Core Tests

**Files:**
- Create: `Package.swift`
- Create: `Sources/AutoClickerCore/ClickConfiguration.swift`
- Create: `Sources/AutoClickerCore/ClickScheduler.swift`
- Create: `Tests/AutoClickerCoreTests/ClickConfigurationTests.swift`
- Create: `Tests/AutoClickerCoreTests/ClickSchedulerTests.swift`

- [ ] Write failing tests for interval clamping and scheduler behavior.
- [ ] Run `swift test` and verify the expected failures.
- [ ] Implement `ClickConfiguration` and `ClickScheduler`.
- [ ] Run `swift test`.

### Task 2: macOS App

**Files:**
- Create: `Sources/AutoClickerApp/main.swift`
- Create: `Sources/AutoClickerApp/AppViewModel.swift`
- Create: `Sources/AutoClickerApp/ContentView.swift`
- Create: `Sources/AutoClickerApp/SystemClickPerformer.swift`
- Create: `Sources/AutoClickerApp/HotKeyController.swift`

- [ ] Implement SwiftUI controls for interval, button, permission, hotkey, and start/stop.
- [ ] Implement CGEvent mouse posting.
- [ ] Implement Accessibility trust prompt.
- [ ] Implement Carbon global hotkey toggle.
- [ ] Run `swift build` and `swift test`.
