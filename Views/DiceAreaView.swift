//
//  DiceAreaView.swift
//  TriDot
//
//  Created by Rawan Algarny on 03/12/1447 AH.
//
//
//
//import SwiftUI
//
///// Shows the current dice face and the Roll Dice button.
///// The dice animates on roll; the button disables when moves remain.
//struct DiceAreaView: View {
//
//    @EnvironmentObject private var vm: GameViewModel
//
//    var body: some View {
//        HStack(spacing: 20) {
//            DiceFaceView(value: vm.diceValue, isRolling: vm.isRolling)
//
//            Button(action: vm.rollDice) {
//                Text("Roll Dice")
//                    .font(.system(size: 14, weight: .semibold))
//                    .foregroundColor(.white)
//                    .padding(.horizontal, 28)
//                    .padding(.vertical, 12)
//                    .background(
//                        RoundedRectangle(cornerRadius: 10)
//                            .fill(vm.canRoll ? Color.accentPurple
//                                             : Color.accentPurple.opacity(0.30))
//                    )
//            }
//            .disabled(!vm.canRoll)
//            .animation(.easeInOut(duration: 0.2), value: vm.canRoll)
//        }
//    }
//}
//
//// MARK: - Dice Face
//
///// Renders a Unicode dice face and spins when the dice is rolling.
//private struct DiceFaceView: View {
//
//    let value:     Int?
//    let isRolling: Bool
//
//    @State private var rotation: Double = 0
//
//    private var face: String {
//        switch value {
//        case 1: return "⚀"
//        case 2: return "⚁"
//        case 3: return "⚂"
//        case 4: return "⚃"
//        case 5: return "⚄"
//        case 6: return "⚅"
//        default: return "🎲"
//        }
//    }
//
//    var body: some View {
//        Text(face)
//            .font(.system(size: 52))
//            .rotationEffect(.degrees(rotation))
//            .onChange(of: isRolling) { _, rolling in
//                if rolling {
//                    withAnimation(.easeOut(duration: 0.5)) { rotation += 360 }
//                }
//            }
//    }
//}
//
//#Preview {
//    DiceAreaView()
//        .environmentObject(GameViewModel())
//        .padding()
//        .background(Color.gameBG)
//}
////22222
//import SwiftUI
//
///// Shows the current dice face and the Roll Dice button.
///// The dice animates on roll; the button disables when moves remain.
//struct DiceAreaView: View {
//
//    @EnvironmentObject private var vm: GameViewModel
//
//    var body: some View {
//        HStack(spacing: 20) {
//            DiceFaceView(value: vm.diceValue, isRolling: vm.isRolling)
//
//            Button(action: vm.rollDice) {
//                Text("Roll Dice")
//                    .font(.system(size: 14, weight: .semibold))
//                    .foregroundColor(.white)
//                    .padding(.horizontal, 28)
//                    .padding(.vertical, 12)
//                    .background(
//                        RoundedRectangle(cornerRadius: 10)
//                            .fill(vm.canRoll ? Color.accentPurple
//                                             : Color.accentPurple.opacity(0.30))
//                    )
//            }
//            .disabled(!vm.canRoll)
//            .animation(.easeInOut(duration: 0.2), value: vm.canRoll)
//        }
//    }
//}
//
//// MARK: - Dice Face
//
///// Renders a Unicode dice face and spins when the dice is rolling.
//private struct DiceFaceView: View {
//
//    let value:     Int?
//    let isRolling: Bool
//
//    @State private var rotation: Double = 0
//
//    private var face: String {
//        switch value {
//        case 1: return "⚀"
//        case 2: return "⚁"
//        case 3: return "⚂"
//        case 4: return "⚃"
//        case 5: return "⚄"
//        case 6: return "⚅"
//        default: return "🎲"
//        }
//    }
//
//    var body: some View {
//        Text(face)
//            .font(.system(size: 52))
//            .rotationEffect(.degrees(rotation))
//            .onChange(of: isRolling) { _, rolling in
//                if rolling {
//                    withAnimation(.easeOut(duration: 0.5)) { rotation += 360 }
//                }
//            }
//    }
//}
//22 works
//
//#Preview {
//    DiceAreaView()
//        .environmentObject(GameViewModel())
//        .padding()
//        .background(Color.gameBG)
//}
////3
////
////  DiceAreaView.swift
////  TriDot
////
//import SwiftUI
//
//private struct DiceFaceView: View {
//
//    let isRolling: Bool
//    let value: Int?
//
//    @State private var scale: CGFloat = 1
//
//    var body: some View {
//
//        Text("🎲")
//            .font(.system(size: 40))
//            .frame(width: 64, height: 64)
//            .background(
//                RoundedRectangle(cornerRadius: 16)
//                    .fill(
//                        LinearGradient(
//                            colors: [.white, .gray.opacity(0.2)],
//                            startPoint: .topLeading,
//                            endPoint: .bottomTrailing
//                        )
//                    )
//            )
//            .overlay(
//                RoundedRectangle(cornerRadius: 16)
//                    .stroke(Color.black.opacity(0.1), lineWidth: 1)
//            )
//            .shadow(color: .black.opacity(0.2), radius: 6, x: 0, y: 3)
//            .scaleEffect(scale)
//            .onChange(of: isRolling) { _, rolling in
//                if rolling {
//                    withAnimation(.easeInOut(duration: 0.25)) {
//                        scale = 1.2
//                    }
//                    withAnimation(.easeInOut(duration: 0.25).delay(0.25)) {
//                        scale = 1
//                    }
//                }
//            }
//    }
//}

