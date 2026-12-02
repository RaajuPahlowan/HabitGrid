//
//  HabitGridApp.swift
//
//  Created by Raaju Pahlowan on 1/12/26.
//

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
