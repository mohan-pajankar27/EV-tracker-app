import SwiftUI
import SwiftData

struct AddChargingSessionView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    @Query(sort: [SortDescriptor(\EVVehicle.createdAt, order: .forward)])
    private var vehicles: [EVVehicle]

    @State private var vm = AddSessionViewModel()
    @State private var selectedVehicle: EVVehicle?

    var body: some View {
        NavigationStack {
            Form {
                Section("Session Details") {
                    DatePicker("Date", selection: $vm.date, displayedComponents: .date)

                    Picker("Location", selection: $vm.location) {
                        ForEach(ChargingLocation.allCases) { location in
                            Label(location.rawValue, systemImage: location.symbolName)
                                .tag(location)
                        }
                    }

                    if !vehicles.isEmpty {
                        Picker("Vehicle", selection: $selectedVehicle) {
                            Text("Default").tag(nil as EVVehicle?)
                            ForEach(vehicles) { vehicle in
                                Text(vehicle.name).tag(vehicle as EVVehicle?)
                            }
                        }
                    }
                }

                Section("Charging Inputs") {
                    TextField("Units consumed (kWh)", text: $vm.unitsConsumed)
                        .keyboardType(.decimalPad)
                    TextField("Cost per unit", text: $vm.costPerUnit)
                        .keyboardType(.decimalPad)
                    TextField("Battery % before", text: $vm.batteryBefore)
                        .keyboardType(.numberPad)
                    TextField("Battery % after", text: $vm.batteryAfter)
                        .keyboardType(.numberPad)
                    TextField("Distance covered (optional)", text: $vm.distanceCovered)
                        .keyboardType(.decimalPad)
                }

                Section("Auto Calculation") {
                    HStack {
                        Text("Total Cost")
                        Spacer()
                        Text(vm.totalCost.currency)
                            .fontWeight(.semibold)
                            .foregroundStyle(.electricGreen)
                    }
                }

                Section("Notes") {
                    TextField("Optional notes", text: $vm.notes, axis: .vertical)
                }
            }
            .navigationTitle("Add Session")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }

                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        vm.save(into: modelContext, vehicle: selectedVehicle)
                        dismiss()
                    }
                    .disabled(!vm.canSave)
                }
            }
        }
    }
}
