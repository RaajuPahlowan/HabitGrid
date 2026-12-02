//
//  HabitEditView.swift
//
//  Created by Raaju Pahlowan on 1/12/26.
//


import SwiftData
import SwiftUI

struct HabitEditView: View {
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss

    let habit: Habit?
    var nextSortOrder: Int = 0

    @State private var name: String
    @State private var icon: String
    @State private var colorHex: String
    @State private var period: GoalPeriod
    @State private var goalCount: Int

    init(habit: Habit?, nextSortOrder: Int = 0) {
        self.habit = habit
        self.nextSortOrder = nextSortOrder
        _name = State(initialValue: habit?.name ?? "")
        _icon = State(initialValue: habit?.icon ?? Palette.icons[0])
        _colorHex = State(initialValue: habit?.colorHex ?? Palette.colors[0])
        _period = State(initialValue: habit?.goalPeriod ?? .daily)
        _goalCount = State(initialValue: habit?.goalCount ?? 1)
    }

    private var tint: Color { Color(hex: colorHex) }
    private var canSave: Bool { !name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty }

    var body: some View {
        NavigationStack {
            Form {
                Section("Name") {
                    TextField("e.g. Read 20 pages", text: $name)
                }

                Section("Icon") {
                    LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 8), spacing: 12) {
                        ForEach(Palette.icons, id: \.self) { symbol in
                            Image(systemName: symbol)
                                .frame(width: 32, height: 32)
                                .foregroundStyle(symbol == icon ? .white : .primary)
                                .background(symbol == icon ? tint : Color.clear, in: Circle())
                                .onTapGesture { icon = symbol }
                        }
                    }
                    .padding(.vertical, 4)
                }

                Section("Color") {
                    LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 6), spacing: 12) {
                        ForEach(Palette.colors, id: \.self) { hex in
                            Circle()
                                .fill(Color(hex: hex))
                                .frame(width: 32, height: 32)
                                .overlay {
                                    if hex == colorHex {
                                        Image(systemName: "checkmark").font(.caption.bold()).foregroundStyle(.white)
                                    }
                                }
                                .onTapGesture { colorHex = hex }
                        }
                    }
                    .padding(.vertical, 4)
                }

                Section("Goal") {
                    Picker("Frequency", selection: $period) {
                        ForEach(GoalPeriod.allCases) { Text($0.label).tag($0) }
                    }
                    if period != .daily {
                        Stepper("\(goalCount)× a \(period.unitName)", value: $goalCount, in: 1...(period == .weekly ? 7 : 31))
                    }
                }
            }
            .navigationTitle(habit == nil ? "New habit" : "Edit habit")
            .navigationBarTitleDisplayMode(.inline)
            .onChange(of: period) {
                goalCount = min(max(1, goalCount), period == .weekly ? 7 : 31)
            }
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save", action: save).disabled(!canSave)
                }
            }
        }
    }

    private func save() {
        let trimmed = name.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        let count = period == .daily ? 1 : min(max(1, goalCount), period == .weekly ? 7 : 31)
        if let habit {
            habit.name = trimmed
            habit.icon = icon
            habit.colorHex = colorHex
            habit.goalPeriod = period
            habit.goalCount = count
        } else {
            context.insert(Habit(
                name: trimmed, icon: icon, colorHex: colorHex,
                goalPeriod: period, goalCount: count, sortOrder: nextSortOrder
            ))
        }
        dismiss()
    }
}
