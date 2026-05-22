//
//  Triangle.swift
//  TriDot
//
//  Created by Rawan Algarny on 03/12/1447 AH.
//
import Foundation

/// One cell of the triangular grid.
/// `rowLabel` is the number displayed inside (1 = top row, 5 = bottom row).
struct Triangle: Identifiable {
    let id:       String
    let v0:       GridPoint   // apex  (upward) or top-left (downward)
    let v1:       GridPoint
    let v2:       GridPoint
    let rowLabel: Int         // 1 … totalRows
    let isUpward: Bool
}


