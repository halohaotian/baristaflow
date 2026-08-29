import SwiftUI

struct SettingsView: View {
    @AppStorage("hapticEnabled") private var hapticEnabled = true
    @AppStorage("timerSoundEnabled") private var timerSoundEnabled = true
    @AppStorage("autoStopTimer") private var autoStopTimer = false

    var body: some View {
        NavigationStack {
            Form {
                Section("Timer") {
                    Toggle("Sound Effects", isOn: $timerSoundEnabled)
                    Toggle("Auto-Stop at Target", isOn: $autoStopTimer)
                }

                Section("Haptics") {
                    Toggle("Haptic Feedback", isOn: $hapticEnabled)
                }

                Section("About") {
                    LabeledContent("Version", value: "1.0")
                    LabeledContent("Built with", value: "SwiftUI")
                }

                Section {
                    Text("BaristaFlow helps you brew better coffee by tracking your recipes, timing your extractions, and analyzing your brewing habits over time.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            }
            .navigationTitle("Settings")
        }
    }
}

#Preview {
    SettingsView()
}
