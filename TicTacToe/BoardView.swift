import SwiftUI

struct BoardView: View {
    let board: Board
    let onTap: (Int) -> Void

    var body: some View {
        Grid(horizontalSpacing: 10, verticalSpacing: 10) {
            ForEach(0..<3) { row in
                GridRow {
                    ForEach(0..<3) { column in
                        cell(row * 3 + column)
                    }
                }
            }
        }
        .aspectRatio(1, contentMode: .fit)
    }

    private func cell(_ index: Int) -> some View {
        let wins = board.winningLine?.contains(index) == true
        return Button {
            onTap(index)
        } label: {
            ZStack {
                RoundedRectangle(cornerRadius: 18)
                    .fill(wins ? AnyShapeStyle(.green.opacity(0.3)) : AnyShapeStyle(.background))
                if let mark = board[index] {
                    Image(systemName: mark == .x ? "xmark" : "circle")
                        .font(.system(size: 52, weight: .bold))
                        .foregroundStyle(mark == .x ? .blue : .orange)
                        .transition(.scale.combined(with: .opacity))
                }
            }
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Row \(index / 3 + 1), column \(index % 3 + 1)")
        .accessibilityValue(board[index].map { $0 == .x ? "X" : "O" } ?? "Empty")
    }
}
