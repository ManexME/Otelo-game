# Othello (Reversi) in CLIPS

An implementation of the classic strategy game **Othello (Reversi)**, developed entirely in **CLIPS** (`.clp`) using the rule-based programming paradigm and expert systems.

## Key Features

- **Declarative Board Representation:** Modeling of the board squares (8×8), game state, turns, and pieces using templates (`deftemplate`) and initial facts (`deffacts`).
- **Move Validation:** Automatic verification of legal moves in all 8 possible directions (horizontal, vertical, and diagonal) by checking for the flanking of opponent pieces.
- **Automatic Flipping and Flow Control:** Dynamic updates to board facts after each move, turn management, automatic passing when a player has no valid moves, and end-of-game detection.
- **Decision Engine (AI):** A set of rules (`defrule`) utilizing priorities (`salience`) and heuristic criteria to evaluate and select the best available square (prioritizing corners and edges, and maximizing captures).
- **Final Scoring:** Automatic calculation of the score at the end of the game and announcement of the winner.

## Requirements and Execution

You must have the **CLIPS** interpreter installed (available for Linux, Windows, and macOS).

### From the Terminal (CLI)

```bash
# Start CLIPS
clips

# Within the CLIPS environment, load, reset, and run:
CLIPS> (load "otelo.clp")
CLIPS> (reset)
CLIPS> (run)
```
