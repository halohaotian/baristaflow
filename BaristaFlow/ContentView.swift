import SwiftUI

struct ContentView: View {
    @State private var selectedTab = 0

    var body: some View {
        TabView(selection: $selectedTab) {
            BrewTimerView()
                .tabItem {
                    Label("Brew", systemImage: "timer")
                }
                .tag(0)

            JournalView()
                .tabItem {
                    Label("Journal", systemImage: "book")
                }
                .tag(1)

            BeansView()
                .tabItem {
                    Label("Beans", systemImage: "circle.grid.3x3.fill")
                }
                .tag(2)

            InsightsView()
                .tabItem {
                    Label("Insights", systemImage: "chart.xyaxis.line")
                }
                .tag(3)

            SettingsView()
                .tabItem {
                    Label("Settings", systemImage: "gearshape")
                }
                .tag(4)
        }
        .onOpenURL { url in
            handleDeepLink(url)
        }
        .task {
            let args = ProcessInfo.processInfo.arguments
            if let idx = args.firstIndex(of: "-baristaflow-route"), idx + 1 < args.count {
                let host = args[idx + 1]
                if let url = URL(string: "baristaflow://\(host)") {
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                        handleDeepLink(url)
                    }
                }
            }
        }
    }

    private func handleDeepLink(_ url: URL) {
        guard url.scheme == "baristaflow" else { return }
        switch url.host {
        case "brew": selectedTab = 0
        case "journal": selectedTab = 1
        case "beans": selectedTab = 2
        case "insights": selectedTab = 3
        case "settings": selectedTab = 4
        default: break
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: [BrewEntry.self, CoffeeBean.self], inMemory: true)
}
