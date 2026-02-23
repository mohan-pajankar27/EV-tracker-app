import Foundation
import SwiftData

/// Represents one charging event for a specific EV.
@Model
final class ChargingSession {
    var id: UUID
    var date: Date
    var location: ChargingLocation
    var unitsConsumed: Double
    var costPerUnit: Double
    var batteryBefore: Double
    var batteryAfter: Double
    var distanceCovered: Double?
    var notes: String
    var vehicle: EVVehicle?

    init(
        id: UUID = UUID(),
        date: Date = .now,
        location: ChargingLocation,
        unitsConsumed: Double,
        costPerUnit: Double,
        batteryBefore: Double,
        batteryAfter: Double,
        distanceCovered: Double? = nil,
        notes: String = "",
        vehicle: EVVehicle? = nil
    ) {
        self.id = id
        self.date = date
        self.location = location
        self.unitsConsumed = unitsConsumed
        self.costPerUnit = costPerUnit
        self.batteryBefore = batteryBefore
        self.batteryAfter = batteryAfter
        self.distanceCovered = distanceCovered
        self.notes = notes
        self.vehicle = vehicle
    }

    /// Auto-calculated value used by dashboard, history, and insights.
    var totalCost: Double {
        unitsConsumed * costPerUnit
    }

    var chargeGain: Double {
        max(0, batteryAfter - batteryBefore)
    }
}

extension ChargingSession {
    static let preview: ChargingSession = .init(
        location: .home,
        unitsConsumed: 22.4,
        costPerUnit: 0.22,
        batteryBefore: 20,
        batteryAfter: 80,
        distanceCovered: 130,
        notes: "Overnight charging"
    )
}
