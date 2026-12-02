//
//  HabitListView.swift
//
//  Created by Raaju Pahlowan on 1/12/26.
//


import SwiftData
import SwiftUI

struct HabitListView: View {
    @Environment(\.modelContext) private var context
    @Query(sort: \Habit.sortOrder) private var habits: [Habit]
    @State private var showingNew = false
    @State private var habitsPendingDeletion: [Habit] = []
    @State private var showingDeleteConfirmation = false

    var body: some View {
        NavigationStack {
            Group {
                if habits.isEmpty {
                    ContentUnavailableView {
                        Label("No habits yet", systemImage: "square.grid.3x3.fill")
                    } description: {
                        Text("Add your first habit and fill in the grid, one tile a day.")
                    } actions: {
                        Button("Add a habit") { showingNew = true }
                            .buttonStyle(.borderedProminent)
                    }
                } else {
                    List {
                        ForEach(habits) { habit in
                            NavigationLink(value: habit) {
                                HabitCardView(habit: habit)
                            }
                            .listRowSeparator(.hidden)
                            .listRowBackground(Color.clear)
                            .listRowInsets(EdgeInsets(top: 6, leading: 16, bottom: 6, trailing: 16))
                        }
                        .onDelete(perform: delete)
                        .onMove(perform: move)
                    }
                    .listStyle(.plain)
                }
            }
            .navigationTitle("HabitGrid")
            .navigationDestination(for: Habit.self) { habit in
                HabitDetailView(habit: habit)
            }
            .toolbar {
                if !habits.isEmpty {
                    ToolbarItem(placement: .topBarLeading) { EditButton() }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showingNew = true
                    } label: {
                        Label("Add habit", systemImage: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingNew) {
                HabitEditView(habit: nil, nextSortOrder: (habits.map(\.sortOrder).max() ?? -1) + 1)
            }
            .alert(habitsPendingDeletion.count == 1 ? "Delete habit?" : "Delete habits?", isPresented: $showingDeleteConfirmation) {
                Button("Cancel", role: .cancel) {
                    habitsPendingDeletion.removeAll()
                }
                Button("Delete", role: .destructive) {
                    for habit in habitsPendingDeletion { context.delete(habit) }
                    habitsPendingDeletion.removeAll()
                }
            } message: {
                if let habit = habitsPendingDeletion.first, habitsPendingDeletion.count == 1 {
                    Text("\"\(habit.name)\" and all its check-ins will be permanently deleted. This cannot be undone.")
                } else {
                    Text("These \(habitsPendingDeletion.count) habits and all their check-ins will be permanently deleted. This cannot be undone.")
                }
            }
        }
    }

    private func delete(at offsets: IndexSet) {
        habitsPendingDeletion = offsets.map { habits[$0] }
        showingDeleteConfirmation = !habitsPendingDeletion.isEmpty
    }

    private func move(from source: IndexSet, to destination: Int) {
        var reordered = habits
        reordered.move(fromOffsets: source, toOffset: destination)
        for (index, habit) in reordered.enumerated() { habit.sortOrder = index }
    }
}
