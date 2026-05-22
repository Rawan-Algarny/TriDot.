//
//  BoardShapes.swift
//  TriDot
//
//  Created by Rawan Algarny on 03/12/1447 AH.
//


import SwiftUI

// MARK: - Triangle Fill

/// Filled polygon for a completed (claimed) triangle.
struct TriangleFillShape: Shape {
    let tri:    Triangle
    let layout: BoardLayout

    func path(in rect: CGRect) -> Path {
        var p = Path()
        p.move(to:    layout.point(tri.v0))
        p.addLine(to: layout.point(tri.v1))
        p.addLine(to: layout.point(tri.v2))
        p.closeSubpath()
        return p
    }
}

// MARK: - Edge Line

/// A single straight line representing one edge of the grid.
struct EdgeLineShape: Shape {
    let edge:   Edge
    let layout: BoardLayout

    func path(in rect: CGRect) -> Path {
        var p = Path()
        p.move(to:    layout.point(edge.a))
        p.addLine(to: layout.point(edge.b))
        return p
    }
}
