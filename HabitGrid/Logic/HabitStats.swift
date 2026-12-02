import Foundation

/// Pure stats computation. Takes plain values (no SwiftData) so it is cheap and easy to unit test.
struct HabitStats: Equatable {
    let total: Int
    let currentStreak: Int
    let bestStreak: Int
    let last30Count: Int
    let unit: String   // "day", "week" or "month"

    init(
        days: Set<Date>,
        period: GoalPeriod,
        goalCount: Int,
        today: Date = .now,
        calendar: Calendar = .current
    ) {
        let todayStart = calendar.startOfDay(for: today)
        let validDays = Set(days.map { calendar.startOfDay(for: $0) }.filter { $0 <= todayStart })
        let component = period.component
        let needed = period == .daily ? 1 : max(1, goalCount)

        // Count completions per period bucket (a bucket is a day, week or month start).
        var counts: [Date: Int] = [:]
        for day in validDays {
            guard let start = calendar.dateInterval(of: component, for: day)?.start else { continue }
            counts[start, default: 0] += 1
        }
        let met = Set(counts.filter { $0.value >= needed }.keys)

        func next(_ date: Date) -> Date? {
            calendar.date(byAdding: component, value: 1, to: date)
        }
        func previous(_ date: Date) -> Date? {
            calendar.date(byAdding: component, value: -1, to: date)
        }

        // Current streak: walk back from the current period. The current period gets a
        // grace pass if it isn't met yet, so a streak doesn't reset mid-day or mid-week.
        var current = 0
        if var cursor = calendar.dateInterval(of: component, for: todayStart)?.start {
            if !met.contains(cursor), let prev = previous(cursor) { cursor = prev }
            while met.contains(cursor) {
                current += 1
                guard let prev = previous(cursor) else { break }
                cursor = prev
            }
        }

        // Best streak: longest run of consecutive met periods.
        var best = 0
        var run = 0
        var last: Date?
        for start in met.sorted() {
            if let last, next(last) == start { run += 1 } else { run = 1 }
            best = max(best, run)
            last = start
        }

        let cutoff = calendar.date(byAdding: .day, value: -29, to: todayStart) ?? todayStart
        self.total = validDays.count
        self.currentStreak = current
        self.bestStreak = best
        self.last30Count = validDays.filter { $0 >= cutoff }.count
        self.unit = period.unitName
    }

    var currentStreakText: String { "\(currentStreak) \(unit)\(currentStreak == 1 ? "" : "s")" }
    var bestStreakText: String { "\(bestStreak) \(unit)\(bestStreak == 1 ? "" : "s")" }
}

extension Habit {
    var stats: HabitStats {
        HabitStats(days: completionDays, period: goalPeriod, goalCount: goalCount)
    }
}
