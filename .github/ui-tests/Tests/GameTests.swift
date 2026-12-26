import XCTest

final class GameTests: AppTestCase {
    func testTwoFriends() throws {
        open(expecting: "Tic Tac Toe")
        tap("Friend")
        expect("X plays")
        for cell in [5, 1, 3, 7, 4] { play(cell) }
        expect("O plays")
        // A taken cell can't be played again.
        play(5)
        expect("O plays")
        play(6)
        for cell in [2, 8] { play(cell) }
        expect("X plays")
        play(9)
        expect("It's a draw")
        tap("Play again")
        // The sides take turns to start.
        expect("O plays")
        for cell in [1, 5, 2, 9, 3] { play(cell) }
        expect("O wins")
        try screenshot("friend")
    }

    func testTheHardLevelNeverLoses() throws {
        open(expecting: "Tic Tac Toe")
        tap("Hard")
        expect("Your turn")
        var moves = 0
        while !app.buttons["Play again"].isEnabled, let cell = (1...9).first(where: { button($0).value as? String == "Empty" }) {
            play(cell)
            moves += 1
            if moves == 2 {
                expect("Your turn")
                try screenshot("game")
            }
            // The computer answers after half a second.
            Thread.sleep(forTimeInterval: 1.5)
        }
        XCTAssertFalse(app.staticTexts["You win!"].exists)
        XCTAssertTrue(app.buttons["Play again"].isEnabled)
        try screenshot("result")
    }

    private func button(_ cell: Int) -> XCUIElement {
        app.buttons["Row \((cell - 1) / 3 + 1), column \((cell - 1) % 3 + 1)"].firstMatch
    }

    private func play(_ cell: Int) {
        button(cell).tap()
    }
}
