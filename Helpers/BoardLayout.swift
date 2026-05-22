//
//  BoardLayout.swift
//  TriDot
//
//  Created by Rawan Algarny on 03/12/1447 AH.
//

import CoreGraphics

/// Converts grid coordinates into screen CGPoints for a given canvas size.
/// Pure math — no state, no SwiftUI imports.
struct BoardLayout {

    let size:    CGSize
    let rows:    Int
    let padding: CGFloat = 28

    // MARK: - Coordinate Conversion

    /// Screen position for a GridPoint.
    /// Row 0 is the apex (centred), row `rows` is the full-width base.
    func point(_ gp: GridPoint) -> CGPoint {
        let r        = CGFloat(gp.row)
        let c        = CGFloat(gp.col)
        let n        = CGFloat(rows)
        let usableW  = size.width  - padding * 2
        let usableH  = size.height - padding * 2
        let dx       = usableW / n
        let dy       = usableH / n
        let rowWidth = r * dx
        let startX   = padding + (usableW - rowWidth) / 2
        return CGPoint(x: startX + c * dx, y: padding + r * dy)
    }

    /// Average of the three vertices — used to place the label inside a triangle.
    func centroid(_ tri: Triangle) -> CGPoint {
        let p0 = point(tri.v0)
        let p1 = point(tri.v1)
        let p2 = point(tri.v2)
        return CGPoint(
            x: (p0.x + p1.x + p2.x) / 3,
            y: (p0.y + p1.y + p2.y) / 3
        )
    }

    // MARK: - Hit Testing

    /// Perpendicular distance from point `p` to the line segment `a`–`b`.
    func distToSegment(_ p: CGPoint, _ a: CGPoint, _ b: CGPoint) -> CGFloat {
        let dx   = b.x - a.x
        let dy   = b.y - a.y
        let len2 = dx*dx + dy*dy
        guard len2 > 0 else { return hypot(p.x - a.x, p.y - a.y) }
        let t = max(0, min(1, ((p.x - a.x)*dx + (p.y - a.y)*dy) / len2))
        return hypot(p.x - (a.x + t*dx), p.y - (a.y + t*dy))
    }
}
