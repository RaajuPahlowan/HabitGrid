//
//  HabitDetailView.swift
//
//  Created by Raaju Pahlowan on 1/12/26.
//


import SwiftData
import SwiftUI

struct HabitDetailView: View {
    @Environment(\.modelContext) private var context
    let habit: Habit

    @State private var visibleMonth: Date = Calendar.current.startOfDay(for: .now)
    @State private var showingEdit = false
    @State private var showingShare = false

    private var calendar: Calendar { .current }

    var body: some View {
        let stats = habit.stats
        let days = habit.completionDays

        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                HeatmapView(days: days, color: habit.color, weeks: 53, spacing: 1.5)
                    .padding(14)
                    .background(Color(.secondarySystemBackground), in: RoundedRectangle(cornerRadius: 16))

                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                    StatTile(title: "Current streak", value: stats.currentStreakText, color: habit.color)
                    StatTile(title: "Best streak", value: stats.bestStreakText, color: habit.color)
                    StatTile(title: "Total", value: "\(stats.total)", color: habit.color)
                    StatTile(title: "Last 30 days", value: "\(stats.last30Count)", color: habit.color)
                }

                monthCalendar(days: days)
            }
            .padding(16)
        }
        .navigationTitle(habit.name)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItemGroup(placement: .topBarTrailing) {
                Button { showingShare = true } label: { Label("Share", systemImage: "square.and.arrow.up") }
                Button { showingEdit = true } label: { Label("Edit", systemImage: "pencil") }
            }
        }
        .sheet(isPresented: $showingEdit) { HabitEditView(habit: habit) }
        .sheet(isPresented: $showingShare) { ShareSheetView(habit: habit) }
    }


    private func monthCalendar(days: Set<Date>) -> some View {
        let monthStart = calendar.dateInterval(of: .month, for: visibleMonth)?.start ?? visibleMonth
        let dayCount = calendar.range(of: .day, in: .month, for: monthStart)?.count ?? 30
        let leading = (calendar.component(.weekday, from: monthStart) - calendar.firstWeekday + 7) % 7
        let today = calendar.startOfDay(for: .now)
        let symbols = calendar.veryShortWeekdaySymbols
        let ordered = Array(symbols[(calendar.firstWeekday - 1)...] + symbols[..<(calendar.firstWeekday - 1)])

        return VStack(spacing: 10) {
            HStack {
                Button { shiftMonth(-1) } label: { Image(systemName: "chevron.left") }
                Spacer()
                Text(monthStart, format: .dateTime.month(.wide).year()).font(.headline)
                Spacer()
                Button { shiftMonth(1) } label: { Image(systemName: "chevron.right") }
                    .disabled(calendar.isDate(monthStart, equalTo: today, toGranularity: .month))
            }

            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 7), spacing: 8) {
                ForEach(Array(ordered.enumerated()), id: \.offset) { _, symbol in
                    Text(symbol).font(.caption2).foregroundStyle(.secondary)
                }
                ForEach(0..<leading, id: \.self) { _ in Color.clear.frame(height: 34) }
                ForEach(0..<dayCount, id: \.self) { offset in
                    let date = calendar.date(byAdding: .day, value: offset, to: monthStart)!
                    let done = days.contains(date)
                    let isFuture = date > today
                    Button {
                        habit.toggle(on: date, context: context)
                    } label: {
                        Text("\(offset + 1)")
                            .font(.subheadline)
                            .frame(maxWidth: .infinity, minHeight: 34)
                            .foregroundStyle(done ? Color.white : (isFuture ? Color(.tertiaryLabel) : Color.primary))
                            .background(done ? habit.color : Color.gray.opacity(0.15), in: RoundedRectangle(cornerRadius: 8))
                    }
                    .buttonStyle(.plain)
                    .disabled(isFuture)
                }
            }
        }
        .padding(14)
        .background(Color(.secondarySystemBackground), in: RoundedRectangle(cornerRadius: 16))
    }

    private func shiftMonth(_ value: Int) {
        if let next = calendar.date(byAdding: .month, value: value, to: visibleMonth) {
            visibleMonth = next
        }
    }
}

private struct StatTile: View {
    let title: String
    let value: String
    let color: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title).font(.caption).foregroundStyle(.secondary)
            Text(value).font(.title3.bold()).foregroundStyle(color)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(14)
        .background(Color(.secondarySystemBackground), in: RoundedRectangle(cornerRadius: 16))
    }
}
