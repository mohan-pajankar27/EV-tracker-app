import Foundation

enum ChargingLocation: String, Codable, CaseIterable, Identifiable {
    case home = "Home"
    case publicStation = "Public"
    case fastCharger = "Fast Charger"

    var id: String { rawValue }

    var symbolName: String {
        switch self {
        case .home:
            return "house.fill"
        case .publicStation:
            return "bolt.car.fill"
        case .fastCharger:
            return "bolt.fill"
        }
    }
}
