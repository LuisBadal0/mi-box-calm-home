# Agent instructions

This repository holds Calm Home, a minimal home screen for the Xiaomi Mi Box
(MIBOX4, Android 9), and a PowerShell installer that sets it up over ADB.

## Setting up a TV

If you were asked to set up or undo Calm Home on a TV, follow `README.md`,
`AUTOMATIC-SETUP.md` (or `REPLICATE-PROMPT.md` for step-by-step approval) and
`Install-CalmHome-Unattended.ps1`. Use only the included `calm-home.apk` and
stop if its SHA-256 differs from `BUILD-INFO.json` and the installer. Never
substitute another APK, bypass Android's debugging authorization, or widen the
documented scope. Backups and each run's `UNDO.md` are written to `tv-backup/`,
which stays out of git.

The rest of this file is for changing the repository.

## Workflow

- Never commit to `main`. Branch from `main` as `feature/`, `fix/`, `chore/` or
  `docs/` plus a lowercase, hyphenated name. Keep one focused change per branch.
- Open a pull request using the template (Changes, Checks, Version). Merge only
  when the owner asks; merges are squash merges.
- Never commit TV backups, ADB keys, signing keys or their passwords, device
  identifiers or logs from a real TV. `.gitignore` covers the usual paths.
- Tests and CI scenarios that use private TV data live outside this repository
  on purpose. Do not add them here.
- Hooks in `.claude/settings.json` (Claude Code) and `.codex/hooks.json`
  (Codex) run the same scripts in `.claude/hooks/`. Only the check before the
  agent stops does something here: it runs `check-files.sh`.

## Commands

| Task  | Command |
|-------|---------|
| Check | `bash .github/scripts/check-files.sh` (checksums, and PowerShell parsing when `pwsh` is installed) |
| Plan only, no TV changes | `pwsh -NoProfile -File .\Install-CalmHome-Unattended.ps1 -TvIp <ip> -PlanOnly` |
| Build (Windows) | `pwsh -NoProfile -File .\launcher\Build-Windows.ps1` (Java 17, Android SDK 34, `JAVA_HOME`, `ANDROID_HOME`) |
| Build (macOS/Linux) | `cd launcher && sh build.sh` |

## The APK and its checksum

- `calm-home.apk` is committed on purpose: the installer and the setup prompts
  use this reviewed file, and a rebuild gives a different checksum (see
  `BUILD-INFO.json`'s `validation`). It is also attached to each release.
- `SHA256SUMS.txt` lists every distributed file. Any change to a listed file
  needs its new checksum there, after review.
- A new APK needs the same checksum in `SHA256SUMS.txt`, `BUILD-INFO.json`
  (`SHA256`), the installer's `$expectedHash` and any guide that quotes it. CI
  fails when they disagree.

## Version files

- App version: `launcher/AndroidManifest.xml` (`versionCode`, `versionName`)
  and `BUILD-INFO.json`.
- Releases are tagged `v<x.y.z>` and made by hand with `calm-home.apk` and
  `SHA256SUMS.txt` attached. `CHANGELOG.md` is the release notes.

## Project rules

- While changing the repository, never run the installer against a TV, or any
  other ADB command, unless you were asked to in this session. Use `-PlanOnly`
  to inspect.
- Say plainly what was not tried on a physical TV.
