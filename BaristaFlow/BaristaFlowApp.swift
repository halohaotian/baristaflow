import SwiftUI
import SwiftData

@main
struct BaristaFlowApp: App {
    @State private var hapticService = HapticService()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(hapticService)
        }
        .modelContainer(for: [BrewEntry.self, CoffeeBean.self])
    }
}
