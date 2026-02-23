import SwiftUI

struct ProfileView: View {
    var body: some View {
        NavigationStack {
            List {
                Section("Future-ready") {
                    Label("Multiple vehicles", systemImage: "car.2")
                    Label("CSV Export", systemImage: "square.and.arrow.up")
                    Label("Cloud sync preparation", systemImage: "icloud")
                    Label("Analytics integration hooks", systemImage: "chart.bar.doc.horizontal")
                }
            }
            .navigationTitle("Profile")
        }
    }
}
