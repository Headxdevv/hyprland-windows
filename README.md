# Psychon's Hyprland Windows

**A Hyprland-inspired tiling window manager for Windows, by HeadX / Psychon Studios.**

Psychon's Hyprland Windows is an independent Windhawk mod, not an official Hyprland build or a Wayland compositor. It arranges native Windows apps and keeps virtual workspaces per monitor.

## What you get

- Dwindle, master-stack, columns, rows, monocle, and an adaptive grid.
- Smooth movement and resizing with three easing curves, adjustable duration, and a system reduced-motion fallback.
- Nine workspaces per monitor, a workspace overview, focus borders, adjustable gaps and optional smart gaps.
- Exact and wildcard app rules. By default, ChatGPT, Claude, Obsidian, and Antigravity are ignored.
- A `workspace last` command for jumping back to the last workspace on the focused monitor.

### Mouse mode (optional)

In **Settings → Mouse gestures**, turn on **Win + mouse on managed windows**. This affects only visible windows managed by the tiler, not ignored apps or ordinary clicks.

| Gesture | Action |
| --- | --- |
| Win + left drag | Move; a tiled window becomes floating after the pointer moves |
| Win + right drag | Resize from the nearest corner; a tiled window becomes floating |
| Win + middle click | Maximize or restore |
| Win + Shift + middle click | Ask the app to close, only if separately enabled |

Use **Alt + T** to tile a manually floated window again. Native **Win + Tab** and title bars are left unchanged.

## Install

1. Install [Windhawk](https://windhawk.net/). This project targets Windows 11 x64 and was built with Windhawk 1.7.3's toolchain.
2. Disable earlier previews of this mod, HawkTile, and any other automatic window tiler before enabling this mod.
3. In Windhawk, create a new mod, replace the template with [`psychons-hyprland-windows.wh.cpp`](psychons-hyprland-windows.wh.cpp), and choose **Compile Mod**. The separate `psychons-hyprland-windows` ID keeps the old mod intact.
4. Open the mod's settings to configure animations, layouts, and app rules.

| Shortcut | Action |
| --- | --- |
| Alt + Arrow | Focus a neighbor |
| Alt + Shift + Arrow | Swap windows |
| Alt + 1–9 | Switch workspace |
| Alt + Shift + 1–9 | Move the active window to a workspace |
| Alt + L | Cycle layout |
| Alt + T | Toggle floating |
| Hold left Alt | Open the workspace overview |
| Alt + Shift + P | Pause or resume tiling |

The `workspace last` command is intentionally unbound. Add your preferred shortcut in **Settings → Binds**. The default motion is 180 ms; use **Animations → Disable tile animations** for instantaneous tiling.

### Window rules

Exact process example: `process:antigravity.exe`. Exact class example: `class:#32770`. A `title:` rule matches a title fragment. Explicit `processglob:`, `classglob:`, and `titleglob:` forms match the whole field with `*` (any run) and `?` (one character), case-insensitively. For example, `titleglob:*picture-in-picture*`. An ignore rule removes a window from tiling and workspace management; a float rule only removes it from the tiled layout.

## Build and test

On the target PC with Windhawk and Python 3 installed:

```powershell
pwsh -File .\tools\build.ps1
```

This compiles a test DLL and runs native regression tests for tile geometry, easing, app rules, and command parsing. It does not activate or install the mod. Use Windhawk's own **Compile Mod** button for installation. See [the manual checklist](docs/TESTING.md) for what still needs a desktop test.

## Scope

This preview does not implement compositor-level blur, transparent workspace crossfades, or Wayland features. Windows-managed and higher-privilege windows can restrict movement. The adaptive grid uses equal-size slots, so split resizing is available in the existing split layouts instead of the grid.

Maintained by **HeadX / Psychon Studios**. [License](LICENSE).
