enum Mark {
    case x, o

    var other: Mark { self == .x ? .o : .x }
}

/// The nine cells, numbered from 0 at the top left to 8 at the bottom right.
struct Board: Equatable {
    static let lines = [
        [0, 1, 2], [3, 4, 5], [6, 7, 8],
        [0, 3, 6], [1, 4, 7], [2, 5, 8],
        [0, 4, 8], [2, 4, 6],
    ]

    private(set) var cells = [Mark?](repeating: nil, count: 9)

    subscript(cell: Int) -> Mark? { cells[cell] }

    var emptyCells: [Int] { cells.indices.filter { cells[$0] == nil } }

    /// The three cells that won the game, or nil.
    var winningLine: [Int]? {
        Self.lines.first { line in
            cells[line[0]] != nil && cells[line[0]] == cells[line[1]] && cells[line[1]] == cells[line[2]]
        }
    }

    var winner: Mark? { winningLine.flatMap { cells[$0[0]] } }

    var isOver: Bool { winningLine != nil || emptyCells.isEmpty }

    /// The board after a move. The cell must be empty.
    func playing(_ mark: Mark, at cell: Int) -> Board {
        precondition(cells[cell] == nil, "The cell is taken")
        var board = self
        board.cells[cell] = mark
        return board
    }
}
