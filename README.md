# omarchy-screenshot

Minimalist screenshot bar widget for [Omarchy](https://omarchy.org) (`omarchy-shell`).

## Features
- **Left click**: Take an interactive screenshot (`omarchy-capture-screenshot`).
- **Right click**: Compact popup menu with quick capture modes:
  - Region (`omarchy-capture-screenshot region`)
  - Window (`omarchy-capture-screenshot windows`)
  - Fullscreen (`omarchy-capture-screenshot fullscreen`)
  - Copy text / OCR (`omarchy-capture-text`)
- Follows the active Omarchy theme and language (`en`, `nl`) live.
- Zero idle timers or background processes.

## Install

```bash
omarchy plugin add https://github.com/AlexBongers/omarchy-screenshot.git --enable
omarchy bar put exl999.screenshot --section right
```
