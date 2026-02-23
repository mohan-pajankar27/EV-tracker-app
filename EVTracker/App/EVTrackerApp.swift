import SwiftUI
import SwiftData

@main
struct EVTrackerApp: App {
    var body: some Scene {
        WindowGroup {
            RootTabView()
                .modelContainer(PersistenceController.shared.container)
                .preferredColorScheme(.dark)
        }
    }
}
