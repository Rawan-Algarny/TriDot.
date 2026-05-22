//
//  BoardView.swift
//  TriDot
//
//  Created by Rawan Algarny on 03/12/1447 AH.
//

import SwiftUI

/// Draws the full triangular grid: filled triangles, edge lines, dots, and labels.
/// All user interaction (tap to draw an edge) is handled here.
struct BoardView: View {

    @EnvironmentObject private var vm: GameViewModel

    /// Maximum tap distance to the nearest edge centre-line (points).
    private let hitRadius: CGFloat =  200
    //28
    //16

    var body: some View {
        GeometryReader { geo in
            let layout = BoardLayout(size: geo.size, rows: vm.totalRows)

            ZStack {
                // 1 — Filled triangles (claimed cells)
                ForEach(vm.triangles) { tri in
                    if let owner = vm.ownerOf(tri) {
                        TriangleFillShape(tri: tri, layout: layout)
                            .fill(owner == 1 ? Color.p1Fill : Color.p2Fill)
                    }
                }

                // 2 — All edges
                ForEach(vm.allUniqueEdges()) { edge in
                    let owner = vm.edgeOwner[edge.id] ?? 0
                    EdgeLineShape(edge: edge, layout: layout)
                        .stroke(
                            edgeColor(owner: owner),
                            style: StrokeStyle(
                                lineWidth:  owner > 0 ? 3.5 : 1.2,
                                lineCap:    .round,
                                dash:       owner > 0 ? [] : [5, 4]
                            )
                        )
                }

                // 3 — Grid dots
                ForEach(0...vm.totalRows, id: \.self) { r in
                    ForEach(0...r, id: \.self) { c in
                        Circle()
                            .fill(Color.dotColor)
                            .frame(width: 8, height: 8)
                            .position(layout.point(GridPoint(row: r, col: c)))
                    }
                }

                // 4 — Triangle labels / checkmarks
                ForEach(vm.triangles) { tri in
                    triLabel(tri: tri, layout: layout)
                }
            }
            // Single gesture layer — find nearest undrawn edge on tap
//            .gesture(
//                DragGesture(minimumDistance: 0)
//                    .onEnded { value in
//                        if let edge = nearestEdge(to: value.location, layout: layout) {
//                            vm.drawEdge(edge)
//                        }
//                    }
//            )
            // NEW — paste this
            .contentShape(Rectangle())  // ADD THIS LINE

            .onTapGesture { location in
                DispatchQueue.main.async {
                    if let edge = nearestEdge(to: location, layout: layout) {
                        vm.drawEdge(edge)
                    }
                }
            }
        }
    }

    // MARK: - Sub-views

    @ViewBuilder
    private func triLabel(tri: Triangle, layout: BoardLayout) -> some View {
        let center = layout.centroid(tri)
        let drawn  = vm.drawnCount(tri)
        let owner  = vm.ownerOf(tri)

        Group {
            if let o = owner {
                Image(systemName: "checkmark")
                    .font(.system(size: 10, weight: .bold))
                    .foregroundColor(o == 1 ? .p1Color : .p2Color)
            } else {
                Text("\(tri.rowLabel)")
                    .font(.system(size: 10))
                    .foregroundColor(.white.opacity(drawn > 0 ? 0.55 : 0.22))
            }
        }
        .position(center)
    }

    // MARK: - Helpers

    private func edgeColor(owner: Int) -> Color {
        switch owner {
        case 1:  return .p1Color
        case 2:  return .p2Color
        default: return .gridDash
        }
    }

    private func nearestEdge(to point: CGPoint, layout: BoardLayout) -> Edge? {
        vm.allUniqueEdges()
            .filter { (vm.edgeOwner[$0.id] ?? 0) == 0 }
            .min(by: {
                layout.distToSegment(point, layout.point($0.a), layout.point($0.b)) <
                layout.distToSegment(point, layout.point($1.a), layout.point($1.b))
            })
            .flatMap { edge -> Edge? in
                let d = layout.distToSegment(point, layout.point(edge.a), layout.point(edge.b))
                return d <= hitRadius ? edge : nil
            }
    }
}

#Preview {
    BoardView()
        .environmentObject(GameViewModel())
        .frame(width: 390, height: 340)
        .background(Color.gameBG)
}






