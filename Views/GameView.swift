//
//  GameView.swift
//  TriDot
//
//  Created by Rawan Algarny on 03/12/1447 AH.
//
//

import SwiftUI

/// Root screen.  Reads the ViewModel from the environment and lays out
/// the player cards, board, dice area, and status bar.
struct GameView: View {
    

    @EnvironmentObject private var vm: GameViewModel

    var body: some View {
        ZStack {
            Color.gameBG.ignoresSafeArea()

            VStack(spacing: 0) {

                // ── Player Cards ──────────────────────────────────────
                HStack(spacing: 12) {
                    PlayerCardView(
                        player:   1,
                        score:    vm.player1Score,
                        isActive: vm.currentPlayer == 1 && !vm.gameOver,
                        position: "Top"
                    )
                    PlayerCardView(
                        player:   2,
                        score:    vm.player2Score,
                        isActive: vm.currentPlayer == 2 && !vm.gameOver,
                        position: "Bottom"
                    )
                }
                .padding(.horizontal, 16)
                .padding(.top, 16)
                .padding(.bottom, 10)

                // ── Turn Label ────────────────────────────────────────
                Text(vm.gameOver ? "Game Over" : "Player \(vm.currentPlayer)'s Turn")
                    .font(.system(size: 13, weight: .medium))
                    .foregroundColor(
                        vm.currentPlayer == 1 ? Color.p1Color.opacity(0.9)
                                              : Color.p2Color.opacity(0.9)
                    )
                    .padding(.bottom, 6)

                // ── Board ─────────────────────────────────────────────
                BoardView()
                    .frame(maxWidth: .infinity)
                    .frame(height: 340)
                    .padding(.horizontal, 12)

                // ── Status ────────────────────────────────────────────
                StatusBarView()
                    .padding(.vertical, 6)

                // ── Dice + Roll Button ────────────────────────────────
                DiceAreaView()
                    .padding(.vertical, 8)

                // ── New Game ──────────────────────────────────────────
                Button("New Game") { vm.reset() }
                    .font(.system(size: 12))
                    .foregroundColor(.mutedText)
                    .padding(.bottom, 16)
            }
        }
    }
}

