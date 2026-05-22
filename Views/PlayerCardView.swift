//
//  PlayerCardView.swift
//  TriDot
//
//  Created by Rawan Algarny on 03/12/1447 AH.
//


import SwiftUI

/// Displays a single player's name, score, and board position.
/// Highlights with a coloured border and glow when it is that player's turn.
struct PlayerCardView: View {

    let player:   Int
    let score:    Int
    let isActive: Bool
    let position: String   // "Top" or "Bottom"

    private var accent: Color { player == 1 ? .p1Color : .p2Color }
    private var cardBG: Color { player == 1 ? .cardBG1  : .cardBG2  }
    private var glowC:  Color { player == 1 ? .p1Glow   : .p2Glow   }

    var body: some View {
        VStack(spacing: 4) {
            Text("Player \(player)")
                .font(.system(size: 12, weight: .medium))
                .foregroundColor(.white.opacity(0.55))

            Text("\(score)")
                .font(.system(size: 32, weight: .medium, design: .rounded))
                .foregroundColor(accent)
                .contentTransition(.numericText())
                .animation(.spring(duration: 0.3), value: score)

            Text(position)
                .font(.system(size: 10))
                .foregroundColor(.white.opacity(0.30))
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 12)
        .background(RoundedRectangle(cornerRadius: 12).fill(cardBG))
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(
                    isActive ? accent : Color.white.opacity(0.06),
                    lineWidth: isActive ? 2 : 0.5
                )
        )
        .shadow(color: isActive ? glowC : .clear, radius: 10)
        .animation(.easeInOut(duration: 0.25), value: isActive)
    }
}

#Preview {
    HStack(spacing: 12) {
        PlayerCardView(player: 1, score: 4, isActive: true,  position: "Top")
        PlayerCardView(player: 2, score: 2, isActive: false, position: "Bottom")
    }
    .padding()
    .background(Color.gameBG)
}
//
//  PlayerCardView.swift
//  TriDot
//
//
//import SwiftUI
//
///// Displays a single player's name, score, and position.
///// Supports players 1, 2, and 3.
//struct PlayerCardView: View {
//
//    let player:   Int
//    let score:    Int
//    let isActive: Bool
//    let position: String   // "Top", "Bottom", "Right", "You", "AI", etc.
//
//    private var accent: Color {
//        switch player {
//        case 1:  return .p1Color
//        case 2:  return .p2Color
//        default: return .p3Color
//        }
//    }
//
//    private var cardBG: Color {
//        switch player {
//        case 1:  return .cardBG1
//        case 2:  return .cardBG2
//        default: return .cardBG3
//        }
//    }
//
//    private var glowC: Color {
//        switch player {
//        case 1:  return .p1Glow
//        case 2:  return .p2Glow
//        default: return .p3Glow
//        }
//    }
//
//    var body: some View {
//        VStack(spacing: 4) {
//            Text(position == "You" || position == "AI" ? position : "Player \(player)")
//                .font(.system(size: 12, weight: .medium))
//                .foregroundColor(.white.opacity(0.55))
//
//            Text("\(score)")
//                .font(.system(size: 32, weight: .medium, design: .rounded))
//                .foregroundColor(accent)
//                .contentTransition(.numericText())
//                .animation(.spring(duration: 0.3), value: score)
//
//            Text(position)
//                .font(.system(size: 10))
//                .foregroundColor(.white.opacity(0.30))
//        }
//        .frame(maxWidth: .infinity)
//        .padding(.vertical, 12)
//        .background(RoundedRectangle(cornerRadius: 12).fill(cardBG))
//        .overlay(
//            RoundedRectangle(cornerRadius: 12)
//                .stroke(
//                    isActive ? accent : Color.white.opacity(0.06),
//                    lineWidth: isActive ? 2 : 0.5
//                )
//        )
//        .shadow(color: isActive ? glowC : .clear, radius: 10)
//        .animation(.easeInOut(duration: 0.25), value: isActive)
//    }
//}
//
//#Preview {
//    HStack(spacing: 12) {
//        PlayerCardView(player: 1, score: 4, isActive: true,  position: "Top")
//        PlayerCardView(player: 2, score: 2, isActive: false, position: "Bottom")
//        PlayerCardView(player: 3, score: 1, isActive: false, position: "Right")
//    }
//    .padding()
//    .background(Color.gameBG)
//}
