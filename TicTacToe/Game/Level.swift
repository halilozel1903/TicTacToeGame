/// How well the computer plays.
enum Level: String, CaseIterable {
    case easy, medium, hard

    /// The cell that the computer takes. The board must have an empty cell.
    func move(for mark: Mark, on board: Board, using generator: inout some RandomNumberGenerator) -> Int {
        let cells = switch self {
        case .easy: board.emptyCells
        case .medium: Self.sensibleMoves(for: mark, on: board)
        case .hard: Self.bestMoves(for: mark, on: board)
        }
        return cells.randomElement(using: &generator)!
    }

    /// Wins if it can, then blocks the other side, then takes the center or a corner. A fork still beats it.
    static func sensibleMoves(for mark: Mark, on board: Board) -> [Int] {
        for side in [mark, mark.other] {
            let wins = board.emptyCells.filter { board.playing(side, at: $0).winner == side }
            if !wins.isEmpty { return wins }
        }
        if board[4] == nil { return [4] }
        let corners = [0, 2, 6, 8].filter { board[$0] == nil }
        return corners.isEmpty ? board.emptyCells : corners
    }

    /// All moves with the best result when both sides play perfectly.
    static func bestMoves(for mark: Mark, on board: Board) -> [Int] {
        // Every first move leads to a draw, so the search through all games isn't needed.
        if board == Board() { return board.emptyCells }
        let scores = board.emptyCells.map { cell in
            (cell, -score(of: board.playing(mark, at: cell), for: mark.other))
        }
        let best = scores.map(\.1).max()
        return scores.filter { $0.1 == best }.map(\.0)
    }

    /// Minimax: positive when `mark`, whose turn it is, can win. An early win is worth more than a late one.
    private static func score(of board: Board, for mark: Mark) -> Int {
        if board.winner != nil { return -1 - board.emptyCells.count }
        if board.emptyCells.isEmpty { return 0 }
        return board.emptyCells.map { -score(of: board.playing(mark, at: $0), for: mark.other) }.max()!
    }
}
