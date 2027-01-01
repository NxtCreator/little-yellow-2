# Little Yellow

A small puzzle platformer about a yellow cube and two worlds. Press Shift and the level changes around you.

It's a fresh start for my old Little Yellow, first made in Python Arcade and now rebuilt in Godot with a new twist.

**Play it:** [https://mysticbot32.itch.io/little-yellow-2]

![Start screen](screenshots/start.png)

| World A | World B |
|---|---|
| ![World A](screenshots/world_a.png) | ![World B](screenshots/world_b.png) |

## How to play
Collect every key to wake the goal, then reach it.

| Key | Action |
|---|---|
| Left / Right | Move |
| Space | Jump, start, play again |
| Shift | Switch worlds |
| R | Restart the level |

In the browser, click the game first so it picks up your keyboard.

## Features
- Two worlds with their own tiles, keys and sky colours
- Hidden tiles that appear as you get close
- Faint ghost keys and goals showing what waits in the other world
- A switch that lifts you onto an incoming tile, or blocks if there's no room
- Five levels

## How it works
Each level is a text map in `main.gd`, one character per tile:

| Character | Meaning |
|---|---|
| `.` | Empty |
| `P` | Player start |
| `#` | Visible tile, both worlds |
| `h` | Hidden tile, both worlds |
| `1` / `2` | Visible tile, World A / World B |
| `a` / `b` | Hidden tile, World A / World B |
| `A` / `B` / `K` | Key in World A / World B / both |
| `X` / `Y` / `G` | Goal in World A / World B / both |

## Run it yourself
Clone the repo, open the folder in Godot 4 and press F5.
