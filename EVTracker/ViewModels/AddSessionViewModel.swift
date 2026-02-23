import Foundation
import SwiftData

@Observable
final class AddSessionViewModel {
    var date: Date = .now
    var location: ChargingLocation = .home
    var unitsConsumed: String = ""
    var costPerUnit: String = ""
    var batteryBefore: String = ""
    var batteryAfter: String = ""
    var distanceCovered: String = ""
    var notes: String = ""

    var totalCost: Double {
        (Double(unitsConsumed) ?? 0) * (Double(costPerUnit) ?? 0)
    }

    var canSave: Bool {
        guard let units = Double(unitsConsumed),
              let unitCost = Double(costPerUnit),
              let before = Double(batteryBefore),
              let after = Double(batteryAfter) else {
            return false
        }

        return units > 0 && unitCost >= 0 && (0...100).contains(before) && (0...100).contains(after)
    }

    func save(into context: ModelContext, vehicle: EVVehicle?) {
        let session = ChargingSession(
            date: date,
            location: location,
            unitsConsumed: Double(unitsConsumed) ?? 0,
            costPerUnit: Double(costPerUnit) ?? 0,
            batteryBefore: Double(batteryBefore) ?? 0,
            batteryAfter: Double(batteryAfter) ?? 0,
            distanceCovered: Double(distanceCovered),
            notes: notes,
            vehicle: vehicle
        )

        context.insert(session)
    }
}
