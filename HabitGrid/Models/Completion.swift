//
//  Completion.swift
//
//  Created by Raaju Pahlowan on 1/12/26.
//


import Foundation
import SwiftData

@Model
final class Completion {
    var day: Date
    var habit: Habit?

    init(day: Date, habit: Habit? = nil) {
        self.day = Calendar.current.startOfDay(for: day)
        self.habit = habit
    }
}
