import Foundation

struct InsightsViewModel {
    let sessions: [ChargingSession]

    var monthlyExpense: Double {
        sessionsThisMonth.reduce(0) { $0 + $1.totalCost }
    }

    var monthlyUnits: Double {
        sessionsThisMonth.reduce(0) { $0 + $1.unitsConsumed }
    }

    var monthlyDistance: Double {
        sessionsThisMonth.compactMap(\.distanceCovered).reduce(0, +)
    }

    var costPerKM: Double {
        guard monthlyDistance > 0 else { return 0 }
        return monthlyExpense / monthlyDistance
    }

    var sessionsThisMonth: [ChargingSession] {
        let calendar = Calendar.current
        return sessions.filter { calendar.isDate($0.date, equalTo: .now, toGranularity: .month) }
    }

    var batteryTrend: [BatteryDataPoint] {
        sessions
            .sorted { $0.date < $1.date }
            .map { BatteryDataPoint(date: $0.date, healthProxy: 100 - ((100 - $0.batteryAfter) * 0.1)) }
    }
}

struct BatteryDataPoint: Identifiable {
    let id = UUID()
    let date: Date
    let healthProxy: Double
}
