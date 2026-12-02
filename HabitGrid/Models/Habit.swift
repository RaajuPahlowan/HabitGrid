//
//  Habit.swift
//
//  Created by Raaju Pahlowan on 1/12/26.
//


import Foundation
import SwiftData
import SwiftUI

enum GoalPeriod: String, CaseIterable, Identifiable {
    case daily, weekly, monthly

    var id: String { rawValue }

    var label: String {
        switch self {
        case .daily: "Every day"
        case .weekly: "Per week"
        case .monthly: "Per month"
        }
    }

    var component: Calendar.Component {
        switch self {
        case .daily: .day
        case .weekly: .weekOfYear
        case .monthly: .month
        }
    }

    var unitName: String {
        switch self {
        case .daily: "day"
        case .weekly: "week"
        case .monthly: "month"
        }
    }
}

@Model
final class Habit {
    var id: UUID
    var name: String
    var icon: String
    var colorHex: String
    var goalPeriodRaw: String
    var goalCount: Int
    var createdAt: Date
    var sortOrder: Int

    @Relationship(deleteRule: .cascade, inverse: \Completion.habit)
    var completions: [Completion]

    init(
        name: String,
        icon: String = "checkmark",
        colorHex: String = Palette.colors[0],
        goalPeriod: GoalPeriod = .daily,
        goalCount: Int = 1,
        sortOrder: Int = 0
    ) {
        self.id = UUID()
        self.name = name
        self.icon = icon
        self.colorHex = colorHex
        self.goalPeriodRaw = goalPeriod.rawValue
        self.goalCount = goalCount
        self.createdAt = .now
        self.sortOrder = sortOrder
        self.completions = []
    }

    var goalPeriod: GoalPeriod {
        get { GoalPeriod(rawValue: goalPeriodRaw) ?? .daily }
        set { goalPeriodRaw = newValue.rawValue }
    }

    var color: Color { Color(hex: colorHex) }

    var completionDays: Set<Date> { Set(completions.map(\.day)) }

    var goalDescription: String {
        goalPeriod == .daily ? "Every day" : "\(goalCount)× a \(goalPeriod.unitName)"
    }

    func isDone(on date: Date, calendar: Calendar = .current) -> Bool {
        let day = calendar.startOfDay(for: date)
        return completions.contains { $0.day == day }
    }

    func toggle(on date: Date, context: ModelContext, calendar: Calendar = .current) {
        let day = calendar.startOfDay(for: date)
        if let existing = completions.first(where: { $0.day == day }) {
            context.delete(existing)
        } else {
            context.insert(Completion(day: day, habit: self))
        }
    }
}
