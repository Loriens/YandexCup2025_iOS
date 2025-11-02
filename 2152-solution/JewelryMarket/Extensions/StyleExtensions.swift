//
//  ColorExtensions.swift
//  JewelryMarket
//
//  SwiftUI style extensions for hex color support
//

import SwiftUI

extension Color {
    init?(hex: String) {
        let r, g, b: Double
        
        if hex.lowercased().hasPrefix("#") {
            let start = hex.index(hex.startIndex, offsetBy: 1)
            let hexColor = String(hex[start...])
            
            if hexColor.count == 6 {
                let scanner = Scanner(string: hexColor)
                var hexNumber: UInt64 = 0
                
                if scanner.scanHexInt64(&hexNumber) {
                    r = Double((hexNumber & 0x00ff0000) >> 16) / 255
                    g = Double((hexNumber & 0x0000ff00) >> 8) / 255
                    b = Double(hexNumber & 0x000000ff) / 255
                    
                    self.init(red: r, green: g, blue: b)
                    return
                }
            }
        }
        
        return nil
    }
}

extension Font {
    /// Converts a string representation of font weight to SwiftUI Font.Weight
    ///
    /// This method allows you to specify font weights using string values from JSON or configuration files,
    /// and converts them to the appropriate `Font.Weight` enum values.
    ///
    /// - Parameter string: A string representing the font weight (case-insensitive)
    ///
    /// - Returns: The corresponding `Font.Weight` value. Returns `.regular` for unrecognized values.
    ///
    /// - Note: The conversion is case-insensitive, so "Bold", "BOLD", and "bold" all return `.bold`
    ///
    /// **Supported weight values:**
    /// - `"bold"` → `.bold`
    /// - `"semibold"` → `.semibold`
    /// - `"medium"` → `.medium`
    /// - `"regular"` or `"normal"` → `.regular`
    /// - `"light"` → `.light`
    /// - `"thin"` → `.thin`
    /// - `"heavy"` → `.heavy`
    /// - `"black"` → `.black`
    /// - Any other value → `.regular` (default)
    ///
    /// # Example
    /// ```swift
    /// let weight = Font.fontWeight(from: "semibold")
    /// Text("Hello, World!")
    ///     .font(.system(size: 16, weight: weight))
    ///
    /// // From JSON
    /// let fontWeightString = specification.styles.title.firstLineFontWeight // "heavy"
    /// let fontWeight = Font.fontWeight(from: fontWeightString)
    /// ```
    static func fontWeight(from string: String) -> Font.Weight {
        switch string.lowercased() {
        case "bold":
            return .bold
        case "semibold":
            return .semibold
        case "medium":
            return .medium
        case "regular", "normal":
            return .regular
        case "light":
            return .light
        case "thin":
            return .thin
        case "heavy":
            return .heavy
        case "black":
            return .black
        default:
            return .regular
        }
    }
}

extension Image {
    /// Creates a system image from a custom icon name, mapping to SF Symbols
    /// - Parameter iconName: Custom icon name from JSON (e.g., "close", "share")
    /// - Returns: Image with the corresponding system icon
    static func fromIconName(_ iconName: String) -> Image {
        let systemName = iconName.toSystemIconName()
        return Image(systemName: systemName)
    }
}

private extension String {
    /// Converts a custom icon name to SF Symbols system name
    /// - Returns: The corresponding SF Symbols system name
    func toSystemIconName() -> String {
        switch self.lowercased() {
        // Close/Dismiss icons
        case "close", "dismiss", "cancel":
            return "xmark"
            
        // Share icons
        case "share":
            return "square.and.arrow.up"
            
        // Heart/Favorite icons
        case "favorite", "like":
            return "heart"
            
        // Star icons
        case "star":
            return "star.fill"
            
        // Common actions
        case "add", "plus":
            return "plus"
        case "remove", "minus":
            return "minus"
        case "delete", "trash":
            return "trash"
        case "edit", "pencil":
            return "pencil"
        case "search":
            return "magnifyingglass"
        case "settings", "gear":
            return "gear"
        case "info":
            return "info.circle.fill"
        case "checkmark", "check":
            return "checkmark"
            
        // If no mapping found, return the original string
        // (assuming it's already a valid SF Symbol name)
        default:
            return self
        }
    }
    
    /// Converts a string to a system Image using custom icon name mapping
    func toSystemImage() -> Image {
        return Image.fromIconName(self)
    }
}
