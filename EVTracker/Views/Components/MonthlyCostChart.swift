import SwiftUI
import Charts

struct MonthlyCostChart: View {
    let aggregates: [MonthlyAggregate]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Monthly Trend")
                .font(.headline)

            Chart(aggregates) { item in
                LineMark(
                    x: .value("Month", item.month, unit: .month),
                    y: .value("Cost", item.totalCost)
                )
                .foregroundStyle(.electricGreen)
                .interpolationMethod(.catmullRom)

                AreaMark(
                    x: .value("Month", item.month, unit: .month),
                    y: .value("Cost", item.totalCost)
                )
                .foregroundStyle(.electricGreen.opacity(0.2))
                .interpolationMethod(.catmullRom)
            }
            .frame(height: 180)
        }
        .premiumCardStyle()
    }
}
