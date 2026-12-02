import SwiftData
import SwiftUI

@main
struct HabitGridApp: App {
    var body: some Scene {
        WindowGroup {
            HabitListView()
        }
        .modelContainer(for: [Habit.self, Completion.self])
    }
}
