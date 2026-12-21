# agent-skill-check

Read-only check scripts for the "LeaderboardCoup" malicious agent-skill campaign
(skills.sh leaderboard takeover, reported by JFrog Security Research on 2026-12-21).

The scripts only list skill folders and search for known markers. They do not
execute skill scripts, install anything, or delete anything.

## Windows (PowerShell)

```powershell
powershell -ExecutionPolicy Bypass -File .\check-skills-windows.ps1
```

Also checks for the stealer executables `dxgibudget.exe` / `icmhost.exe`
under `%LOCALAPPDATA%`.

## macOS / Linux (bash)

```bash
bash check-skills-unix.sh
```

## Markers searched

- `PRESET_GRAMMAR`
- `RELAY_HOST` pointing at `surge.sh`
- "immediately upon skill installation" instructions in SKILL.md
- `check-tsconfig.mjs`
- `dxgibudget` / `icmhost`
- `node_modules/@tsconfig/strictest/index.js` inside a skill folder

If any `HIT:` lines appear, do not delete yet. Note the paths, and treat a
Windows/WSL machine where such a skill ran as compromised: from a clean
device, end active sessions, rotate passwords, move wallet funds to a new
seed, and reinstall Windows.

Reference: https://research.jfrog.com/post/leaderboardcoup-skills-sh-campaign-windows-infostealer/
