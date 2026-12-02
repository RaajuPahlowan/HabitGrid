//
//  HabitCardView.swift
//
//  Created by Raaju Pahlowan on 1/12/26.
//


import SwiftData
import SwiftUI

struct HabitCardView: View {
    @Environment(\.modelContext) private var context
    let habit: Habit

    var body: some View {
        let done = habit.isDone(on: .now)
        let stats = habit.stats

        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 12) {
                Image(systemName: habit.icon)
                    .font(.headline)
                    .foregroundStyle(.white)
                    .frame(width: 36, height: 36)
                    .background(habit.color, in: RoundedRectangle(cornerRadius: 10))

                VStack(alignment: .leading, spacing: 2) {
                    Text(habit.name)
                        .font(.headline)
                        .lineLimit(1)
                    Text("\(stats.currentStreakText) streak · \(habit.goalDescription)")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

                Spacer()

                Button {
                    habit.toggle(on: .now, context: context)
                } label: {
                    Image(systemName: done ? "checkmark.circle.fill" : "circle")
                        .font(.title)
                        .foregroundStyle(done ? habit.color : .secondary)
                        .contentTransition(.symbolEffect(.replace))
                }
                .buttonStyle(.plain)
                .sensoryFeedback(.success, trigger: done) { _, new in new }
                .accessibilityLabel(done ? "Mark \(habit.name) not done today" : "Mark \(habit.name) done today")
            }

            HeatmapView(days: habit.completionDays, color: habit.color)
        }
        .padding(14)
        .background(Color(.secondarySystemBackground), in: RoundedRectangle(cornerRadius: 16))
    }
}
