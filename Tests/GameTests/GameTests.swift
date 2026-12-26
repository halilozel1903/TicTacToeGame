import Testing
@testable import Game

/// Builds a board from text, with any other character for an empty cell.
private func board(_ text: String) -> Board {
    text.filter { !$0.isWhitespace }.enumerated().reduce(Board()) { board, cell in
        switch cell.element {
        case "x": board.playing(.x, at: cell.offset)
        case "o": board.playing(.o, at: cell.offset)
        default: board
        }
    }
}

@Suite struct BoardTests {
    @Test(arguments: Board.lines)
    func `three in a line win`(line: [Int]) {
        let board = line.reduce(Board()) { $0.playing(.o, at: $1) }
        #expect(board.winner == .o)
        #expect(board.winningLine == line)
        #expect(board.isOver)
    }

    @Test func `a full board without a line is a draw`() {
        let board = board("xox xoo oxx")
        #expect(board.winner == nil)
        #expect(board.isOver)
    }

    @Test func `a new board is empty`() {
        #expect(Board().emptyCells == Array(0...8))
        #expect(!Board().isOver)
    }
}

@Suite struct LevelTests {
    @Test(arguments: [Level.medium, .hard])
    func `the computer wins before it blocks`(level: Level) {
        var generator = SystemRandomNumberGenerator()
        #expect(level.move(for: .o, on: board("xx- oo- x--"), using: &generator) == 5)
    }

    @Test(arguments: [Level.medium, .hard])
    func `the computer blocks`(level: Level) {
        var generator = SystemRandomNumberGenerator()
        #expect(level.move(for: .o, on: board("xx- -o- ---"), using: &generator) == 2)
    }

    @Test func `hard defends against a fork where medium does not`() {
        let position = board("x-- -o- --x")
        #expect(Set(Level.sensibleMoves(for: .o, on: position)) == [2, 6])
        #expect(Set(Level.bestMoves(for: .o, on: position)) == [1, 3, 5, 7])
    }

    /// Plays every possible game against the computer.
    @Test(arguments: [Mark.x, .o])
    func `nobody can beat the hard level`(computer: Mark) {
        var seen: [[Mark?]: Bool] = [:]
        func isSafe(_ board: Board, turn: Mark) -> Bool {
            if let known = seen[board.cells] { return known }
            let safe: Bool
            if board.isOver {
                safe = board.winner != computer.other
            } else {
                let moves = turn == computer ? Level.bestMoves(for: turn, on: board) : board.emptyCells
                safe = moves.allSatisfy { isSafe(board.playing(turn, at: $0), turn: turn.other) }
            }
            seen[board.cells] = safe
            return safe
        }
        #expect(isSafe(Board(), turn: .x))
    }
}
