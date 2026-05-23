//
//  Theme.swift
//  syclops
//
//  Created by Gemini CLI on 23/05/2026.
//

import SwiftUI

enum Theme {
    static let primary = Color(hex: "00685f")
    static let secondary = Color(hex: "006b5e")
    static let tertiary = Color(hex: "525e5c")
    static let background = Color(hex: "faf8ff")
    static let surface = Color(hex: "faf8ff")
    static let onSurface = Color(hex: "131b2e")
    static let error = Color(hex: "ba1a1a")
    
    enum Spacing {
        static let unit: CGFloat = 8
        static let small: CGFloat = 8
        static let medium: CGFloat = 16
        static let large: CGFloat = 24
        static let xLarge: CGFloat = 32
        static let xxLarge: CGFloat = 48
    }
    
    enum Radius {
        static let small: CGFloat = 4
        static let `default`: CGFloat = 8
        static let medium: CGFloat = 12
        static let large: CGFloat = 16
        static let xLarge: CGFloat = 24
        static let full: CGFloat = 999
    }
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
