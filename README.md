# Card Workout — UIKit card game built programmatically

A UIKit iOS card game built entirely in code, with no storyboards. A card flips through random cards until you press Stop, and the card you land on tells you which exercise to do and how many reps.

## What it does

- A card image that changes to a random card from a full 52-card deck every 0.05 seconds using a `Timer`.
- **Stop!** freezes on the current card, and **Reset** starts the shuffle again.
- **Rules** opens a second screen explaining the game: the card value is the number of reps (J = 11, Q = 12, K = 13, A = 14), and the suit is the exercise (♥ Push-ups, ♠ Jumping Jacks, ♦ Pull-ups, ♣ Dips).
- A reusable custom `CWButton` subclass built on `UIButton.Configuration`.

## Tech stack

- Swift, UIKit
- Programmatic UI with Auto Layout (`NSLayoutConstraint`)
- `Timer`, modal presentation
- Storyboard removed; the root view controller is set in `SceneDelegate`

## Getting started

Requirements: macOS with Xcode (the project targets iOS 18.2).

```bash
git clone https://github.com/Danish-Osahan/ios-card-workout-game-uikit.git
cd ios-card-workout-game-uikit
open CardGame-Programatic.xcodeproj
```

Then pick an iPhone simulator and press **Cmd + R** to build and run.


## Author

Danishpreet Singh · [LinkedIn](https://www.linkedin.com/in/danishosahan/) · [Portfolio](https://danishosahan.netlify.app/)