///3 works !
/////
//import SwiftUI
//
//// MARK: - Dice Area (MAIN VIEW)
//
//struct DiceAreaView: View {
//
//    @EnvironmentObject private var vm: GameViewModel
//
//    var body: some View {
//
//        HStack(spacing: 16) {
//
//            DiceFaceView(
//                isRolling: vm.isRolling,
//                value: vm.diceValue
//            )
//
//            Button(action: vm.rollDice) {
//
//                Text("Roll Dice")
//                    .font(.system(size: 14, weight: .semibold))
//                    .foregroundColor(.white)
//                    .padding(.horizontal, 24)
//                    .padding(.vertical, 10)
//                    .background(
//                        RoundedRectangle(cornerRadius: 10)
//                            .fill(vm.canRoll ? Color.accentPurple : Color.gray.opacity(0.3))
//                    )
//            }
//            .disabled(!vm.canRoll)
//        }
//        .padding()
//    }
//}
//
//// MARK: - Dice Face (SUB VIEW)
//
//private struct DiceFaceView: View {
//
//    let isRolling: Bool
//    let value: Int?
//
//    @State private var scale: CGFloat = 1
//
//    var body: some View {
//
//        Text("🎲")
//            .font(.system(size: 40))
//            .frame(width: 64, height: 64)
//            .background(
//                RoundedRectangle(cornerRadius: 16)
//                    .fill(
//                        LinearGradient(
//                            colors: [.white, .gray.opacity(0.2)],
//                            startPoint: .topLeading,
//                            endPoint: .bottomTrailing
//                        )
//                    )
//            )
//            .shadow(color: .black.opacity(0.2), radius: 6, x: 0, y: 3)
//            .scaleEffect(scale)
//            .onChange(of: isRolling) { _, rolling in
//                if rolling {
//                    withAnimation(.easeInOut(duration: 0.25)) {
//                        scale = 1.2
//                    }
//                    withAnimation(.easeInOut(duration: 0.25).delay(0.25)) {
//                        scale = 1
//                    }
//                }
//            }
//    }
//}
////
//import SwiftUI
//
//// MARK: - Dice Area (MAIN VIEW)
//
//struct DiceAreaView: View {
//
//    @EnvironmentObject private var vm: GameViewModel
//
//    var body: some View {
//
//        HStack(spacing: 20) {
//
//            DiceFaceView(
//                isRolling: vm.isRolling,
//                value: vm.diceValue
//            )
//
//            Button(action: vm.rollDice) {
//
//                Text("Roll Dice")
//                    .font(.system(size: 15, weight: .semibold))
//                    .foregroundColor(.white)
//                    .padding(.horizontal, 26)
//                    .padding(.vertical, 12)
//                    .background(
//                        RoundedRectangle(cornerRadius: 12, style: .continuous)
//                            .fill(vm.canRoll ? Color.accentColor : Color.gray.opacity(0.3))
//                    )
//                    .scaleEffect(vm.canRoll ? 1.0 : 0.98)
//                    .animation(.easeInOut(duration: 0.15), value: vm.canRoll)
//            }
//            .disabled(!vm.canRoll)
//        }
//        .frame(maxWidth: .infinity, alignment: .center)
//        .padding()
//    }
//}
//
//// MARK: - Dice Face (SUB VIEW)
//
//private struct DiceFaceView: View {
//
//    let isRolling: Bool
//    let value: Int?
//
//    @State private var scale: CGFloat = 1
//
//    var body: some View {
//
//        ZStack {
//
//            RoundedRectangle(cornerRadius: 18, style: .continuous)
//                .fill(
//                    LinearGradient(
//                        colors: [
//                            Color.white,
//                            Color.gray.opacity(0.12)
//                        ],
//                        startPoint: .topLeading,
//                        endPoint: .bottomTrailing
//                    )
//                )
//
//            Group {
//                if let value = value, (1...6).contains(value) {
//                    Text(diceFace(value))
//                        .font(.system(size: 38, weight: .semibold))
//                } else {
//                    Text("🎲")
//                        .font(.system(size: 38))
//                        .opacity(0.6)
//                }
//            }
//            .frame(maxWidth: .infinity, maxHeight: .infinity)
//        }
//        .frame(width: 80, height: 80)
//        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
//        .shadow(color: .black.opacity(0.18), radius: 8, x: 0, y: 4)
//        .scaleEffect(scale)
//        .animation(.spring(response: 0.35, dampingFraction: 0.65), value: scale)
//        .onChange(of: isRolling) { _, rolling in
//            guard rolling else { return }
//
//            scale = 1.2
//
//            DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) {
//                scale = 1
//            }
//        }
//    }
//
//    private func diceFace(_ value: Int) -> String {
//        ["⚀","⚁","⚂","⚃","⚄","⚅"][value - 1]
//    }
//}
//
//// MARK: - Preview
//
//#Preview {
//    DiceAreaView()
//        .environmentObject(GameViewModel())
//        .padding()
////}
//import SwiftUI
//
//// MARK: - Dice Area (MAIN VIEW)
//
//struct DiceAreaView: View {
//
//    @EnvironmentObject private var vm: GameViewModel
//
//    var body: some View {
//
//        HStack(spacing: 20) {
//
//            DiceFaceView(
//                isRolling: vm.isRolling,
//                value: vm.diceValue
//            )
//
//            Button(action: vm.rollDice) {
//
//                Text("Roll Dice")
//                    .font(.system(size: 15, weight: .semibold))
//                    .foregroundColor(.white)
//                    .padding(.horizontal, 26)
//                    .padding(.vertical, 12)
//                    .background(
//                        RoundedRectangle(cornerRadius: 12, style: .continuous)
//                            .fill(vm.canRoll ? Color.accentColor : Color.gray.opacity(0.3))
//                    )
//                    .scaleEffect(vm.canRoll ? 1.0 : 0.98)
//                    .animation(.easeInOut(duration: 0.15), value: vm.canRoll)
//            }
//            .disabled(!vm.canRoll)
//        }
//        .frame(maxWidth: .infinity, alignment: .center)
//        .padding()
//    }
//}
//
//// MARK: - Dice Face (SUB VIEW)
//
//private struct DiceFaceView: View {
//
//    let isRolling: Bool
//    let value: Int?
//
//    @State private var scale: CGFloat = 1
//
//    var body: some View {
//
//        ZStack {
//
//            RoundedRectangle(cornerRadius: 18, style: .continuous)
//                .fill(
//                    LinearGradient(
//                        colors: [
//                            Color.white,
//                            Color.gray.opacity(0.12)
//                        ],
//                        startPoint: .topLeading,
//                        endPoint: .bottomTrailing
//                    )
//                )
//
//            Group {
//                if let value = value, (1...6).contains(value) {
//                    Text(diceFace(value))
//                        .font(.system(size: 38, weight: .semibold))
//                } else {
//                    Text("⚀")
//                        .font(.system(size: 38))
//                        .opacity(0.6)
//                }
//            }
//            .frame(maxWidth: .infinity, maxHeight: .infinity)
//        }
//        .frame(width: 80, height: 80)
//        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
//        .shadow(color: .black.opacity(0.18), radius: 8, x: 0, y: 4)
//        .scaleEffect(scale)
//        .animation(.spring(response: 0.35, dampingFraction: 0.65), value: scale)
//        .onChange(of: isRolling) { _, rolling in
//            guard rolling else { return }
//
//            scale = 1.2
//
//            DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) {
//                scale = 1
//            }
//        }
//    }
//
//    private func diceFace(_ value: Int) -> String {
//        ["⚀","⚁","⚂","⚃","⚄","⚅"][value - 1]
//    }
//}
//
//// MARK: - Preview
//
//#Preview {
//    DiceAreaView()
//        .environmentObject(GameViewModel())
//        .padding()
//}
import SwiftUI

