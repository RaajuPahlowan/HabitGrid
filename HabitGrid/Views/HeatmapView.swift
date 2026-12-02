import SwiftUI

/// GitHub-style year heatmap. Drawn with a single Canvas (no per-tile views) so it stays
/// fast even with many habits on screen. Today sits at the right-hand edge.
struct HeatmapView: View {
    let days: Set<Date>
    let color: Color
    var weeks: Int = 26
    var spacing: CGFloat = 2
    var emptyColor: Color = Color.gray.opacity(0.22)

    var body: some View {
        Canvas { context, size in
            let calendar = Calendar.current
            let today = calendar.startOfDay(for: .now)
            let todayRow = (calendar.component(.weekday, from: today) - calendar.firstWeekday + 7) % 7

            let cell = (size.width - spacing * CGFloat(weeks - 1)) / CGFloat(weeks)
            guard cell > 0 else { return }
            let radius = cell * 0.25

            for column in 0..<weeks {
                for row in 0..<7 {
                    let offset = (weeks - 1 - column) * 7 + (todayRow - row)
                    if offset < 0 { continue } // future days in the current week
                    guard let date = calendar.date(byAdding: .day, value: -offset, to: today) else { continue }

                    let rect = CGRect(
                        x: CGFloat(column) * (cell + spacing),
                        y: CGFloat(row) * (cell + spacing),
                        width: cell,
                        height: cell
                    )
                    let path = Path(roundedRect: rect, cornerRadius: radius)
                    context.fill(path, with: .color(days.contains(date) ? color : emptyColor))
                }
            }
        }
        .aspectRatio(CGFloat(weeks) / 7, contentMode: .fit)
    }
}
