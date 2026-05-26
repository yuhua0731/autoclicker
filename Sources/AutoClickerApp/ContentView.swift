import AutoClickerCore
import SwiftUI

struct ContentView: View {
    @StateObject var viewModel: AppViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            ZStack {
                Picker("", selection: $viewModel.selectedLanguage) {
                    ForEach(AppLanguage.allCases) { language in
                        Text(language.displayName).tag(language)
                    }
                }
                .pickerStyle(.segmented)
                .controlSize(.small)
                .frame(width: 150)

                HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text("AutoClicker")
                        .font(.title2.weight(.semibold))
                    Text("\(viewModel.text.versionPrefix) \(viewModel.appVersion)")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                Spacer()
                Text(viewModel.isRunning ? viewModel.text.running : viewModel.text.stopped)
                    .foregroundStyle(viewModel.isRunning ? .green : .secondary)
                }
            }

            VStack(alignment: .leading, spacing: 12) {
                SettingsRow(label: viewModel.text.interval) {
                    HStack {
                        TextField("100", text: $viewModel.intervalText)
                            .textFieldStyle(.roundedBorder)
                            .frame(width: 90)
                        Text("ms")
                            .foregroundStyle(.secondary)
                    }
                }

                SettingsRow(label: viewModel.text.button) {
                    Picker("", selection: $viewModel.selectedButton) {
                        Text(viewModel.text.leftButton).tag(MouseButton.left)
                        Text(viewModel.text.rightButton).tag(MouseButton.right)
                    }
                    .pickerStyle(.segmented)
                    .frame(width: 160)
                }

                SettingsRow(label: viewModel.text.hotkey) {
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
                            Button(viewModel.text.apply) {
                                viewModel.applyHotKey()
                            }
                            Text(viewModel.hotKeyDescription)
                                .font(.system(.body, design: .monospaced))
                                .foregroundStyle(.secondary)
                        }
                    }
                }

                SettingsRow(label: viewModel.text.permission) {
                    HStack {
                        Circle()
                            .fill(viewModel.hasAccessibilityPermission ? .green : .orange)
                            .frame(width: 8, height: 8)
                        Text(viewModel.hasAccessibilityPermission ? viewModel.text.permissionEnabled : viewModel.text.permissionNeeded)
                            .foregroundStyle(.secondary)
                        if !viewModel.hasAccessibilityPermission {
                            Button(viewModel.text.grant) {
                                viewModel.requestPermission()
                            }
                        }
                    }
                }
            }

            HStack {
                Button(viewModel.isRunning ? viewModel.text.stopButton : viewModel.text.startButton) {
                    viewModel.toggle()
                }
                .keyboardShortcut(.space, modifiers: [])
                .controlSize(.large)

                Button(viewModel.text.refreshPermission) {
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

private struct SettingsRow<Content: View>: View {
    let label: String
    @ViewBuilder var content: Content

    var body: some View {
        HStack(alignment: .firstTextBaseline, spacing: 16) {
            Text(label)
                .frame(width: 68, alignment: .leading)
            content
                .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
}
