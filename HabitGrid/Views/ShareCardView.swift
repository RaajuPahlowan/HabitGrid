import SwiftUI

enum ShareTheme: String, CaseIterable, Identifiable {
    case dark, light

    var id: String { rawValue }
    var label: String { rawValue.capitalized }

    var background: Color { self == .dark ? Color(hex: "#0A0A0B") : Color(hex: "#F8FAFC") }
    var primaryText: Color { self == .dark ? .white : Color(hex: "#0F172A") }
    var secondaryText: Color { self == .dark ? Color.white.opacity(0.6) : Color(hex: "#0F172A").opacity(0.55) }
    var emptyTile: Color { self == .dark ? Color.white.opacity(0.1) : Color.black.opacity(0.08) }
}

enum ShareFormat: String, CaseIterable, Identifiable {
    case square, story

    var id: String { rawValue }
    var label: String { self == .square ? "Square" : "Story" }

    /// Point size; rendered at 3x → 1080×1080 or 1080×1920.
    var size: CGSize { self == .square ? CGSize(width: 360, height: 360) : CGSize(width: 360, height: 640) }
    var weeks: Int { self == .square ? 53 : 26 }
}

/// A fixed-size, self-contained card that is rendered to an image for sharing.
/// Takes plain values (not the SwiftData model) and uses explicit colors so the
/// rendered image doesn't depend on the device's light/dark setting.
struct ShareCardView: View {
    let name: String
    let icon: String
    let color: Color
    let days: Set<Date>
    let stats: HabitStats
    let theme: ShareTheme
    let format: ShareFormat

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack(spacing: 12) {
                Image(systemName: icon)
                    .font(.title3.weight(.semibold))
                    .foregroundStyle(.white)
                    .frame(width: 44, height: 44)
                    .background(color, in: RoundedRectangle(cornerRadius: 12))
                Text(name)
                    .font(.title2.weight(.bold))
                    .foregroundStyle(theme.primaryText)
                    .lineLimit(2)
                Spacer(minLength: 0)
            }

            Spacer(minLength: 16)

            HeatmapView(days: days, color: color, weeks: format.weeks, spacing: format == .square ? 1.5 : 2.5, emptyColor: theme.emptyTile)

            Spacer(minLength: 16)

            HStack(alignment: .top, spacing: 0) {
                stat("Current streak", stats.currentStreakText)
                stat("Best streak", stats.bestStreakText)
                stat("Total", "\(stats.total)")
            }

            if format == .story { Spacer(minLength: 24) }

            Text("HabitGrid")
                .font(.caption.weight(.semibold))
                .foregroundStyle(theme.secondaryText)
                .padding(.top, 16)
        }
        .padding(24)
        .frame(width: format.size.width, height: format.size.height, alignment: .topLeading)
        .background(theme.background)
    }

    private func stat(_ title: String, _ value: String) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(value).font(.headline).foregroundStyle(color)
            Text(title).font(.caption2).foregroundStyle(theme.secondaryText)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
