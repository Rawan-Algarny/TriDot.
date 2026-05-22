//
//  Edge.swift
//  TriDot
//
//  Created by Rawan Algarny on 03/12/1447 AH.
//

import Foundation

/// One side of a triangle, identified by its two endpoint GridPoints.
/// The `id` is always sorted so the same edge created from either direction
/// produces the same key.
struct Edge: Hashable, Identifiable {
    let id: String
    let a:  GridPoint
    let b:  GridPoint

    init(_ a: GridPoint, _ b: GridPoint) {
        let ka   = "\(a.row),\(a.col)"
        let kb   = "\(b.row),\(b.col)"
        self.id  = ka < kb ? "\(ka)-\(kb)" : "\(kb)-\(ka)"
        self.a   = a
        self.b   = b
    }
}

