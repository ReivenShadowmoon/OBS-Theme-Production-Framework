# OBS Theme Template v1.0.0 — cross-platform starter

License selections approved; owner rights clearance recorded; owner-reported runtime acceptance complete on all three targets. Gate 4 public release authorization granted December 19, 2026. See [licensing](../../LICENSING.md).

Extract to a permanent directory outside the repository. Back up OBS.

**Windows (PowerShell installer):** Double-click `Production/Install-Windows.bat` or run `powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File Production/Install-Windows.ps1` from the extracted folder. Enter the permanent extracted directory and a private output JSON path with an existing parent. Windows PowerShell 5.1 is sufficient; Python is not required. RemoteSigned applies to the launched process only; downloaded scripts may be blocked. Review the scripts and use Properties > Unblock on trusted files if necessary; do not override organizational policy. Optional parameters: `-ThemeRoot`, `-Output`, `-UrlsFile`, `-RequireUrls`. Default private URL file: `%LOCALAPPDATA%\OBS-Theme-Template\streamelements-urls.txt`. The installer does not verify package checksums automatically; use `Get-FileHash -Algorithm SHA256` to compare files against SHA256SUMS before running.

**Linux/macOS:** Install Python 3.9+ and run `python3 Production/prepare_collection.py --output /path/to/private-output.json`. The script prompts for target OS and permanent directory; optional flags `--platform`, `--theme-root`, `--urls-file`, `--require-urls` remain unchanged.

Never commit populated URLs or generated JSON. Use a private output path outside the repository. Import via Scene Collection > Import. Set canvas/output 2560x1440, 60 FPS separately. Configure all local devices before enabling audio. Windows/macOS audio candidates start muted. Disable duplicate global audio and avoid capture-card embedded audio duplication.

## Target-specific setup
- Linux: existing V4L2, PulseAudio and PipeWire application/screen capture baseline; verify installed plugins and select devices.
- Windows: DirectShow camera/capture card, WASAPI input/output and Game Capture. Desktop output captures more than application audio; use Application Audio Capture if appropriate and verify routing. Select game/window and devices.
- macOS: AV capture, CoreAudio input and ScreenCaptureKit screen/audio sources. Grant screen recording, camera and microphone permissions as applicable. Select capture target and audio mode. Verify source availability on installed OBS/macOS versions; if missing, replace the source in its shared assembly with a supported native source, preserve transforms and references, and retest.

Linux and macOS R04 collections passed all 17 owner-reported runtime tests on their reported environments. Windows R06 passed all 17 owner-reported runtime tests and 64 installer regression checks. See [validation](../../VALIDATION-R07.md). Do not treat generated JSON as proof of compatibility.

Widget dimensions: general 800x400, cheer 600x300, raid 800x400, chat 520x1080, activity 400x200 each. General alerts exclude cheers/raids. Sweep switch 1000 ms; Fade fallback 300 ms. Countdown five minutes. Just Chatting locked 1920x1080 at (40,180). Verify possible simultaneous alert overlap and activity bounds extending 49 px below canvas.

Complete all applicable core runtime tests separately on each target, including restart, recording, audio duplication, transitions and widgets. Record OS/OBS version, devices, tester and evidence.

R06 Windows prompts include example paths. The theme root must contain `OBS_Theme_Template.windows.template.json`. Errors identify the stage and safe diagnostic hints (line number or recognized widget key), not private URL values. R06 native regression passed. See [Windows troubleshooting](../../docs/Windows-Troubleshooting.md) for execution restrictions.