// MARK: - Dice Area (MAIN VIEW)

struct DiceAreaView: View {

    @EnvironmentObject private var vm: GameViewModel

    var body: some View {

        HStack(spacing: 20) {

            DiceFaceView(
                isRolling: vm.isRolling,
                value: vm.diceValue
            )

            Button(action: vm.rollDice) {

                Text("Roll Dice")
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundColor(.white)
                    .padding(.horizontal, 26)
                    .padding(.vertical, 12)
                    .background(
                        RoundedRectangle(cornerRadius: 12, style: .continuous)
                            .fill(vm.canRoll ? Color.accentColor : Color.gray.opacity(0.3))
                    )
                    .scaleEffect(vm.canRoll ? 1.0 : 0.98)
                    .animation(.easeInOut(duration: 0.15), value: vm.canRoll)
            }
            .disabled(!vm.canRoll)
        }
        .frame(maxWidth: .infinity, alignment: .center)
        .padding()
    }
}

// MARK: - Dice Face (SUB VIEW)

private struct DiceFaceView: View {

    let isRolling: Bool
    let value: Int?

    @State private var scale: CGFloat = 1

    var body: some View {

        Group {
            if let value = value, (1...6).contains(value) {
                Text(diceFace(value))
                    .font(.system(size: 52))
                    .foregroundColor(.white)
            } else {
                Text("⚀")
                    .font(.system(size: 52))
                    .foregroundColor(.white.opacity(0.5))
            }
        }
        .scaleEffect(scale)
        .animation(.spring(response: 0.35, dampingFraction: 0.65), value: scale)
        .onChange(of: isRolling) { _, rolling in
            guard rolling else { return }

            scale = 1.3

            DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) {
                scale = 1
            }
        }
    }

    private func diceFace(_ value: Int) -> String {
        ["⚀","⚁","⚂","⚃","⚄","⚅"][value - 1]
    }
}

// MARK: - Preview

#Preview {
    DiceAreaView()
        .environmentObject(GameViewModel())
        .padding()
}
