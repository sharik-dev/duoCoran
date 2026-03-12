import SwiftUI

struct DuoTheme {
    // Brand Colors
    static let duoGreen = Color(hex: "#58CC02")
    static let duoGreenDark = Color(hex: "#58A700")
    
    static let duoRed = Color(hex: "#FF4B4B")
    static let duoRedDark = Color(hex: "#EA2B2B")
    
    static let duoBlue = Color(hex: "#1CB0F6")
    static let duoBlueDark = Color(hex: "#1899D6")
    
    static let duoYellow = Color(hex: "#FFC800")
    static let duoYellowDark = Color(hex: "#DDAA00")
    
    static let duoPurple = Color(hex: "#CE82FF")
    
    // Backgrounds and neutrals
    static let bgDark = Color(hex: "#131F24")
    static let bgDarkSecondary = Color(hex: "#202F36")
    static let buttonBgDisabled = Color(hex: "#37464F")
    static let textDark = Color(hex: "#4B4B4B")
    static let textLight = Color.white
    static let textSecondary = Color(hex: "#AFBFC6")
    static let borderDark = Color(hex: "#37464F")
    
    // Gradients
    static let premiumGradient = LinearGradient(colors: [.purple, .blue], startPoint: .topLeading, endPoint: .bottomTrailing)
}

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (1, 1, 1, 0)
        }
        
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue:  Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}
