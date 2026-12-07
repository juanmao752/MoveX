<p align="right">
  English | <a href="README.zh-CN.md">简体中文</a>
</p>

<p align="center">
  <img src="assets/logos/preview-a.png" width="112" alt="MoveX app icon" />
</p>

<h1 align="center">MoveX</h1>

<p align="center"><strong>Press ⌘X to cut files in macOS Finder, then ⌘V to move them to a new location.</strong></p>

<p align="center">
  <a href="https://github.com/juanmao752/MoveX/raw/refs/heads/downloads/MoveX-1.1.0-Universal.dmg">Download MoveX v1.1.0</a>
  · <a href="README.zh-CN.md">简体中文</a>
  · <a href="LICENSE">MIT License</a>
</p>

<p align="center">macOS 13 or later · Apple silicon &amp; Intel Macs · English &amp; 简体中文 UI</p>

## How It Works

| Action | Result |
| --- | --- |
| Select files or folders in Finder / Desktop and press <kbd>⌘</kbd><kbd>X</kbd> | Marks items as pending move. Original files remain untouched until pasted. |
| Open the destination folder and press <kbd>⌘</kbd><kbd>V</kbd> | Runs Finder's native **Move Item Here** (<kbd>⌥</kbd><kbd>⌘</kbd><kbd>V</kbd>). |
| Press <kbd>Esc</kbd> in Finder or choose **Cancel Pending Cut** from the menu bar | Clears the pending move state (Esc cancel can be toggled in the menu bar). |

Copying anything else or changing the clipboard automatically cancels the pending move. Inside Finder text fields (renaming files, search bar, Go-to-Folder), `⌘X` and `⌘V` continue to work normally for text editing. From the menu bar, you can pause MoveX, switch icon styles, switch UI language (Auto / English / 简体中文), toggle sound feedback, or enable Launch at Login.

## Installation

1. Download [MoveX-1.1.0-Universal.dmg](https://github.com/juanmao752/MoveX/raw/refs/heads/downloads/MoveX-1.1.0-Universal.dmg) and drag `MoveX.app` into **Applications**.
2. On first launch, macOS may warn that the app cannot be verified. This open-source build is ad-hoc signed and not notarized with Apple. If you trust the download source, try opening it once, then go to **System Settings → Privacy & Security** and click **Open Anyway**. ([Apple support guide](https://support.apple.com/en-us/102445))
3. Follow the prompt to enable **MoveX** under **System Settings → Privacy & Security → Accessibility** so it can detect `⌘X` / `⌘V` in Finder and distinguish file selection from text input.

## Build from Source

Requires macOS and Xcode Command Line Tools with the Swift compiler. Run from the repository root:

```bash
./scripts/build.sh       # dist/MoveX.app
./scripts/build-dmg.sh   # dist/MoveX-1.1.0-Universal.dmg
```

## Credits & License

MoveX is written from scratch in Swift using public macOS APIs, inspired by Sindre Sorhus's [Command X](https://sindresorhus.com/command-x). Released under the [MIT License](LICENSE).
