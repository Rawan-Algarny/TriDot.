//
//  GridPoint.swift
//  TriDot
//
//  Created by Rawan Algarny on 03/12/1447 AH.
//
import Foundation

/// A point on the triangular grid.
/// Row 0 = apex (1 point), row r has (r + 1) points.
struct GridPoint: Hashable, Equatable {
    let row: Int
    let col: Int
}

