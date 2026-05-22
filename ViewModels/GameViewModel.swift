////
////  GameViewModel.swift
////  TriDot
////
////  Created by Rawan Algarny on 03/12/1447 AH.
////

//
#Preview {
    ContentView()
}
//
//
//
//  GameViewModel.swift
//  TriDot
//
//
//import Foundation
//import SwiftUI
//import Combine
//
///// The ViewModel layer.  Views observe this object; no game logic lives anywhere else.
//final class GameViewModel: ObservableObject {
//
//    // MARK: - Configuration
//    let totalRows = 5
//
//    // MARK: - Published State
//
//    /// All triangles on the board (never changes after reset).
//    @Published private(set) var triangles:     [Triangle]    = []
//
//    /// Edge ownership map: 0 = undrawn, 1 = Player 1, 2 = Player 2.
//    @Published private(set) var edgeOwner:     [String: Int] = [:]
//
//    @Published private(set) var currentPlayer: Int           = 1
//    @Published private(set) var diceValue:     Int?          = nil
//    @Published private(set) var movesLeft:     Int           = 0
//    @Published private(set) var scores:        [Int: Int]    = [1: 0, 2: 0]
//    @Published private(set) var gameOver:      Bool          = false
//    @Published private(set) var isRolling:     Bool          = false
//
//    // MARK: - Derived helpers (no @Published needed — computed from state)
//
//    var player1Score: Int { scores[1] ?? 0 }
//    var player2Score: Int { scores[2] ?? 0 }
//
//    var statusMessage: String {
//        if gameOver {
//            let s1 = player1Score, s2 = player2Score
//            if s1 > s2 { return "🏆 Player 1 wins!  \(s1) – \(s2)" }
//            if s2 > s1 { return "🏆 Player 2 wins!  \(s2) – \(s1)" }
//            return "🤝 It's a tie!  \(s1) – \(s2)"
//        }
//        if movesLeft > 0 {
//            return "Tap a line — \(movesLeft) move\(movesLeft > 1 ? "s" : "") left"
//        }
//        return "Roll the dice to take your turn"
//    }
//
//    var canRoll: Bool { !gameOver && movesLeft == 0 && !isRolling }
//
//    // MARK: - Init
//    init() { reset() }
//
//    // MARK: - Public Actions
//
//    func reset() {
//        triangles     = GridBuilder.buildTriangles(rows: totalRows)
//        edgeOwner     = GridBuilder.buildEdgeMap(from: triangles)
//        currentPlayer = 1
//        diceValue     = nil
//        movesLeft     = 0
//        scores        = [1: 0, 2: 0]
//        gameOver      = false
//        isRolling     = false
//    }
//
//    func rollDice() {
//        guard canRoll else { return }
//        isRolling = true
//        var ticks = 0
//        Timer.scheduledTimer(withTimeInterval: 0.07, repeats: true) { [weak self] timer in
//            guard let self else { timer.invalidate(); return }
//            //new
//            
//            self.diceValue = Int.random(in: 1...6)
//            ticks += 1
//            if ticks >= 10 {
//                timer.invalidate()
//                let final       = Int.random(in: 1...6)
//                self.diceValue  = final
//                self.movesLeft  = final
//                self.isRolling  = false
//            }
//        }
//    }
//
//    func drawEdge(_ edge: Edge) {
//        guard !gameOver, movesLeft > 0 else { return }
//        guard (edgeOwner[edge.id] ?? 0) == 0 else { return }
//
//        edgeOwner[edge.id] = currentPlayer
//        movesLeft -= 1
//        recomputeScores()
//
//        if player1Score + player2Score == triangles.count {
//            gameOver  = true
//            movesLeft = 0
//            return
//        }
//
//        if movesLeft == 0 {
//            currentPlayer = currentPlayer == 1 ? 2 : 1
//        }
//    }
//
//    // MARK: - Query Helpers (used by BoardView)
//
//    func ownerOf(_ triangle: Triangle) -> Int? {
//        let drawn = edges(of: triangle)
//            .compactMap { edgeOwner[$0.id] }
//            .filter { $0 > 0 }
//        guard drawn.count == 3 else { return nil }
//        let p1 = drawn.filter { $0 == 1 }.count
//        let p2 = drawn.filter { $0 == 2 }.count
//        return p1 > p2 ? 1 : 2
//    }
//
//    func drawnCount(_ triangle: Triangle) -> Int {
//        edges(of: triangle).filter { (edgeOwner[$0.id] ?? 0) > 0 }.count
//    }
//
//    func edges(of triangle: Triangle) -> [Edge] {
//        [Edge(triangle.v0, triangle.v1),
//         Edge(triangle.v1, triangle.v2),
//         Edge(triangle.v0, triangle.v2)]
//    }
//
//    func allUniqueEdges() -> [Edge] {
//        var seen   = Set<String>()
//        var result = [Edge]()
//        for t in triangles {
//            for e in edges(of: t) {
//                if seen.insert(e.id).inserted { result.append(e) }
//            }
//        }
//        return result
//    }
//
//    // MARK: - Private
//
//    private func recomputeScores() {
//        var s1 = 0, s2 = 0
//        for t in triangles {
//            if let o = ownerOf(t) { o == 1 ? (s1 += 1) : (s2 += 1) }
//        }
//        scores = [1: s1, 2: s2]
//    }
//}
import Foundation
import SwiftUI
import Combine

