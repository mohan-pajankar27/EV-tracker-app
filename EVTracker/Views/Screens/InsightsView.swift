import SwiftUI
import SwiftData
import Charts

struct InsightsView: View {
    @Query(sort: [SortDescriptor(\ChargingSession.date, order: .forward)])
    private var sessions: [ChargingSession]

    private var vm: InsightsViewModel {
        InsightsViewModel(sessions: sessions)
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 12) {
                    MetricCard(
                        title: "Monthly Expense",
                        value: vm.monthlyExpense.currency,
                        subtitle: "This month",
                        symbol: "creditcard"
                    )

                    MetricCard(
                        title: "Monthly Energy",
                        value: String(format: "%.1f kWh", vm.monthlyUnits),
                        subtitle: "This month",
                        symbol: "bolt.fill"
                    )

                    MetricCard(
                        title: "Cost per km",
                        value: vm.costPerKM.currency,
                        subtitle: "Uses optional distance",
                        symbol: "road.lanes"
                    )

                    VStack(alignment: .leading, spacing: 12) {
                        Text("Battery Degradation Trend")
                            .font(.headline)

                        Chart(vm.batteryTrend) {
                            LineMark(
                                x: .value("Date", $0.date),
                                y: .value("Health", $0.healthProxy)
                            )
                            .foregroundStyle(.orange)
                        }
                        .frame(height: 180)
                    }
                    .premiumCardStyle()
                }
                .padding()
            }
            .navigationTitle("Insights")
        }
    }
}
