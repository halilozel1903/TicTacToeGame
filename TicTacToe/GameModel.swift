import Observation

/// One game after another, with the score of all of them.
@MainActor @Observable
final class GameModel {
    private(set) var board = Board()
    private(set) var turn = Mark.x
    private(set) var wins: [Mark: Int] = [:]
    private(set) var draws = 0

    /// The level of the computer, which plays O. With nil, two people share the phone.
    var level: Level? {
        didSet {
            wins = [:]
            draws = 0
            starter = .x
            newGame()
        }
    }

    /// The sides take turns to start.
    private var starter = Mark.x

    init(level: Level?) {
        self.level = level
    }

    var isComputersTurn: Bool { level != nil && turn == .o && !board.isOver }

    func tap(_ cell: Int) {
        guard !isComputersTurn else { return }
        play(cell)
    }

    func playComputer() {
        guard let level, isComputersTurn else { return }
        var generator = SystemRandomNumberGenerator()
        play(level.move(for: .o, on: board, using: &generator))
    }

    func nextGame() {
        starter = starter.other
        newGame()
    }

    private func newGame() {
        board = Board()
        turn = starter
    }

    private func play(_ cell: Int) {
        guard !board.isOver, board[cell] == nil else { return }
        board = board.playing(turn, at: cell)
        if let winner = board.winner {
            wins[winner, default: 0] += 1
        } else if board.isOver {
            draws += 1
        } else {
            turn = turn.other
        }
    }
}
