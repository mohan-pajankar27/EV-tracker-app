import SwiftUI
import SwiftData

struct HistoryView: View {
    @Query(sort: [SortDescriptor(\ChargingSession.date, order: .reverse)])
    private var sessions: [ChargingSession]

    @State private var selectedMonth = Date()

    private var filteredSessions: [ChargingSession] {
        let calendar = Calendar.current
        return sessions.filter { calendar.isDate($0.date, equalTo: selectedMonth, toGranularity: .month) }
    }

    var body: some View {
        NavigationStack {
            List {
                DatePicker("Month", selection: $selectedMonth, displayedComponents: [.date])
                    .datePickerStyle(.compact)

                ForEach(filteredSessions) { session in
                    VStack(alignment: .leading, spacing: 6) {
                        HStack {
                            Text(session.date, style: .date)
                                .font(.headline)
                            Spacer()
                            Text(session.totalCost.currency)
                                .foregroundStyle(.electricGreen)
                        }

                        Text(String(format: "%.1f kWh · %@", session.unitsConsumed, session.location.rawValue))
                            .foregroundStyle(.secondary)
                            .font(.subheadline)
                    }
                    .padding(.vertical, 4)
                }
            }
            .navigationTitle("Charging History")
        }
    }
}
