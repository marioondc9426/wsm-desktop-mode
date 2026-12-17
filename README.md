# wsm-desktop-mode

Boot the macOS VM that [WSM](https://github.com/mxhm11cr/WSM) already set up as a full desktop, instead of per-app windows.

WSM runs QEMU with `REIMS_VGPU_WINDOW=0`, which turns off the display window that reims-vgpu has built in. This script takes the command from `wsm vm-cmd` and starts it with that window on.

## Usage

1. Set up WSM normally and make sure macOS works.
2. Shut down the VM and quit WSM (`wsmd` moves VM windows off screen while it runs).
3. Run:

```powershell
pwsh -File .\macos.ps1
```

- Click the window to capture input, `Ctrl+Alt+Win` to release it.
- `-Gtk` uses QEMU's GTK window instead. `-Res 1280x720` changes the starting resolution.
- Shut down from the Apple menu.

## Notes

- Never run two QEMUs on the same disk. The script refuses if one is already running.
- Back up your VM disk first.
- Tested on one machine only (Windows 11, Ryzen 5 5600, RTX 3050).
- This repo has no macOS, no images and no Apple files, just the launcher. Not affiliated with WSM or Apple.
