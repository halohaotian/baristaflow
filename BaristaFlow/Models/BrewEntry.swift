import Foundation
import SwiftData

@Model
final class BrewEntry {
    var id: UUID
    var date: Date
    var method: BrewMethod
    var grindSize: String
    var doseWeight: Double // grams in
    var yieldWeight: Double // grams out
    var brewTime: TimeInterval // seconds
    var waterTemp: Double // celsius
    var notes: String
    var rating: Int // 1-5 stars
    var beanName: String
    var beanOrigin: String

    var extractionRatio: Double {
        guard doseWeight > 0 else { return 0 }
        return yieldWeight / doseWeight
    }

    init(
        method: BrewMethod = .espresso,
        grindSize: String = "",
        doseWeight: Double = 18,
        yieldWeight: Double = 36,
        brewTime: TimeInterval = 25,
        waterTemp: Double = 93,
        notes: String = "",
        rating: Int = 0,
        beanName: String = "",
        beanOrigin: String = ""
    ) {
        self.id = UUID()
        self.date = Date()
        self.method = method
        self.grindSize = grindSize
        self.doseWeight = doseWeight
        self.yieldWeight = yieldWeight
        self.brewTime = brewTime
        self.waterTemp = waterTemp
        self.notes = notes
        self.rating = max(0, min(5, rating))
        self.beanName = beanName
        self.beanOrigin = beanOrigin
    }
}

enum BrewMethod: String, Codable, CaseIterable {
    case espresso = "Espresso"
    case v60 = "V60"
    case chemex = "Chemex"
    case aeroPress = "AeroPress"
    case frenchPress = "French Press"
    case coldBrew = "Cold Brew"
    case mokaPot = "Moka Pot"
    case custom = "Custom"

    var icon: String {
        switch self {
        case .espresso: return "espresso"
        case .v60: return "drop"
        case .chemex: return "flask"
        case .aeroPress: return "arrow.down.circle"
        case .frenchPress: return "cup.and.saucer"
        case .coldBrew: return "snowflake"
        case .mokaPot: return "pot.strychnos"
        case .custom: return "square.dashed"
        }
    }

    var defaultDose: Double {
        switch self {
        case .espresso: return 18
        case .v60: return 15
        case .chemex: return 30
        case .aeroPress: return 15
        case .frenchPress: return 30
        case .coldBrew: return 80
        case .mokaPot: return 20
        case .custom: return 18
        }
    }

    var defaultYield: Double {
        switch self {
        case .espresso: return 36
        case .v60: return 250
        case .chemex: return 500
        case .aeroPress: return 200
        case .frenchPress: return 500
        case .coldBrew: return 800
        case .mokaPot: return 150
        case .custom: return 36
        }
    }

    var defaultTime: TimeInterval {
        switch self {
        case .espresso: return 25
        case .v60: return 180
        case .chemex: return 240
        case .aeroPress: return 120
        case .frenchPress: return 240
        case .coldBrew: return 43200 // 12 hours
        case .mokaPot: return 300
        case .custom: return 25
        }
    }
}
