import SwiftUI

struct BrewTimerView: View {
    @Environment(HapticService.self) private var hapticService
    @State private var isRunning = false
    @State private var elapsedTime: TimeInterval = 0
    @State private var selectedMethod: BrewMethod = .espresso
    @State private var targetTime: TimeInterval = 25
    @State private var doseText = "18.0"
    @State private var yieldText = "36.0"
    @State private var showSaveSheet = false
    private let timer = Timer.publish(every: 0.01, on: .main, in: .common).autoconnect()

    private var progress: Double {
        guard targetTime > 0 else { return 0 }
        return min(elapsedTime / targetTime, 1.0)
    }

    private var timeString: String {
        let seconds = elapsedTime
        if seconds < 60 {
            return String(format: "%.1f", seconds)
        }
        let mins = Int(seconds) / 60
        let secs = Double(Int(seconds) % 60) + (seconds.truncatingRemainder(dividingBy: 1))
        return String(format: "%d:%05.2f", mins, secs)
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                // Method picker
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 12) {
                        ForEach(BrewMethod.allCases, id: \.self) { method in
                            MethodChip(
                                method: method,
                                isSelected: selectedMethod == method
                            ) {
                                selectedMethod = method
                                targetTime = method.defaultTime
                                doseText = String(format: "%.1f", method.defaultDose)
                                yieldText = String(format: "%.1f", method.defaultYield)
                            }
                        }
                    }
                    .padding(.horizontal)
                }

                // Timer display
                ZStack {
                    // Background circle
                    Circle()
                        .stroke(lineWidth: 12)
                        .foregroundStyle(.quaternary)

                    // Progress circle
                    Circle()
                        .trim(from: 0, to: progress)
                        .stroke(
                            AngularGradient(
                                colors: [.brown, .orange, .brown],
                                center: .center
                            ),
                            style: StrokeStyle(lineWidth: 12, lineCap: .round)
                        )
                        .rotationEffect(.degrees(-90))

                    VStack(spacing: 4) {
                        Text(timeString)
                            .font(.system(size: 56, weight: .thin, design: .monospaced))
                            .foregroundStyle(isOvertime ? .red : .primary)

                        if isRunning {
                            Text(selectedMethod.rawValue)
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                    }
                }
                .frame(width: 240, height: 240)
                .padding()

                // Parameters
                HStack(spacing: 20) {
                    ParameterField(label: "Dose (g)", value: $doseText)
                    ParameterField(label: "Yield (g)", value: $yieldText)
                }
                .padding(.horizontal)

                // Controls
                HStack(spacing: 40) {
                    Button {
                        resetTimer()
                    } label: {
                        Image(systemName: "arrow.counterclockwise")
                            .font(.title2)
                            .foregroundStyle(.secondary)
                    }

                    Button {
                        toggleTimer()
                    } label: {
                        Image(systemName: isRunning ? "pause.circle.fill" : "play.circle.fill")
                            .font(.system(size: 72))
                            .foregroundStyle(.brown)
                    }

                    Button {
                        saveEntry()
                    } label: {
                        Image(systemName: "square.and.arrow.down")
                            .font(.title2)
                            .foregroundStyle(.secondary)
                    }
                    .disabled(elapsedTime == 0)
                }
                .padding(.top, 8)

                Spacer()
            }
            .navigationTitle("BaristaFlow")
            .onReceive(timer) { _ in
                if isRunning {
                    elapsedTime += 0.01
                }
            }
        }
    }

    private var isOvertime: Bool {
        elapsedTime > targetTime && targetTime > 0
    }

    private func toggleTimer() {
        isRunning.toggle()
        if isRunning {
            hapticService.playStart()
        } else {
            hapticService.playStop()
        }
    }

    private func resetTimer() {
        isRunning = false
        elapsedTime = 0
        hapticService.playStop()
    }

    private func saveEntry() {
        isRunning = false
        showSaveSheet = true
    }
}

struct MethodChip: View {
    let method: BrewMethod
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 4) {
                Image(systemName: method.icon)
                    .font(.title3)
                Text(method.rawValue)
                    .font(.caption2)
                    .lineLimit(1)
            }
            .frame(width: 64, height: 56)
            .background(isSelected ? Color.brown.opacity(0.2) : Color.clear)
            .clipShape(RoundedRectangle(cornerRadius: 10))
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(isSelected ? Color.brown : Color.clear, lineWidth: 2)
            )
        }
        .foregroundStyle(isSelected ? .brown : .secondary)
    }
}

struct ParameterField: View {
    let label: String
    @Binding var value: String

    var body: some View {
        VStack(spacing: 4) {
            Text(label)
                .font(.caption)
                .foregroundStyle(.secondary)
            TextField("", text: $value)
                .textFieldStyle(.roundedBorder)
                .font(.body.monospacedDigit())
                .multilineTextAlignment(.center)
                .keyboardType(.decimalPad)
        }
    }
}

#Preview {
    BrewTimerView()
}
