import SwiftUI
import SwiftData

struct DashboardView: View {
    @Query(sort: [SortDescriptor(\ChargingSession.date, order: .reverse)])
    private var sessions: [ChargingSession]

    @State private var showAddSession = false

    private var vm: DashboardViewModel {
        DashboardViewModel(sessions: sessions)
    }

    var body: some View {
        NavigationStack {
            ZStack(alignment: .bottomTrailing) {
                ScrollView {
                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                        MetricCard(
                            title: "Month Cost",
                            value: vm.monthlyCost.currency,
                            subtitle: "Current month",
                            symbol: "indianrupeesign.circle"
                        )

                        MetricCard(
                            title: "Energy",
                            value: String(format: "%.1f kWh", vm.monthlyUnits),
                            subtitle: "Consumed",
                            symbol: "bolt.circle"
                        )

                        MetricCard(
                            title: "Avg/kWh",
                            value: vm.averageCostPerUnit.currency,
                            subtitle: "Efficiency",
                            symbol: "chart.line.uptrend.xyaxis"
                        )

                        MetricCard(
                            title: "Battery Health",
                            value: String(format: "%.0f%%", vm.batteryHealthScore),
                            subtitle: "Trend score",
                            symbol: "battery.100"
                        )
                    }

                    MonthlyCostChart(aggregates: vm.monthlyTrend)
                        .padding(.top, 8)
                }
                .padding()

                Button {
                    withAnimation(.spring(response: 0.35, dampingFraction: 0.8)) {
                        showAddSession = true
                    }
                } label: {
                    Image(systemName: "plus")
                        .font(.title2.weight(.bold))
                        .foregroundStyle(.black)
                        .padding()
                        .background(Color.electricGreen)
                        .clipShape(Circle())
                }
                .padding()
                .accessibilityLabel("Add Charging Session")
            }
            .navigationTitle("EV Dashboard")
            .sheet(isPresented: $showAddSession) {
                AddChargingSessionView()
            }
            .background(Color.black.opacity(0.95))
        }
    }
}
