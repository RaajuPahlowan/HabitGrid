//
//  HabitStatsTests.swift
//
//  Created by Raaju Pahlowan on 1/12/26.
//


import XCTest
@testable import HabitGrid

final class HabitStatsTests: XCTestCase {
    private var calendar: Calendar = {
        var cal = Calendar(identifier: .gregorian)
        cal.timeZone = TimeZone(identifier: "UTC")!
        cal.firstWeekday = 2 // Monday
        return cal
    }()

    private func day(_ y: Int, _ m: Int, _ d: Int) -> Date {
        calendar.startOfDay(for: calendar.date(from: DateComponents(year: y, month: m, day: d))!)
    }

    func testDailyCurrentStreakCountsConsecutiveDays() {
        let today = day(2026, 12, 2)
        let days: Set<Date> = [day(2026, 12, 2), day(2026, 12, 1), day(2026, 11, 30)]
        let stats = HabitStats(days: days, period: .daily, goalCount: 1, today: today, calendar: calendar)
        XCTAssertEqual(stats.currentStreak, 3)
        XCTAssertEqual(stats.bestStreak, 3)
        XCTAssertEqual(stats.total, 3)
    }

    func testDailyStreakSurvivesUntilEndOfToday() {
        // Nothing logged yet today, but yesterday and the day before were.
        let today = day(2026, 12, 2)
        let days: Set<Date> = [day(2026, 12, 1), day(2026, 11, 30)]
        let stats = HabitStats(days: days, period: .daily, goalCount: 1, today: today, calendar: calendar)
        XCTAssertEqual(stats.currentStreak, 2)
    }

    func testMissedDayBreaksCurrentButKeepsBest() {
        let today = day(2026, 12, 10)
        let days: Set<Date> = [day(2026, 12, 1), day(2026, 12, 2), day(2026, 12, 3), day(2026, 12, 10)]
        let stats = HabitStats(days: days, period: .daily, goalCount: 1, today: today, calendar: calendar)
        XCTAssertEqual(stats.currentStreak, 1)
        XCTAssertEqual(stats.bestStreak, 3)
    }

    func testWeeklyGoalStreakCountsWeeksThatMeetTheGoal() {
        // Mon 2026-11-23 week and Mon 2026-11-30 week both have 3 completions; goal is 3x/week.
        let today = day(2026, 12, 2)
        let days: Set<Date> = [
            day(2026, 11, 23), day(2026, 11, 25), day(2026, 11, 27),
            day(2026, 11, 30), day(2026, 12, 1), day(2026, 12, 2)
        ]
        let stats = HabitStats(days: days, period: .weekly, goalCount: 3, today: today, calendar: calendar)
        XCTAssertEqual(stats.currentStreak, 2)
        XCTAssertEqual(stats.unit, "week")
    }

    func testWeeklyGoalNotMetDoesNotCount() {
        let today = day(2026, 12, 2)
        let days: Set<Date> = [day(2026, 11, 30), day(2026, 12, 1)] // only 2 of 3
        let stats = HabitStats(days: days, period: .weekly, goalCount: 3, today: today, calendar: calendar)
        XCTAssertEqual(stats.currentStreak, 0)
        XCTAssertEqual(stats.bestStreak, 0)
    }

    func testEmptyHabit() {
        let stats = HabitStats(days: [], period: .daily, goalCount: 1, today: day(2026, 12, 2), calendar: calendar)
        XCTAssertEqual(stats.total, 0)
        XCTAssertEqual(stats.currentStreak, 0)
        XCTAssertEqual(stats.last30Count, 0)
    }

    func testCompletionsOnTheSameDayCountOnce() {
        let today = day(2026, 12, 2)
        let midday = calendar.date(byAdding: .hour, value: 12, to: today)!
        let stats = HabitStats(days: [today, midday], period: .weekly, goalCount: 2, today: today, calendar: calendar)
        XCTAssertEqual(stats.total, 1)
        XCTAssertEqual(stats.last30Count, 1)
        XCTAssertEqual(stats.currentStreak, 0)
    }

    func testFutureCompletionsDoNotInflateStats() {
        let today = day(2026, 12, 2)
        let stats = HabitStats(days: [today, day(2026, 12, 3)], period: .weekly, goalCount: 2, today: today, calendar: calendar)
        XCTAssertEqual(stats.total, 1)
        XCTAssertEqual(stats.last30Count, 1)
        XCTAssertEqual(stats.bestStreak, 0)
    }

    func testLast30DaysIncludesTodayAnd29DaysAgo() {
        let today = day(2026, 12, 2)
        let stats = HabitStats(days: [day(2026, 11, 2), day(2026, 11, 3), today], period: .daily, goalCount: 1, today: today, calendar: calendar)
        XCTAssertEqual(stats.total, 3)
        XCTAssertEqual(stats.last30Count, 2)
    }
}
