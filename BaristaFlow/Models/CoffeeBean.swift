import Foundation
import SwiftData

@Model
final class CoffeeBean {
    var id: UUID
    var name: String
    var origin: String
    var roaster: String
    var roastLevel: RoastLevel
    var purchaseDate: Date
    var notes: String
    var isFinished: Bool

    init(
        name: String = "",
        origin: String = "",
        roaster: String = "",
        roastLevel: RoastLevel = .medium,
        purchaseDate: Date = Date(),
        notes: String = "",
        isFinished: Bool = false
    ) {
        self.id = UUID()
        self.name = name
        self.origin = origin
        self.roaster = roaster
        self.roastLevel = roastLevel
        self.purchaseDate = purchaseDate
        self.notes = notes
        self.isFinished = isFinished
    }
}

enum RoastLevel: String, Codable, CaseIterable {
    case light = "Light"
    case mediumLight = "Medium-Light"
    case medium = "Medium"
    case mediumDark = "Medium-Dark"
    case dark = "Dark"

    var color: String {
        switch self {
        case .light: return "C8A96E"
        case .mediumLight: return "A67B4B"
        case .medium: return "8B6342"
        case .mediumDark: return "6B4423"
        case .dark: return "3E2716"
        }
    }
}
