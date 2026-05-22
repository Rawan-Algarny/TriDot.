//
//  GridBuilder.swift
//  TriDot
//
//  Created by Rawan Algarny on 03/12/1447 AH.
//


import Foundation

/// Stateless factory that builds the triangular grid from a row count.
/// Kept separate so GameViewModel stays focused on state management.
enum GridBuilder {

    /// Builds every triangle for a grid with `rows` rows.
    /// Row r (0-based) produces upward triangles and, where they fit, downward triangles.
    static func buildTriangles(rows: Int) -> [Triangle] {
        var result: [Triangle] = []
        for r in 0..<rows {
            let label = r + 1
            for c in 0...r {
                // Upward: apex (r,c) → bottom-left (r+1,c) → bottom-right (r+1,c+1)
                result.append(Triangle(
                    id:       "U\(r)-\(c)",
                    v0:       GridPoint(row: r,   col: c),
                    v1:       GridPoint(row: r+1, col: c),
                    v2:       GridPoint(row: r+1, col: c+1),
                    rowLabel: label,
                    isUpward: true
                ))
                // Downward: only fits when c < r
                // Verts: (r,c) → (r,c+1) → (r+1,c+1)
                if c < r {
                    result.append(Triangle(
                        id:       "D\(r)-\(c)",
                        v0:       GridPoint(row: r,   col: c),
                        v1:       GridPoint(row: r,   col: c+1),
                        v2:       GridPoint(row: r+1, col: c+1),
                        rowLabel: label,
                        isUpward: false
                    ))
                }
            }
        }
        return result
    }

    /// Collects every unique edge from a list of triangles and sets ownership to 0.
    static func buildEdgeMap(from triangles: [Triangle]) -> [String: Int] {
        var map: [String: Int] = [:]
        for t in triangles {
            for e in [Edge(t.v0, t.v1), Edge(t.v1, t.v2), Edge(t.v0, t.v2)] {
                if map[e.id] == nil { map[e.id] = 0 }
            }
        }
        return map
    }
}