//
//  BoardView.swift
//  TriDot
//
//  The triangular grid.  Edge taps are handled with a high-priority
//  simultaneous gesture so there is ZERO delay on first tap.
//
//
//  BoardView.swift
//  TriDot
//
//  Draws edges and filled triangles.
//  Triangle fills are drawn ON TOP of edges so they are always visible.
//  Tap uses a fat hit-area capsule for immediate response.
//
//
//import SwiftUI
//
//struct BoardView: View {
//
//    @EnvironmentObject private var vm: GameViewModel
//
//    var body: some View {
//        GeometryReader { geo in
//            let layout = TriangleLayout(rows: vm.selectedGridSize, frameSize: geo.size)
//
//            ZStack {
//                // Layer 1 – unclaimed edge grid (dim lines)
//                ForEach(allEdges(), id: \.id) { edge in
//                    EdgeLineView(edge: edge, layout: layout, ownerColor: edgeColor(edge))
//                        .contentShape(EdgeTapPath(
//                            start: layout.point(edge.a),
//                            end:   layout.point(edge.b),
//                            width: 24
//                        ))
//                        .onTapGesture { vm.tapEdge(edge) }
//                }
//
//                // Layer 2 – triangle fills (on top so they show through)
//                ForEach(vm.triangles) { tri in
//                    if let fill = triangleFillColor(tri) {
//                        TrianglePath(tri: tri, layout: layout)
//                            .fill(fill)
//                            .transition(.opacity)
//                            .animation(.easeIn(duration: 0.25), value: vm.ownedTriangles[tri.id] != nil)
//                    }
//                }
//            }
//        }
//    }
//
//    // MARK: - Helpers
//
//    private func allEdges() -> [Edge] {
//        var seen   = Set<Edge>()
//        var result = [Edge]()
//        for tri in vm.triangles {
//            for e in vm.edges(of: tri) {
//                if seen.insert(e).inserted { result.append(e) }
//            }
//        }
//        return result
//    }
//
//    private func edgeColor(_ edge: Edge) -> Color? {
//        vm.claimedEdges[edge].map { playerColor($0) }
//    }
//
//    private func triangleFillColor(_ tri: Triangle) -> Color? {
//        vm.ownedTriangles[tri.id].map { playerColor($0).opacity(0.35) }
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
//// MARK: - Layout
//
//struct TriangleLayout {
//    let rows:      Int
//    let frameSize: CGSize
//
//    private var cellW: CGFloat { frameSize.width  / CGFloat(rows) }
//    private var cellH: CGFloat { frameSize.height / CGFloat(rows) }
//
//    func point(_ gp: GridPoint) -> CGPoint {
//        CGPoint(
//            x: CGFloat(gp.col) * cellW + CGFloat(rows - gp.row) * cellW / 2,
//            y: CGFloat(gp.row) * cellH
//        )
//    }
//}
//
//// MARK: - Triangle Shape
//
//private struct TrianglePath: Shape {
//    let tri:    Triangle
//    let layout: TriangleLayout
//
//    func path(in rect: CGRect) -> Path {
//        var p = Path()
//        let p0 = layout.point(tri.v0)
//        let p1 = layout.point(tri.v1)
//        let p2 = layout.point(tri.v2)
//        p.move(to: p0)
//        p.addLine(to: p1)
//        p.addLine(to: p2)
//        p.closeSubpath()
//        return p
//    }
//}
//
//// MARK: - Edge Line
//
//private struct EdgeLineView: View {
//    let edge:       Edge
//    let layout:     TriangleLayout
//    let ownerColor: Color?
//
//    var body: some View {
//        let pA = layout.point(edge.a)
//        let pB = layout.point(edge.b)
//        Path { p in
//            p.move(to: pA)
//            p.addLine(to: pB)
//        }
//        .stroke(
//            ownerColor ?? Color.white.opacity(0.20),
//            style: StrokeStyle(
//                lineWidth: ownerColor != nil ? 3.5 : 1.5,
//                lineCap: .round
//            )
//        )
//        .animation(.easeOut(duration: 0.12), value: ownerColor != nil)
//    }
//}
//
//// MARK: - Fat tap hit-area along an edge
//
//struct EdgeTapPath: Shape {
//    let start: CGPoint
//    let end:   CGPoint
//    let width: CGFloat
//
//    func path(in rect: CGRect) -> Path {
//        let dx = end.x - start.x
//        let dy = end.y - start.y
//        let len = sqrt(dx*dx + dy*dy)
//        guard len > 0 else { return Path() }
//        let nx = -dy / len * (width / 2)
//        let ny =  dx / len * (width / 2)
//        var p = Path()
//        p.move(to:    CGPoint(x: start.x + nx, y: start.y + ny))
//        p.addLine(to: CGPoint(x: end.x   + nx, y: end.y   + ny))
//        p.addLine(to: CGPoint(x: end.x   - nx, y: end.y   - ny))
//        p.addLine(to: CGPoint(x: start.x - nx, y: start.y - ny))
//        p.closeSubpath()
//        return p
//    }
//}
