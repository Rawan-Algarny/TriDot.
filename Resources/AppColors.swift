//
//  AppColors.swift
//  TriDot
//
//  Created by Rawan Algarny on 03/12/1447 AH.
//

import SwiftUI

extension Color {

    // MARK: - Backgrounds
    static let gameBG       = Color(red: 0.05, green: 0.04, blue: 0.10)
    static let cardBG1      = Color(red: 0.10, green: 0.04, blue: 0.18)
    static let cardBG2      = Color(red: 0.04, green: 0.10, blue: 0.18)

    // MARK: - Player Colors
    static let p1Color      = Color(red: 0.66, green: 0.33, blue: 0.97)   // purple
    static let p2Color      = Color(red: 0.24, green: 0.51, blue: 0.96)   // blue
    static let p1Fill       = Color(red: 0.66, green: 0.33, blue: 0.97).opacity(0.18)
    static let p2Fill       = Color(red: 0.24, green: 0.51, blue: 0.96).opacity(0.18)
    static let p1Glow       = Color(red: 0.66, green: 0.33, blue: 0.97).opacity(0.30)
    static let p2Glow       = Color(red: 0.24, green: 0.51, blue: 0.96).opacity(0.30)

    // MARK: - Board
    static let gridDash     = Color(white: 0.28)
    static let dotColor     = Color(red: 0.35, green: 0.24, blue: 0.62)

    // MARK: - UI Accents
    static let accentPurple = Color(red: 0.36, green: 0.13, blue: 0.72)
    static let winGold      = Color(red: 0.94, green: 0.75, blue: 0.25)
    static let mutedText    = Color.white.opacity(0.45)
}

//import SwiftUI
//
//extension Color {
//    static let p3Color = Color("p3Color")
//    static let p3Glow = Color("p3Glow")
//    static let cardBG3 = Color("cardBG3")
//}
