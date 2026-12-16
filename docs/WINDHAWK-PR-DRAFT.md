Adds Psychon's Hyprland Windows, a keyboard-driven tiler for Windows. This is a separate Windhawk tool mod with per-monitor workspace groups, configurable eased tile motion, an adaptive grid and explicit window rules.

Provenance: this builds on MIT-licensed HawkTile; the single submitted source carries the complete upstream notice and link. The new name and ID distinguish this variant.

Catalog identity: the existing official mod at mods/hyprland-windows.wh.cpp belongs to HiWord9. This PR adds mods/psychons-hyprland-windows.wh.cpp and does not modify or replace HiWord9's mod.

Overlap: HiWord9's Hyprland Windows provides modifier-plus-mouse actions, window decoration controls and navigation of Windows virtual desktops. This implementation automatically arranges native windows and maintains keyboard-driven workspaces independently per monitor. MultiWM also tiles windows, but bases its layouts on Windows virtual desktops. Independent per-monitor workspace groups are a different model: switching one monitor does not change the workspace on another, at the cost of not using Windows' native virtual desktop integration. The mod also provides an overview and eased tile movement. It does not use or incorporate either catalog mod's source code.

Verification so far: the Windows x64 DLL builds, and standalone checks cover all easing curves, window rectangles, 60 grid cases, the workspace-last command, and exact/wildcard app rules. An earlier 0.1.0 preview with the old ID was enabled on the development PC. This does not establish a clean default-install test of the renamed 0.2.0 submission. Before submission, record live tests including startup, disable/re-enable, multiple monitors and 125%/150% DPI, and include a clean screenshot or GIF showing the mod. Do not mark the PR ready until these checks are complete.

<!-- ⚠️ Please keep the template below intact and fill in the relevant sections. Any additional content can be placed above the template. -->

## Changelog

If this pull request updates an existing mod, describe the changes inside the changelog markers. Don't include the version number:

<!-- changelog:start -->

* Changelog item 1...
* Changelog item 2...

<!-- changelog:end -->

## Mod authorship

If this pull request introduces a new mod, please complete the section below.

This mod was created by:

- - [ ] The submitter, without AI assistance
- - [ ] The submitter, with AI assistance
- - [ ] Claude
- - [x] ChatGPT
- - [ ] Gemini
- - [ ] Another AI (please specify):
- - [x] Other: this mod uses MIT-licensed HawkTile as its starting point.

Please select the options that best apply. Your selection does not affect the acceptance criteria, but it helps reviewers understand the context of the code and provide relevant feedback.
