# Wordle (iOS, UIKit)

A lightweight Wordle-style game built with Swift and UIKit using UICollectionView for both the board and the on-screen keyboard. This project was part of a learning exercise where I implemented key features myself (documented in comments), including keyboard → board interaction, deletion, animations, coloring logic, and basic word generation.

## Features
- On-screen keyboard (collection view) with tap handling
- 5×6 letter board (collection view)
- Enter letters, delete last character, and color feedback by guess result
- Simple “pop” animation when entering letters
- Pluggable word generation (placeholder list for now)

## Tech Stack
- Language: Swift
- UI: UIKit, UICollectionView
- rchitecture: Lightweight MVC (Controllers manage collection views)

## 📁 Project Structure:

Wordle/
 ├─ Controllers/
 │   ├─ BoardController.swift        # (✅ My work) 
 │   │   - Added logic for entering/deleting letters
 │   │   - Implemented animation when new letters are entered
 │   │   - Hooked up row marking for guesses
 │   │
 │   └─ KeyboardController.swift     # (✅ My work)
 │       - Connected keyboard taps to board
 │       - Configured keyboard cells and closures
 │
 ├─ Views/
 │   ├─ LetterCell.swift             # (✅ My work) 
 │   │   - Implemented switch-case styling for tiles
 │   │   - Added clearLetter + set letter methods
 │   │
 │   └─ KeyboardCell.swift           # (✅ My work)
 │       - Added tap handling to call closures
 │       - Configured cell with labels
 │
 ├─ Constants.swift                  # DELETE_KEY (used in my logic)
 ├─ WordGenerator.swift              # (✅ My work: placeholder logic)
 │   - Added random word generation starter
 │
 ├─ ViewController.swift             # (✅ My work)
 │   - Wired up keyboard → board logic
 │   - Connected delete & enter handling
 │
 └─ README.md



## 🧪 What I Implemented
Key areas I wrote are commented in the code:
- Hooked up `didSelectString` to send keyboard taps to the board
- Delete handling (`deleteLastCharacter`) + resetting tile style
- Enter animation (scale “pop”)
- Cell styling via a `switch` on `LetterCellStyle`
- Cell config (assigning & showing key labels)
- (Starter) word generation

> I was provided with a starter skeleton for this project and then filled in the missing functionality myself. To make it clear what I wrote, I added explanatory inline comments directly above and or below the code I implemented.

> Note: The project uses UIKit (no 3rd-party dependencies).

## 🧭 Next Improvements
- Real word list + simple validity check
- Keyboard key state coloring based on guesses
- Result screen + restart flow
- Accessibility (VoiceOver labels for keys/tiles)

