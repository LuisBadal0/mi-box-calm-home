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
- Releases are batched. A PR that changes what users get adds a bullet under
  **Unreleased** in `CHANGELOG.md` and keeps the version.
- Release only when the owner asks: a release PR on `chore/release-x.y.z`,
  titled `Release x.y.z (vx.y.z)`, bumps the version files below and renames
  **Unreleased** to `[x.y.z] - YYYY-MM-DD`, with a new, empty **Unreleased**
  above it. The release itself is then published by hand (see "Version files").
- Never commit TV backups, ADB keys, signing keys or their passwords, device
  identifiers or logs from a real TV. `.gitignore` covers the usual paths.
- Tests and CI scenarios that use private TV data live outside this repository
  on purpose. Do not add them here.
- Hooks in `.claude/settings.json` (Claude Code) and `.codex/hooks.json`
  (Codex) run the same scripts in `.claude/hooks/`. Only `run-checks.sh` does
  something here: it runs `check-files.sh` before the agent stops with
  uncommitted changes or commits it hasn't pushed.
- Never force-push. The deny rules in `.claude/settings.json` stop Claude's
  usual ways of doing it, not every one, and Codex has no such rules.
- Keep real secrets outside the project folder. The deny rules in
  `.claude/settings.json` stop Claude's file tools and simple shell reads
  (`cat`, `head`, `tail`) of secret files, but a script or a search such as
  `grep -r` can still open them, and Codex has no such rules.

## Verification

- Before saying a change is done, use the `verify` skill
  (`.claude/skills/verify/SKILL.md`): run the checks, then check the change as
  a person setting up a TV would meet it. Report what you ran and what it
  showed in the PR's **Checks** section, including what was not verified.
- Never say a check passed without running it in this session and showing its
  output.
- For a bug, first reproduce it with a check that fails where one can be
  written here, then fix it and show the same check passing. Say plainly when a
  fix could only be confirmed on a physical TV and was not.
- Never skip a failing check, add sleeps, or retry until it passes. If you
  cannot find the cause, say so.
- A change never loosens its own checks: don't weaken, skip or delete a check,
  or change `check-files.sh`, CI, hooks or `REVIEW.md`, to make it pass. Changes
  to CI, hooks and `REVIEW.md` get their own PR. A new check for the change, such
  as one in `check-files.sh` that reproduces a bug, belongs in the same PR, and
  so do updates to checks for behaviour it changes on purpose; **Checks** says
  why each existing check changed.
- After three failed rounds of fixing the same problem, stop and ask the owner.
- Reviews follow `REVIEW.md`. Before opening a pull request that changes logic in
  code, CI, hooks or scripts, run `/code-review high` once, on the finished diff,
  plus `/security-review` when it touches the installer's ADB commands, signing or
  CI. Fix each finding, or say in **Checks** why it stays, then rerun the checks.
  Review again only when a fix changed the approach.
- Don't review documentation, text, version bumps or files copied unchanged from
  the project template. Say in **Checks** that the review was skipped, and why.

## Commands

| Task  | Command |
|-------|---------|
| Check | `bash .github/scripts/check-files.sh` (checksums, and PowerShell parsing when `pwsh` is installed) |
| Test the hooks | `bash .claude/hooks/test-hooks.sh` (after changing anything in `.claude/hooks/`) |
| Plan only, no TV changes (connects over ADB, so only when asked) | `pwsh -NoProfile -File .\Install-CalmHome-Unattended.ps1 -TvIp <ip> -PlanOnly` |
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
  other ADB command, unless you were asked to in this session. When asked, start
  with `-PlanOnly`: it changes no TV settings or apps, but it also connects over
  ADB.
- Say plainly what was not tried on a physical TV.
