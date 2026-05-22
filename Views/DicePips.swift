//
//  DicePipe.swift
//  TriDot
//
//  Created by Rawan Algarny on 04/12/1447 AH.
//
//
//import SwiftUI
//
//struct DicePips: View {
//    let value: Int
//
//    var body: some View {
//        GeometryReader { geo in
//            let size = geo.size.width
//
//            ZStack {
//
//                // helper positions
//                func dot(_ x: CGFloat, _ y: CGFloat) -> some View {
//                    Circle()
//                        .fill(Color.black)
//                        .frame(width: size * 0.12, height: size * 0.12)
//                        .position(x: x * size, y: y * size)
//                }
//
//                switch value {
//
//                case 1:
//                    dot(0.5, 0.5)
//
//                case 2:
//                    dot(0.2, 0.2)
//                    dot(0.8, 0.8)
//
//                case 3:
//                    dot(0.2, 0.2)
//                    dot(0.5, 0.5)
//                    dot(0.8, 0.8)
//
//                case 4:
//                    dot(0.2, 0.2)
//                    dot(0.8, 0.2)
//                    dot(0.2, 0.8)
//                    dot(0.8, 0.8)
//
//                case 5:
//                    dot(0.2, 0.2)
//                    dot(0.8, 0.2)
//                    dot(0.5, 0.5)
//                    dot(0.2, 0.8)
//                    dot(0.8, 0.8)
//
//                case 6:
//                    dot(0.2, 0.2)
//                    dot(0.8, 0.2)
//                    dot(0.2, 0.5)
//                    dot(0.8, 0.5)
//                    dot(0.2, 0.8)
//                    dot(0.8, 0.8)
//
//                default:
//                    EmptyView()
//                }
//            }
//        }
//    }
//}
