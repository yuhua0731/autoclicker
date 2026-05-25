import SwiftUI

@main
struct AutoClickerApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView(viewModel: AppViewModel())
        }
        .windowResizability(.contentSize)
    }
}
