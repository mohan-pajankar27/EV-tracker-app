import Foundation

/// Lightweight analytics aggregation for the dashboard.
struct DashboardViewModel {
    let sessions: [ChargingSession]

    private var currentMonthSessions: [ChargingSession] {
        let calendar = Calendar.current
        return sessions.filter { calendar.isDate($0.date, equalTo: .now, toGranularity: .month) }
    }

    var monthlyCost: Double {
        currentMonthSessions.reduce(0) { $0 + $1.totalCost }
    }

    var monthlyUnits: Double {
        currentMonthSessions.reduce(0) { $0 + $1.unitsConsumed }
    }

    var averageCostPerUnit: Double {
        guard monthlyUnits > 0 else { return 0 }
        return monthlyCost / monthlyUnits
    }

    /// Approximates pack health by average achieved charge gain efficiency over time.
    var batteryHealthScore: Double {
        guard !sessions.isEmpty else { return 100 }
        let gains = sessions.map(\.chargeGain)
        let averageGain = gains.reduce(0, +) / Double(gains.count)
        return max(70, min(100, 80 + averageGain / 3))
    }

    var monthlyTrend: [MonthlyAggregate] {
        let grouped = Dictionary(grouping: sessions) { session in
            let components = Calendar.current.dateComponents([.year, .month], from: session.date)
            return Calendar.current.date(from: components) ?? .now
        }

        return grouped
            .map { monthDate, sessions in
                MonthlyAggregate(
                    month: monthDate,
                    totalCost: sessions.reduce(0) { $0 + $1.totalCost },
                    totalUnits: sessions.reduce(0) { $0 + $1.unitsConsumed }
                )
            }
            .sorted { $0.month < $1.month }
    }
}

struct MonthlyAggregate: Identifiable {
    let id = UUID()
    let month: Date
    let totalCost: Double
    let totalUnits: Double
}
