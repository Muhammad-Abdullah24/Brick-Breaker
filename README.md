# 🧱 Brick Breaker Game in Assembly Language

## 📌 Overview
This is a classic **Brick Breaker (Breakout-inspired)** game implemented entirely in **x86 Assembly Language** using **MASM** and the **Irvine32** library.  
Developed as a university project, the game features a paddle, bouncing ball physics, multi-colored bricks with scoring, multiple difficulty levels, persistent high scores, and rich ASCII-art menus.

**Developed by:**
- **Muhammad Usman Shaukat** (23I-3016)
- **Mohammad Shahzaib** (23I-3087)

---

## ✨ Features

### 🎮 Core Gameplay
- Paddle movement using:
  - **A** → Move Left  
  - **D** → Move Right
- Realistic ball physics with:
  - Boundary collision
  - Paddle collision detection
- **9 bricks** arranged in **3 rows**, each with different colors and point values:
  - 🔴 **Top Row (Red)** – 15 points  
  - 🟢 **Middle Row (Green)** – 10 points  
  - 🔵 **Bottom Row (Blue)** – 5 points
- **Special Level 3 mechanic**:
  - Center brick triggers **chain destruction**
- **3 lives**, displayed as ASCII hearts ❤️
- Progressive difficulty:
  - Faster ball speed
  - Shorter paddle per level

---

### 🖥️ User Interface
- Rich **ASCII-art screens**, including:
  - Welcome Screen
  - Main Menu
  - Instructions
  - Credits
  - Leaderboard
  - Pause Screen
  - Game Over Screen
- In-game HUD displaying:
  - **Score**
  - **Lives**
  - **Level**
- Pause / Resume functionality
- Background music using **Windows WAV files**

---

### 🏆 High Score System
- Stores up to **10 players**
- Tracks:
  - Player Name
  - Score
  - Level Reached
- Persistent storage:
  - `data.txt`
  - `scores.txt`
  - `level.txt`
- Uses **Bubble Sort** for descending order

---

### 🛠️ Debug Support
- Optional real-time debug display:
  - Ball position
  - Paddle position
  - Brick health
  - Current level

---

## 🎹 Controls

| Key        | Action                               |
|-----------|--------------------------------------|
| **A**     | Move paddle left                     |
| **D**     | Move paddle right                    |
| **P**     | Pause game                           |
| **R**     | Resume game                          |
| **B**     | Back to menu (from instructions)     |
| **Enter** | Select menu option                   |
| Any key   | Exit from Game Over / Credits        |

---

## ⚙️ Requirements
- **Windows OS**
- **MASM (Microsoft Macro Assembler)**
- **Irvine32 Library**
  - `Irvine32.inc`
  - `Irvine32.lib`
- **Winmm.lib** (for audio)
- Visual Studio **OR** MASM command-line environment

---

## 📁 File structure
- **project.asm**      - Main source code
- **data.txt**         - Player names
