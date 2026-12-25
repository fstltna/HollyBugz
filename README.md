# HollyBugz

A "Robots / Daleks" style game written in [Hollywood](https://www.hollywood-mal.com/). Bugs chase you across an 80×80 board. You can't fight them, but you can outlast them by getting them to crash into each other or into obstacles.

## Files

| File | Purpose |
|------|---------|
| `HollyBugz.hws` | The game script |
| `hb_player.png` | Player sprite (16×16) |
| `hb_bug.png` | Enemy sprite (16×16) |
| `hb_rock.png` | Rock obstacle sprite (16×16) |
| `hb_rubble.png` | Rubble sprite (left behind when bugs crash) |
| `hb_turn.wav` | Sound effect played at the end of every turn |
| `hb_icon.png` | Application icon (256×256), used by `@APPICON` |
| `HollyBugz.ico` | Optional Windows icon for shortcuts |

The sprites are linked into the game with `@BRUSH`. The PNGs must be in the same folder as the script when you run or compile it, but a compiled executable contains them, so you only need to distribute the executable .

## Running

1. Install **Hollywood 11** or later (required).
2. Open `HollyBugz.hws` in the Hollywood IDE, or run it with the Hollywood player.
3. Optionally compile it to a standalone executable from the IDE. The sprites are embedded automatically.

High scores are saved automatically in Hollywood's per-user preferences location for the app identifier `com.hollybugz.game` (a standard, platform-specific folder, not the current directory), so no write access to the game folder is needed.

## How to play

- You start each level on a random square with bugs placed away from you. Rocks are scattered around the board.
- You move first, then every bug takes one step (diagonals included) toward you.
- Bugs that land on the same square crash and leave **rubble**. Bugs that run into a **rock** or **rubble** are destroyed.
- You cannot walk onto rocks or rubble. Walking onto a bug, or having a bug reach you, ends the game.
- Clear all the bugs to win the level.

### Scoring and levels

- **+1 point** for every step (turn) you survive.
- Level 1 has **30 bugs**. Each new level adds **5 more bugs** and a few more rocks.
- You carry up to **3 teleports**. At the start of each new level you gain one if you have fewer than 3.

### Speeds

Choose the speed on the title screen or the Game Over screen. It **can't be changed during a game**.

| Key | Mode | Behaviour |
|-----|------|-----------|
| `1` | Step | The game waits for you to make a move |
| `2` | Slow | The turn ends automatically after 3 seconds |
| `3` | Fast | The turn ends automatically after 1 second |

In Slow and Fast modes, making a move ends the turn right away. If the timer runs out first, you simply wait that turn. A countdown bar in the side panel shows the time left.

## Controls

| Action | Keys |
|--------|------|
| Move up / down / left / right | Arrow keys, or numpad `8` `2` `4` `6` |
| Move diagonally | `Q` `E` `Z` `C`, or numpad `7` `9` `1` `3` |
| End turn without moving | `5`, numpad `5`, or `S` |
| Teleport to a random free square | `SPACE` |
| Show / hide high scores | `H` (or `F1`) |
| End the current game | `ESC` |
| Start / continue | `SPACE` or `ENTER` |
| Choose speed (between games only) | `1` / `2` / `3` |

The `Q W E / A S D / Z X C` letters also work as an 8-way compass layout around `S`.

## High scores

The top 10 games are kept with their level and date, saved with Hollywood's `SavePrefs()` in the user's preferences location. Press `H` at any time to open the pop-up (the turn timer pauses while it is open). It also opens automatically when a game ends, and your latest score is highlighted. Click or press `H`, `ESC`, `SPACE` or `ENTER` to close it.

## Customising

Settings are at the top of `HollyBugz.hws`:

- `START_BUGS`, `BUGS_PER_LEVEL`, `MAX_TELEPORTS`
- `SLOW_MS`, `FAST_MS` (turn timers in milliseconds)
- `GRID` (board size) and `CELL` (pixels per square)

If you change `GRID` or `CELL`, also update the `@DISPLAY` line so that `Width = GRID × CELL + 200` and `Height = GRID × CELL`.

The sprites can be swapped for your own PNGs of any size (keep the file names, or edit the `@BRUSH` lines); they are scaled to `CELL` pixels at startup. Using 16×16 images with the default `CELL = 8` gives a clean 2:1 reduction.

## Notes

The window can be resized; the game scales to fit. Changes to the scoreboard file format or sprite names are not required for gameplay, so call Hollywood's `DeletePrefs()` (or delete the app's preferences folder) to reset the high scores.

## Building a Snap

1. In the Hollywood IDE, compile `HollyBugz.hws` for **Linux** (x86_64). Save the result as `dist/HollyBugz` (no extension) inside this folder, and make it executable (`chmod +x dist/HollyBugz`).
2. Install snapcraft: `sudo snap install snapcraft --classic`.
3. From this folder run `snapcraft pack` to build `hollybugz_1.1_amd64.snap`.
4. Test locally: `sudo snap install --dangerous hollybugz_1.1_amd64.snap`, then run `hollybugz`.
5. Publish: `snapcraft login`, `snapcraft register hollybugz`, `snapcraft upload --release=stable hollybugz_1.1_amd64.snap`.

The packaging files are `snap/snapcraft.yaml`, `snap/gui/hollybugz.desktop` and `snap/gui/hollybugz.png`. High scores are saved through `SavePrefs()`, which inside the snap lands in the snap's own per-user data folder, so no extra permissions are needed. If the game fails to start, check `ldd dist/HollyBugz` and add any missing libraries to `stage-packages`.
