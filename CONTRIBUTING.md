# Contributing

## Set up

The checks need only bash and `sha256sum`; `pwsh` adds the PowerShell parse
check. Building the APK needs Java 17, Android SDK 34, `JAVA_HOME` and
`ANDROID_HOME`.

## Run

There is no local app to run: the installer only does something against a real
TV over ADB. `-PlanOnly` connects to the TV and saves its app inventory and
current settings under `tv-backup/`, without changing its settings or apps:

```powershell
pwsh -NoProfile -File .\Install-CalmHome-Unattended.ps1 -TvIp <ip> -PlanOnly
```

Building the APK: on Windows, `pwsh -NoProfile -File .\launcher\Build-Windows.ps1`
(Java 17, Android SDK 34, `JAVA_HOME`, `ANDROID_HOME`); on macOS/Linux,
`cd launcher && sh build.sh`. A rebuild gives a different checksum, so the
committed `calm-home.apk` is replaced only on purpose.

## Test

`bash .github/scripts/check-files.sh`, from the repository root. It checks that
every file listed in `SHA256SUMS.txt` matches its checksum, that
`calm-home.apk`'s checksum is the same in `SHA256SUMS.txt`, `BUILD-INFO.json`,
the installer and the setup guides, and that the PowerShell scripts parse (when
`pwsh` is installed). Run it before opening a pull request.

## Verify

Before opening a pull request, run the change as a user would and write what
you ran and saw in **Checks**. For agents this is the `verify` skill in
`.claude/skills/verify/`. Of the scripts in `.claude/hooks/`, only
`run-checks.sh` does something here: whenever the agent finishes with
uncommitted changes or commits it hasn't pushed, it runs `check-files.sh` and
sends the agent back to fix failures (CI checks what is pushed, once it has a
pull request). The setup script has nothing to do in this repository. Claude
Code runs them from `.claude/settings.json` and Codex from `.codex/hooks.json`.
Codex asks you to trust the project's hooks the first time, and again after they
change (`/hooks`). On Windows both run the scripts with Git Bash, which must be
installed. `bash .claude/hooks/test-hooks.sh` tests `run-checks.sh`. Reviews
follow [REVIEW.md](REVIEW.md); change it, CI or hooks in their own pull request.
A new check for a change goes in the same pull request as the change.

## Branches and pull requests

- Branch from `main`: `feature/<name>`, `fix/<name>`, `chore/<name>` or
  `docs/<name>`, lowercase and hyphenated. One focused change per branch.
- Open a pull request and fill in the template: **Changes**, **Checks** and
  **Version**. CI must pass. Pull requests are squash-merged and the branch is
  deleted.
- If users will notice the change, add a bullet under **Unreleased** in
  `CHANGELOG.md`, written for them, under **Added**, **Changed**, **Fixed** or
  **Removed**. Leave the version alone.

## The APK and its checksums

- `calm-home.apk` is committed on purpose: the installer and the setup prompts
  use this reviewed file, and a rebuild gives a different checksum (see
  `BUILD-INFO.json`'s `validation`). It is also attached to each release.
- `SHA256SUMS.txt` lists every distributed file. Any change to a listed file
  needs its new checksum there, after review.
- A new APK needs the same checksum in `SHA256SUMS.txt`, `BUILD-INFO.json`
  (`SHA256`), the installer's `$expectedHash` and any guide that quotes it. CI
  fails when they disagree.

## Versions and releases

The version lives in `launcher/AndroidManifest.xml` (`versionCode`,
`versionName`) and `BUILD-INFO.json`; a release updates both.

Releases are batched. When the owner decides to release, a separate pull
request on `chore/release-x.y.z`, titled `Release x.y.z (vx.y.z)`:

- picks MAJOR, MINOR or PATCH from everything under **Unreleased**;
- bumps the version in both files;
- renames **Unreleased** to `[x.y.z] - YYYY-MM-DD` and adds a new, empty
  **Unreleased** above it.

When it merges, the release is tagged `v<x.y.z>` and published by hand, with
`calm-home.apk` and `SHA256SUMS.txt` attached. Its notes are the version's
`CHANGELOG.md` section.

## What not to commit

Credentials, tokens, keys, `.env` files, account or device data, personal
screenshots, logs with personal data, and build output. Also TV backups
(`tv-backup/`), ADB keys, signing keys and their passwords, device
identifiers and logs from a real TV. `calm-home.apk` and `SHA256SUMS.txt` are
the reviewed, distributed files and are committed on purpose.

Keep real credentials outside the project folder. `.claude/settings.json`
denies Claude Code the obvious ways of reading secret files (its file tools and
commands like `cat`), but a script or a search can still open them, and Codex
has no such rules. On macOS, Linux and WSL2, Claude Code's sandbox can enforce
this for every command (`sandbox.filesystem.denyRead`); on native Windows it
doesn't run.
