import AutoClickerCore
import SwiftUI

struct ContentView: View {
    @StateObject var viewModel: AppViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text("AutoClicker")
                        .font(.title2.weight(.semibold))
                    Text("Version \(viewModel.appVersion)")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                Spacer()
                Text(viewModel.isRunning ? "Running" : "Stopped")
                    .foregroundStyle(viewModel.isRunning ? .green : .secondary)
            }

            Grid(alignment: .leading, horizontalSpacing: 16, verticalSpacing: 12) {
                GridRow {
                    Text("Interval")
                    HStack {
                        TextField("100", text: $viewModel.intervalText)
                            .textFieldStyle(.roundedBorder)
                            .frame(width: 90)
                        Text("ms")
                            .foregroundStyle(.secondary)
                    }
                }

                GridRow {
                    Text("Button")
                    Picker("", selection: $viewModel.selectedButton) {
                        Text("Left").tag(MouseButton.left)
                        Text("Right").tag(MouseButton.right)
                    }
                    .pickerStyle(.segmented)
                    .frame(width: 160)
                }

                GridRow {
                    Text("Hotkey")
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Toggle("⌃", isOn: $viewModel.hotKeyUsesControl)
                            Toggle("⌥", isOn: $viewModel.hotKeyUsesOption)
                            Toggle("⇧", isOn: $viewModel.hotKeyUsesShift)
                            Toggle("⌘", isOn: $viewModel.hotKeyUsesCommand)
                        }
                        HStack {
                            TextField("A", text: $viewModel.hotKeyKeyText)
                                .textFieldStyle(.roundedBorder)
                                .frame(width: 48)
                            Button("Apply") {
                                viewModel.applyHotKey()
                            }
                            Text(viewModel.hotKeyDescription)
                                .font(.system(.body, design: .monospaced))
                                .foregroundStyle(.secondary)
                        }
                    }
                }

                GridRow {
                    Text("Permission")
                    HStack {
                        Circle()
                            .fill(viewModel.hasAccessibilityPermission ? .green : .orange)
                            .frame(width: 8, height: 8)
                        Text(viewModel.hasAccessibilityPermission ? "Accessibility enabled" : "Accessibility needed")
                            .foregroundStyle(.secondary)
                        if !viewModel.hasAccessibilityPermission {
                            Button("Grant") {
                                viewModel.requestPermission()
                            }
                        }
                    }
                }
            }

            HStack {
                Button(viewModel.isRunning ? "Stop" : "Start") {
                    viewModel.toggle()
                }
                .keyboardShortcut(.space, modifiers: [])
                .controlSize(.large)

                Button("Refresh Permission") {
                    viewModel.refreshPermission()
                }
                .controlSize(.large)
            }
        }
        .padding(20)
        .frame(width: 420)
        .onAppear {
            viewModel.refreshPermission()
            viewModel.startStatusBar()
            viewModel.startHotKey()
        }
    }
}
