# Tic Tac Toe

[![CI](https://github.com/halilozel1903/TicTacToeGame/actions/workflows/ci.yml/badge.svg)](https://github.com/halilozel1903/TicTacToeGame/actions/workflows/ci.yml)
![Swift 6](https://img.shields.io/badge/Swift-6-F05138?logo=swift&logoColor=white)
![SwiftUI](https://img.shields.io/badge/UI-SwiftUI-0A84FF)
![iOS 17+](https://img.shields.io/badge/iOS-17%2B-000000?logo=apple&logoColor=white)
[![License: MIT](https://img.shields.io/badge/license-MIT-green)](LICENSE)

Tic tac toe for iPhone and iPad, against the computer or a friend.

| Your turn | Hard | Friend |
| :---: | :---: | :---: |
| <img src="docs/screenshots/game.png" width="220" alt="Your turn"> | <img src="docs/screenshots/result.png" width="220" alt="Hard"> | <img src="docs/screenshots/friend.png" width="220" alt="Friend"> |

## Features

- Three levels, and a mode for two people on one phone.
- The sides take turns to start, and the score counts wins and draws.
- The winning line lights up.
- Haptic feedback, dark mode and VoiceOver, which reads the row, the column and the mark of each cell.

## How the computer plays

| Level | Strategy | Can you beat it? |
|---|---|---|
| Easy | Any empty cell | Yes |
| Medium | Wins if it can, blocks if it must, then takes the center or a corner | Yes, with a fork |
| Hard | [Minimax](https://en.wikipedia.org/wiki/Minimax): looks at every game that is still possible | No, a draw is the best result |

One of the tests plays every possible game against the hard level and checks that it never loses. The code of the three levels is in [`Level.swift`](TicTacToe/Game/Level.swift).

## Run it

Open `TicTacToe.xcodeproj` in Xcode 16 or later, choose a simulator and press Run.

## How it is built

| Part | What is in it |
|---|---|
| [`TicTacToe/Game`](TicTacToe/Game) | The board and the computer in plain Swift |
| [`GameModel.swift`](TicTacToe/GameModel.swift) | Turns, score and the next game |
| [`GameView.swift`](TicTacToe/GameView.swift), [`BoardView.swift`](TicTacToe/BoardView.swift) | The SwiftUI views |
| [`Tests`](Tests/GameTests/GameTests.swift) | Tests of the board and the levels |
| [`.github/ui-tests`](.github/ui-tests/Tests) | Tests that play in the simulator |

The board and the levels don't import SwiftUI, so their tests also run on Linux:

```bash
swift test
```

## Contributing

Issues and pull requests are welcome.

If this project helps you, you can [buy me a coffee](https://www.buymeacoffee.com/halilozel1903).

## License

The code is available under the [MIT License](LICENSE).
