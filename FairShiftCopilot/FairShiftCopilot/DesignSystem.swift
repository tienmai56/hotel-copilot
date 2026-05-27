import SwiftUI

// MARK: - Design System

struct DS {
    // Colors — earthy, warm, low-visual-noise
    static let bg = Color(hex: "F5F3EE")
    static let surface = Color.white
    static let surfaceAlt = Color(hex: "EDEAE3")
    static let ink = Color(hex: "1A1A18")
    static let inkSoft = Color(hex: "6B6860")
    static let inkMuted = Color(hex: "A8A49B")
    static let accent = Color(hex: "2D6A4F")
    static let accentLight = Color(hex: "D8F3DC")
    static let accentGlow = Color(hex: "40916C")
    static let warn = Color(hex: "D4A017")
    static let warnLight = Color(hex: "FFF8E1")
    static let danger = Color(hex: "C1440E")
    static let dangerLight = Color(hex: "FFE4D6")
    static let blue = Color(hex: "2563EB")
    static let blueLight = Color(hex: "DBEAFE")
    static let deepGreen = Color(hex: "1B4332")
}

extension Color {
    init(hex: String) {
        let scanner = Scanner(string: hex)
        var rgb: UInt64 = 0
        scanner.scanHexInt64(&rgb)
        self.init(
            red: Double((rgb >> 16) & 0xFF) / 255,
            green: Double((rgb >> 8) & 0xFF) / 255,
            blue: Double(rgb & 0xFF) / 255
        )
    }
}
