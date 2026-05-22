//
//  StatusBarView.swift
//  TriDot
//
//  Created by Rawan Algarny on 03/12/1447 AH.
//


import SwiftUI

/// Displays a contextual one-liner below the board:
/// instruction during play, winner announcement at game-over.
struct StatusBarView: View {

    @EnvironmentObject private var vm: GameViewModel

    var body: some View {
        Text(vm.statusMessage)
            .font(.system(size: 12))
            .multilineTextAlignment(.center)
            .foregroundColor(vm.gameOver ? .winGold : .mutedText)
            .padding(.horizontal, 16)
            .animation(.easeInOut(duration: 0.3), value: vm.gameOver)
    }
}

#Preview {
    StatusBarView()
        .environmentObject(GameViewModel())
        .background(Color.gameBG)
}
