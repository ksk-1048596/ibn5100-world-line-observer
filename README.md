English | [日本語](./README.ja.md)

# IBN5100 World Line Observer

> *"A volatile, non-interference world line observation terminal running on a 1975 IBN5100 Portable Computer."*

A lightweight, single-file PowerShell CLI toy/simulator inspired by **STEINS;GATE**.  
Designed with a retro green-phosphor terminal aesthetic, it simulates booting an IBN5100, loading `FG204_OBS.BAS` (authored by **DaSH**), and passively observing divergence shifts across Attractor Fields—without save files, achievement bloat, or persistent state.

Once you close the terminal, the 64KB volatile RAM is purged. Nothing remains—only what you observed.

---

## Preview

<!-- Replace with your own screenshots in an ./images/ folder -->
<!--
![Boot Sequence](./images/boot.png)
![Observation History](./images/history.png)
-->

```text
========================================
       WORLD LINE OBSERVATION
========================================

CURRENT WORLD LINE :
WORLD LINE Beta [ZERO: MISSING LINK]

DIVERGENCE : 1.129848
EVENT LOG  : THE WORLD LINE WHERE SHE COULD NOT BE SAVED.
OBSERVATION STATUS : MAJOR SHIFT DETECTED

[O] OBSERVE  [H] HISTORY  [Q] QUIT
```

---

## Features

- **1975 IBN5100 Boot & Shutdown Sequence**: Includes ASCII banner, 64KB RAM check, APL/BASIC ROM standby, external module loading (`FG204_OBS.BAS`), and volatile memory purging on exit.
- **Pure Non-Interference & Volatile Design**: No local database, no save files, no telemetry. Session history is held strictly in memory (`Queue<object>`, up to 1,000 observations) and wiped upon shutdown.
- **Multi-Title World Line Coverage**:
  - Standard Attractor Fields (**Alpha**, **Beta**, **Gamma**, and **Unknown** `4.xxxxxx`–`9.xxxxxx`)
  - Canonical Routes from **STEINS;GATE** & **STEINS;GATE 0** (including negative-divergence **Omega** field)
  - **Linear Bounded Phenogram** (*Observer Shift* viewpoint changes)
  - **My Darling's Embrace** (*Hiyoku Renri*, Delta field with an interactive ending)
  - **Steins Gate (`1.048596`)**: An elusive target with a dedicated ending sequence
- **World Line Shards**: Rare comedic moments, fan-favorite quotes, and ominous anomalies injected onto non-reserved Alpha/Beta divergences—keeping canonical divergence numbers untouched.
- **Zero Dependencies**: Pure ASCII PowerShell script. Download and run.

---

## Requirements

- **Windows** with Windows PowerShell 5.1 or PowerShell 7+
- **Windows Terminal** (recommended for crisp ANSI color rendering on a dark background)

---

## Quick Start

1. Clone this repository or download `IBN5100.ps1`:

```powershell
git clone [https://github.com/ksk-1048596/ibn5100-world-line-observer.git](https://github.com/ksk-1048596/ibn5100-world-line-observer.git)
cd ibn5100-world-line-observer
```

2. Run the script in PowerShell:

```powershell
powershell -ExecutionPolicy Bypass -File .\IBN5100.ps1
```

*(Or run `.\IBN5100.ps1` directly if your execution policy already allows local scripts.)*

### Optional: Double-Click Launcher (`.bat`)

Prefer launching with a double-click? Save the following 3 lines as `BOOT_IBN5100.bat` in the same folder as `IBN5100.ps1`:

```bat
@echo off
cd /d "%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0IBN5100.ps1"
```

> **Transparency Note:** `IBN5100.ps1` is a 100% offline, plain-text ASCII script—no network requests, no file writes, and no registry changes. Feel free to inspect the source before running.

---

## Controls

| Key | Action |
| :---: | :--- |
| `O` | Observe the next world line |
| `H` | Display color-coded observation history (current session, max 1,000 entries) |
| `Q` | Unmount module, purge volatile memory, and shut down |

---

## Disclaimer & License

This is an unofficial, non-commercial fan project inspired by **STEINS;GATE** (MAGES. / 5pb. / Nitroplus). All related characters, terminology, and world line concepts belong to their respective copyright holders.

Licensed under the [MIT License](./LICENSE).

---

*El Psy Kongroo.*
