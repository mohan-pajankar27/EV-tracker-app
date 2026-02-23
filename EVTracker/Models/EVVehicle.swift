import Foundation
import SwiftData

/// Future-ready multi-vehicle model.
@Model
final class EVVehicle {
    var id: UUID
    var name: String
    var manufacturer: String
    var modelName: String
    var batteryCapacityKWh: Double
    var createdAt: Date

    @Relationship(deleteRule: .cascade, inverse: \ChargingSession.vehicle)
    var sessions: [ChargingSession]

    init(
        id: UUID = UUID(),
        name: String,
        manufacturer: String,
        modelName: String,
        batteryCapacityKWh: Double,
        createdAt: Date = .now,
        sessions: [ChargingSession] = []
    ) {
        self.id = id
        self.name = name
        self.manufacturer = manufacturer
        self.modelName = modelName
        self.batteryCapacityKWh = batteryCapacityKWh
        self.createdAt = createdAt
        self.sessions = sessions
    }
}

extension EVVehicle {
    static let preview = EVVehicle(
        name: "Primary EV",
        manufacturer: "Tesla",
        modelName: "Model Y",
        batteryCapacityKWh: 75
    )
}
