import SwiftUI

struct GameView: View {
    @AppStorage("mode") private var mode = Mode.medium
    @State private var game = GameModel(level: .medium)

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                Picker("Opponent", selection: $mode) {
                    ForEach(Mode.allCases, id: \.self) { Text($0.title) }
                }
                .pickerStyle(.segmented)
                score
                Spacer(minLength: 0)
                Text(message)
                    .font(.title2.bold())
                    .accessibilityIdentifier("message")
                BoardView(board: game.board) { cell in
                    withAnimation(.bouncy) { game.tap(cell) }
                }
                Button("Play again") {
                    withAnimation { game.nextGame() }
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
                .opacity(game.board.isOver ? 1 : 0)
                .disabled(!game.board.isOver)
                Spacer(minLength: 0)
            }
            .padding()
            .frame(maxWidth: 480)
            .frame(maxWidth: .infinity)
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Tic Tac Toe")
            .navigationBarTitleDisplayMode(.inline)
        }
        .onChange(of: mode, initial: true) { game.level = mode.level }
        // The computer thinks for a moment, so you can see its move.
        .task(id: game.isComputersTurn) {
            guard game.isComputersTurn, (try? await Task.sleep(for: .milliseconds(500))) != nil else { return }
            withAnimation(.bouncy) { game.playComputer() }
        }
        .sensoryFeedback(.impact, trigger: game.board)
    }

    private var score: some View {
        HStack {
            tile(mode == .friend ? "X" : "You", game.wins[.x, default: 0], .blue)
            tile("Draws", game.draws, .secondary)
            tile(mode == .friend ? "O" : "Computer", game.wins[.o, default: 0], .orange)
        }
    }

    private func tile(_ title: LocalizedStringKey, _ count: Int, _ color: Color) -> some View {
        VStack {
            Text(count, format: .number)
                .font(.system(.title, design: .rounded, weight: .bold))
                .foregroundStyle(color)
                .contentTransition(.numericText())
            Text(title).font(.footnote).foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 12)
        .background(.background, in: .rect(cornerRadius: 16))
        .accessibilityElement(children: .combine)
    }

    private var message: LocalizedStringKey {
        if let winner = game.board.winner {
            if mode == .friend { return winner == .x ? "X wins" : "O wins" }
            return winner == .x ? "You win!" : "The computer wins"
        }
        if game.board.isOver { return "It's a draw" }
        if mode == .friend { return game.turn == .x ? "X plays" : "O plays" }
        return game.isComputersTurn ? "The computer is thinking" : "Your turn"
    }
}

enum Mode: String, CaseIterable {
    case easy, medium, hard, friend

    var level: Level? { Level(rawValue: rawValue) }

    var title: LocalizedStringKey {
        switch self {
        case .easy: "Easy"
        case .medium: "Medium"
        case .hard: "Hard"
        case .friend: "Friend"
        }
    }
}

#Preview {
    GameView()
}
