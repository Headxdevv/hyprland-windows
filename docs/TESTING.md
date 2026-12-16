# Desktop smoke checklist

Run `pwsh -File .\tools\build.ps1` first. The command builds and tests without switching the installed mod.

Test the mod alone after disabling other tilers:

1. Tile two Notepad windows, swap directions, and close one. Check that the last easing frame lands exactly and that a quick second swap does not cause a jump back.
2. Enable Smart Gaps. Confirm the outer gaps are present with two windows and disappear with one. Repeat with Windows animations disabled.
3. Select Grid. Try five windows on wide and portrait monitors; check that each tile is on the correct monitor and does not overlap another tile.
4. Add a `workspace last` binding. Switch 1 → 3, return to 1, and repeat on the other monitor.
5. Check the four default ignored apps, then add a narrow wildcard rule, save, and verify an already-open matching window exits tiling. Try ordinary app windows and explicitly elevated ones separately.
6. Disable the mod while two workspaces contain windows. All hidden windows must come back. If anything behaves unexpectedly, disable this mod and re-enable the previous one.

Mouse mode: enable it, then use a managed test window for each gesture. A short click without a drag must not float a tile. Verify moves across monitors, resizing from all four corners, no action in ignored apps, normal mouse clicks, and no movement after releasing the button. Leave closing off for the first check; if enabled, use a throwaway unsaved Notepad document and confirm it asks to save. Disable the option and retest ordinary clicks. Avoid running two mods that claim the same Win+mouse gestures.

A linked test DLL and passing pure logic tests do not establish that the mod is active or that the animations were visually verified on this PC.