#Preview {
    GameView()
        .environmentObject(GameViewModel())
}
//
//
//  GameViewModel.swift
//  TriDot
//
//  Single source of truth for all game state.
//  Handles: home/game navigation, grid size, 1–3 players,
//           AI opponent, scoring (close = point), dice, turn management.
//
//
//  GameView.swift
//  TriDot
//
//  Contains both HomeView and the in-game layout.
//  No extra files needed.
//
//
//  GameView.swift
//  TriDot
//
//  Root navigator + HomeView + InGameView + WinnerPopup.
//  No extra files needed.
//
//
//import SwiftUI
//
//// MARK: - Root
//
//struct GameView: View {
//    @EnvironmentObject private var vm: GameViewModel
//
//    var body: some View {
//        ZStack {
//            if vm.gameStarted {
//                InGameView()
//                    .transition(.asymmetric(
//                        insertion: .move(edge: .trailing).combined(with: .opacity),
//                        removal:   .move(edge: .leading).combined(with: .opacity)
//                    ))
//            } else {
//                HomeView()
//                    .transition(.asymmetric(
//                        insertion: .move(edge: .leading).combined(with: .opacity),
//                        removal:   .move(edge: .trailing).combined(with: .opacity)
//                    ))
//            }
//        }
//        .animation(.spring(duration: 0.4), value: vm.gameStarted)
//        // ── Winner Popup ──────────────────────────────────────────────────
//        .overlay {
//            if vm.showWinnerPopup {
//                WinnerPopupView()
//                    .transition(.scale(scale: 0.7).combined(with: .opacity))
//            }
//        }
//        .animation(.spring(response: 0.4, dampingFraction: 0.7), value: vm.showWinnerPopup)
//    }
//}
//
//// MARK: - Winner Popup
//
//private struct WinnerPopupView: View {
//    @EnvironmentObject private var vm: GameViewModel
//
//    var body: some View {
//        ZStack {
//            // Dim backdrop
//            Color.black.opacity(0.6)
//                .ignoresSafeArea()
//                .onTapGesture { }   // swallow taps on backdrop
//
//            VStack(spacing: 0) {
//
//                // Trophy icon
//                Text("🏆")
//                    .font(.system(size: 64))
//                    .padding(.top, 32)
//                    .padding(.bottom, 8)
//
//                Text(vm.winnerLabel)
//                    .font(.system(size: 28, weight: .black, design: .rounded))
//                    .foregroundColor(.white)
//                    .multilineTextAlignment(.center)
//                    .padding(.horizontal, 24)
//                    .padding(.bottom, 6)
//
//                // Score summary
//                HStack(spacing: 24) {
//                    ForEach(1...max(vm.selectedPlayerCount, 2), id: \.self) { p in
//                        VStack(spacing: 2) {
//                            Text(playerName(p))
//                                .font(.system(size: 11, weight: .medium))
//                                .foregroundColor(.white.opacity(0.5))
//                            Text("\(vm.score(for: p))")
//                                .font(.system(size: 22, weight: .bold, design: .rounded))
//                                .foregroundColor(playerColor(p))
//                        }
//                    }
//                }
//                .padding(.vertical, 16)
//
//                Divider().background(Color.white.opacity(0.1))
//
//                // Buttons
//                HStack(spacing: 0) {
//                    Button(action: {
//                        withAnimation { vm.returnToHome() }
//                    }) {
//                        Text("Main Menu")
//                            .font(.system(size: 15, weight: .semibold))
//                            .foregroundColor(.white.opacity(0.7))
//                            .frame(maxWidth: .infinity)
//                            .padding(.vertical, 16)
//                    }
//
//                    Divider()
//                        .frame(height: 48)
//                        .background(Color.white.opacity(0.1))
//
//                    Button(action: {
//                        withAnimation { vm.reset() }
//                    }) {
//                        Text("Play Again")
//                            .font(.system(size: 15, weight: .bold))
//                            .foregroundColor(.accentPurple)
//                            .frame(maxWidth: .infinity)
//                            .padding(.vertical, 16)
//                    }
//                }
//            }
//            .background(
//                RoundedRectangle(cornerRadius: 24)
//                    .fill(Color(red: 0.13, green: 0.13, blue: 0.18))
//                    .overlay(
//                        RoundedRectangle(cornerRadius: 24)
//                            .stroke(Color.white.opacity(0.1), lineWidth: 1)
//                    )
//            )
//            .padding(.horizontal, 40)
//        }
//    }
//
//    private func playerName(_ p: Int) -> String {
//        if vm.selectedPlayerCount == 1 {
//            return p == 1 ? "You" : "AI"
//        }
//        return "Player \(p)"
//    }
//
//    private func playerColor(_ p: Int) -> Color {
//        switch p {
//        case 1:  return .p1Color
//        case 2:  return .p2Color
//        default: return .p3Color
//        }
//    }
//}
//
//// MARK: - Home Screen
//
//private struct HomeView: View {
//    @EnvironmentObject private var vm: GameViewModel
//
//    private let gridSizes    = [3, 4, 5, 6]
//    private let playerCounts = [1, 2, 3]
//
//    var body: some View {
//        ZStack {
//            Color.gameBG.ignoresSafeArea()
//
//            // Dot-grid texture
//            GeometryReader { geo in
//                Canvas { ctx, size in
//                    let sp: CGFloat = 28
//                    var col: CGFloat = sp
//                    while col < size.width {
//                        var row: CGFloat = sp
//                        while row < size.height {
//                            ctx.fill(Path(ellipseIn: CGRect(x: col-1.5, y: row-1.5, width: 3, height: 3)),
//                                     with: .color(.white.opacity(0.04)))
//                            row += sp
//                        }
//                        col += sp
//                    }
//                }
//            }
//            .ignoresSafeArea()
//
//            VStack(spacing: 0) {
//                Spacer()
//
//                // Title
//                VStack(spacing: 6) {
//                    Image(systemName: "triangle.fill")
//                        .font(.system(size: 36))
//                        .foregroundStyle(LinearGradient(
//                            colors: [.p1Color, .accentPurple],
//                            startPoint: .topLeading, endPoint: .bottomTrailing))
//                        .shadow(color: .accentPurple.opacity(0.6), radius: 12)
//
//                    Text("TriDot")
//                        .font(.system(size: 52, weight: .black, design: .rounded))
//                        .foregroundStyle(LinearGradient(
//                            colors: [.white, .white.opacity(0.75)],
//                            startPoint: .top, endPoint: .bottom))
//                        .shadow(color: .accentPurple.opacity(0.4), radius: 16)
//
//                    Text("Claim the triangles. Rule the grid.")
//                        .font(.system(size: 13, weight: .regular, design: .rounded))
//                        .foregroundColor(.mutedText)
//                }
//
//                Spacer().frame(height: 48)
//
//                // Settings
//                VStack(spacing: 16) {
//                    SettingCard(title: "Grid Size", iconName: "square.grid.3x3") {
//                        HStack(spacing: 8) {
//                            ForEach(gridSizes, id: \.self) { size in
//                                SegmentButton(label: "\(size)×\(size)",
//                                              isSelected: vm.selectedGridSize == size)
//                                { vm.selectedGridSize = size }
//                            }
//                        }
//                    }
//
//                    SettingCard(title: "Players", iconName: "person.2") {
//                        HStack(spacing: 8) {
//                            ForEach(playerCounts, id: \.self) { count in
//                                SegmentButton(label: count == 1 ? "vs AI" : "\(count)P",
//                                              isSelected: vm.selectedPlayerCount == count)
//                                { vm.selectedPlayerCount = count }
//                            }
//                        }
//                    }
//
//                    if vm.selectedPlayerCount == 1 {
//                        SettingCard(title: "AI Difficulty", iconName: "cpu") {
//                            HStack(spacing: 8) {
//                                ForEach(AIDifficulty.allCases, id: \.self) { diff in
//                                    SegmentButton(label: diff.label,
//                                                  isSelected: vm.aiDifficulty == diff)
//                                    { vm.aiDifficulty = diff }
//                                }
//                            }
//                        }
//                        .transition(.opacity.combined(with: .move(edge: .top)))
//                    }
//                }
//                .padding(.horizontal, 24)
//                .animation(.spring(duration: 0.35), value: vm.selectedPlayerCount)
//
//                Spacer().frame(height: 40)
//
//                // Start
//                Button(action: { withAnimation(.spring(duration: 0.4)) { vm.startGame() } }) {
//                    Text("Start Game")
//                        .font(.system(size: 17, weight: .bold, design: .rounded))
//                        .foregroundColor(.white)
//                        .frame(maxWidth: .infinity)
//                        .padding(.vertical, 16)
//                        .background(RoundedRectangle(cornerRadius: 16)
//                            .fill(LinearGradient(
//                                colors: [.accentPurple, .p1Color.opacity(0.8)],
//                                startPoint: .leading, endPoint: .trailing))
//                            .shadow(color: .accentPurple.opacity(0.5), radius: 14, y: 4))
//                }
//                .padding(.horizontal, 24)
//                .buttonStyle(ScaleButtonStyle())
//
//                Spacer()
//            }
//        }
//    }
//}
//
//// MARK: - In-Game Screen
//
//private struct InGameView: View {
//    @EnvironmentObject private var vm: GameViewModel
//
//    var body: some View {
//        ZStack {
//            Color.gameBG.ignoresSafeArea()
//
//            VStack(spacing: 0) {
//
//                // Player cards
//                HStack(spacing: 12) {
//                    ForEach(1...max(vm.selectedPlayerCount, 2), id: \.self) { p in
//                        PlayerCardView(
//                            player:   p,
//                            score:    vm.score(for: p),
//                            isActive: vm.currentPlayer == p && !vm.gameOver,
//                            position: positionLabel(for: p)
//                        )
//                    }
//                }
//                .padding(.horizontal, 16)
//                .padding(.top, 16)
//                .padding(.bottom, 10)
//
//                // Turn label
//                Text(turnLabel)
//                    .font(.system(size: 13, weight: .medium))
//                    .foregroundColor(playerColor(vm.currentPlayer).opacity(0.9))
//                    .padding(.bottom, 6)
//                    .animation(.easeInOut, value: vm.currentPlayer)
//
//                // Board
//                BoardView()
//                    .frame(maxWidth: .infinity)
//                    .frame(height: 340)
//                    .padding(.horizontal, 12)
//
//                // Status
//                StatusBarView()
//                    .padding(.vertical, 6)
//
//                // Dice (hidden during AI turn)
//                if !vm.isAITurn && !vm.gameOver {
//                    DiceAreaView()
//                        .padding(.vertical, 8)
//                        .transition(.opacity)
//                }
//
//                // Buttons
//                HStack(spacing: 20) {
//                    Button("New Game") { withAnimation { vm.reset() } }
//                        .font(.system(size: 12)).foregroundColor(.mutedText)
//                    Text("·").foregroundColor(.mutedText.opacity(0.4))
//                    Button("Main Menu") { withAnimation { vm.returnToHome() } }
//                        .font(.system(size: 12)).foregroundColor(.mutedText)
//                }
//                .padding(.bottom, 16)
//            }
//        }
//        .animation(.easeInOut(duration: 0.2), value: vm.isAITurn)
//    }
//
//    private var turnLabel: String {
//        if vm.gameOver { return "Game Over" }
//        if vm.isAITurn { return "AI's Turn" }
//        if vm.selectedPlayerCount == 1 { return "Your Turn" }
//        return "Player \(vm.currentPlayer)'s Turn"
//    }
//
//    private func positionLabel(for p: Int) -> String {
//        switch p {
//        case 1: return vm.selectedPlayerCount == 1 ? "You"    : "Top"
//        case 2: return vm.selectedPlayerCount == 1 ? "AI"     : "Bottom"
//        default: return "Right"
//        }
//    }
//
//    private func playerColor(_ p: Int) -> Color {
//        switch p {
//        case 1:  return .p1Color
//        case 2:  return .p2Color
//        default: return .p3Color
//        }
//    }
//}
//
//// MARK: - Shared sub-views
//
//private struct SettingCard<Content: View>: View {
//    let title: String; let iconName: String
//    @ViewBuilder let content: Content
//    var body: some View {
//        VStack(alignment: .leading, spacing: 12) {
//            Label(title, systemImage: iconName)
//                .font(.system(size: 12, weight: .semibold))
//                .foregroundColor(.white.opacity(0.50))
//                .textCase(.uppercase).tracking(1)
//            content
//        }
//        .padding(16).frame(maxWidth: .infinity, alignment: .leading)
//        .background(RoundedRectangle(cornerRadius: 14)
//            .fill(Color.white.opacity(0.05))
//            .overlay(RoundedRectangle(cornerRadius: 14)
//                .stroke(Color.white.opacity(0.08), lineWidth: 1)))
//    }
//}
//
//private struct SegmentButton: View {
//    let label: String; let isSelected: Bool; let action: () -> Void
//    var body: some View {
//        Button(action: action) {
//            Text(label)
//                .font(.system(size: 13, weight: .semibold, design: .rounded))
//                .foregroundColor(isSelected ? .white : .white.opacity(0.45))
//                .padding(.horizontal, 14).padding(.vertical, 8)
//                .background(RoundedRectangle(cornerRadius: 9)
//                    .fill(isSelected ? Color.accentPurple : Color.white.opacity(0.07)))
//        }
//        .buttonStyle(ScaleButtonStyle())
//        .animation(.spring(duration: 0.2), value: isSelected)
//    }
//}
//
//struct ScaleButtonStyle: ButtonStyle {
//    func makeBody(configuration: Configuration) -> some View {
//        configuration.label
//            .scaleEffect(configuration.isPressed ? 0.95 : 1.0)
//            .animation(.easeOut(duration: 0.1), value: configuration.isPressed)
//    }
//}
//
//#Preview {
//    GameView().environmentObject(GameViewModel())
//}
