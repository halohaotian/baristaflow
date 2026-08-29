import Foundation
import CoreHaptics
import Observation

@Observable
class HapticService {
    private var engine: CHHapticEngine?

    private var hapticEnabled: Bool {
        UserDefaults.standard.object(forKey: "hapticEnabled") as? Bool ?? true
    }

    init() {
        prepareEngine()
    }

    private func prepareEngine() {
        guard CHHapticEngine.capabilitiesForHardware().supportsHaptics else { return }
        do {
            engine = try CHHapticEngine()
            try engine?.start()
        } catch {
            print("Haptic engine error: \(error)")
        }
    }

    func playStart() {
        guard hapticEnabled else { return }
        playHaptic(intensity: 0.6, sharpness: 0.3, duration: 0.1)
    }

    func playStop() {
        guard hapticEnabled else { return }
        playHaptic(intensity: 0.4, sharpness: 0.6, duration: 0.08)
    }

    func playTick() {
        guard hapticEnabled else { return }
        playHaptic(intensity: 0.3, sharpness: 0.2, duration: 0.02)
    }

    func playSave() {
        guard hapticEnabled else { return }
        playHapticPattern(events: [
            (intensity: 0.6, sharpness: 0.4, time: 0.0, duration: 0.08),
            (intensity: 0.8, sharpness: 0.3, time: 0.12, duration: 0.08),
        ])
    }

    func playOvertime() {
        guard hapticEnabled else { return }
        playHapticPattern(events: [
            (intensity: 1.0, sharpness: 1.0, time: 0.0, duration: 0.05),
            (intensity: 1.0, sharpness: 1.0, time: 0.1, duration: 0.05),
        ])
    }

    private func playHaptic(intensity: Float, sharpness: Float, duration: TimeInterval) {
        guard let engine else { return }
        do {
            let event = CHHapticEvent(
                eventType: .hapticTransient,
                parameters: [
                    CHHapticEventParameter(parameterID: .hapticIntensity, value: intensity),
                    CHHapticEventParameter(parameterID: .hapticSharpness, value: sharpness),
                ],
                relativeTime: 0
            )
            let pattern = try CHHapticPattern(events: [event], parameters: [])
            let player = try engine.makePlayer(with: pattern)
            try player.start(atTime: 0)
        } catch {
            print("Haptic play error: \(error)")
        }
    }

    private func playHapticPattern(events: [(intensity: Float, sharpness: Float, time: TimeInterval, duration: TimeInterval)]) {
        guard let engine else { return }
        do {
            let hapticEvents = events.map { event in
                CHHapticEvent(
                    eventType: .hapticTransient,
                    parameters: [
                        CHHapticEventParameter(parameterID: .hapticIntensity, value: event.intensity),
                        CHHapticEventParameter(parameterID: .hapticSharpness, value: event.sharpness),
                    ],
                    relativeTime: event.time
                )
            }
            let pattern = try CHHapticPattern(events: hapticEvents, parameters: [])
            let player = try engine.makePlayer(with: pattern)
            try player.start(atTime: 0)
        } catch {
            print("Haptic pattern error: \(error)")
        }
    }
}
