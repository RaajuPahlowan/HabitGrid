import SwiftUI

enum Palette {
    static let colors: [String] = [
        "#2DD4BF", "#22C55E", "#84CC16", "#EAB308",
        "#F97316", "#EF4444", "#EC4899", "#A855F7",
        "#6366F1", "#3B82F6", "#06B6D4", "#94A3B8"
    ]

    static let icons: [String] = [
        "checkmark", "book.fill", "figure.run", "drop.fill",
        "dumbbell.fill", "moon.fill", "leaf.fill", "pencil",
        "laptopcomputer", "heart.fill", "brain.head.profile", "fork.knife",
        "guitars.fill", "bicycle", "sun.max.fill", "nosign"
    ]
}

extension Color {
    /// Creates a color from a hex string such as "#2DD4BF" or "2DD4BF".
    init(hex: String) {
        let cleaned = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var value: UInt64 = 0
        Scanner(string: cleaned).scanHexInt64(&value)
        let r = Double((value >> 16) & 0xFF) / 255
        let g = Double((value >> 8) & 0xFF) / 255
        let b = Double(value & 0xFF) / 255
        self.init(.sRGB, red: r, green: g, blue: b, opacity: 1)
    }
}
