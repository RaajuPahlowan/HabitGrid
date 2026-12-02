import Foundation
import SwiftData

@Model
final class Completion {
    /// Always the start of the day (local calendar) the habit was completed.
    var day: Date
    var habit: Habit?

    init(day: Date, habit: Habit? = nil) {
        self.day = Calendar.current.startOfDay(for: day)
        self.habit = habit
    }
}