final class GameViewModel: ObservableObject {

    // MARK: - Configuration
    let totalRows = 5

    // MARK: - Published State
    @Published private(set) var triangles:     [Triangle]    = []
    @Published private(set) var edgeOwner:     [String: Int] = [:]
    @Published private(set) var currentPlayer: Int           = 1
    @Published private(set) var diceValue:     Int?          = nil
    @Published private(set) var movesLeft:     Int           = 0
    @Published private(set) var scores:        [Int: Int]    = [1: 0, 2: 0]
    //new
    @Published private(set) var triangleOwner: [String: Int] = [:]
//
    @Published private(set) var gameOver:      Bool          = false
    @Published private(set) var isRolling:     Bool          = false

    // MARK: - Derived
    var player1Score: Int { scores[1] ?? 0 }
    var player2Score: Int { scores[2] ?? 0 }

    var statusMessage: String {
        if gameOver {
            let s1 = player1Score, s2 = player2Score
            if s1 > s2 { return "🏆 Player 1 wins!  \(s1) – \(s2)" }
            if s2 > s1 { return "🏆 Player 2 wins!  \(s2) – \(s1)" }
            return "🤝 It's a tie!  \(s1) – \(s2)"
        }
        if movesLeft > 0 {
            return "Tap a line — \(movesLeft) move\(movesLeft > 1 ? "s" : "") left"
        }
        return "Roll the dice to take your turn"
    }

    var canRoll: Bool { !gameOver && movesLeft == 0 && !isRolling }

    // MARK: - Init
    init() { reset() }

    // MARK: - Public Actions

    func reset() {
        triangles     = GridBuilder.buildTriangles(rows: totalRows)
        edgeOwner     = GridBuilder.buildEdgeMap(from: triangles)
        currentPlayer = 1
        diceValue     = nil
        movesLeft     = 0
        scores        = [1: 0, 2: 0]
        gameOver      = false
        isRolling     = false
        triangleOwner = [:] //new
    }

    func rollDice() {
        guard canRoll else { return }
        isRolling = true
        var ticks = 0
        Timer.scheduledTimer(withTimeInterval: 0.07, repeats: true) { [weak self] timer in
            guard let self else { timer.invalidate(); return }
            DispatchQueue.main.async {
                self.diceValue = Int.random(in: 1...6)
                ticks += 1
                if ticks >= 10 {
                    timer.invalidate()
                    let final      = Int.random(in: 1...6)
                    self.diceValue = final
                    self.movesLeft = final
                    self.isRolling = false
                }
            }
        }
    }

    func drawEdge(_ edge: Edge) {

        guard !gameOver, movesLeft > 0 else { return }
        guard (edgeOwner[edge.id] ?? 0) == 0 else { return }

        edgeOwner[edge.id] = currentPlayer
        movesLeft -= 1

        checkCompletedTriangles()
        recomputeScores()

        if player1Score + player2Score == triangles.count {
            gameOver = true
            movesLeft = 0
            return
        }

        if movesLeft == 0 {
            currentPlayer = currentPlayer == 1 ? 2 : 1
        }
    }
    
    //new function
    private func checkCompletedTriangles() {

        for triangle in triangles {

            // already owned
            if triangleOwner[triangle.id] != nil {
                continue
            }

            let triangleEdges = edges(of: triangle)

            let completed = triangleEdges.allSatisfy {
                (edgeOwner[$0.id] ?? 0) > 0
            }

            if completed {
                triangleOwner[triangle.id] = currentPlayer
            }
        }
    }

    // MARK: - Query Helpers
//    func ownerOf(_ triangle: Triangle) -> Int? {
//        let drawn = edges(of: triangle)
//            .compactMap { edgeOwner[$0.id] }
//            .filter { $0 > 0 }
//        guard drawn.count == 3 else { return nil }
//        let p1 = drawn.filter { $0 == 1 }.count
//        let p2 = drawn.filter { $0 == 2 }.count
//        return p1 > p2 ? 1 : 2
//    }
    func ownerOf(_ triangle: Triangle) -> Int? {
        triangleOwner[triangle.id]
    }
//    func ownerOf(_ triangle: Triangle) -> Int? {
//        let triangleEdges = edges(of: triangle)
//
//        // Triangle not complete yet
//        guard triangleEdges.allSatisfy({ (edgeOwner[$0.id] ?? 0) > 0 }) else {
//            return nil
//        }

     

    func drawnCount(_ triangle: Triangle) -> Int {
        edges(of: triangle).filter { (edgeOwner[$0.id] ?? 0) > 0 }.count
    }

    func edges(of triangle: Triangle) -> [Edge] {
        [Edge(triangle.v0, triangle.v1),
         Edge(triangle.v1, triangle.v2),
         Edge(triangle.v0, triangle.v2)]
    }

    func allUniqueEdges() -> [Edge] {
        var seen   = Set<String>()
        var result = [Edge]()
        for t in triangles {
            for e in edges(of: t) {
                if seen.insert(e.id).inserted { result.append(e) }
            }
        }
        return result
    }

    // MARK: - Private
    private func recomputeScores() {
        var s1 = 0, s2 = 0
        for t in triangles {
            if let o = ownerOf(t) { o == 1 ? (s1 += 1) : (s2 += 1) }
        }
        scores = [1: s1, 2: s2]
    }
}
