
//
//  Color+Extension.swift
//  Cofit
//
//  Created by Muhammad Muttakin on 16/04/26.
//

import SwiftUI

extension Color {
    static func dynamic(light: UIColor, dark: UIColor) -> Color {
        return Color(UIColor { trait in
            trait.userInterfaceStyle == .dark ? dark : light
        })
    }
    
    static let bgPrimary = dynamic(
        light: UIColor(red: 198/255, green: 82/255, blue: 60/255, alpha: 1),
        dark: UIColor(red: 242/255, green: 242/255, blue: 247/255, alpha: 1)
    )
    
    static let bgSecondary = dynamic(
        light: UIColor(red: 255/255, green: 198/255, blue: 190/255, alpha: 1),
        dark: UIColor(red: 242/255, green: 242/255, blue: 247/255, alpha: 1)
    )
    
    static let bgScreen = dynamic(
        light: UIColor(red: 255/255, green: 248/255, blue: 248/255, alpha: 1),
        dark: UIColor(red: 242/255, green: 242/255, blue: 247/255, alpha: 1)
    )
    
    static let textPrimary = dynamic(
        light: UIColor(red: 83/255, green: 44/255, blue: 40/255, alpha: 1),
        dark: UIColor(red: 242/255, green: 242/255, blue: 247/255, alpha: 1)
    )
    
    static let textSecondary = dynamic(
        light: UIColor(red: 136/255, green: 117/255, blue: 115/255, alpha: 1),
        dark: UIColor(red: 89/255, green: 74/255, blue: 73/255, alpha: 1)
    )
    
    static let textButton = dynamic(
        light: UIColor(red: 249/255, green: 219/255, blue: 216/255, alpha: 1),
        dark: UIColor(red: 83/255, green: 44/255, blue: 40/255, alpha: 1)
    )
}
