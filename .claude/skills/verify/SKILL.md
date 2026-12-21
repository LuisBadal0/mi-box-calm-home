---
name: verify
description: Check a Calm Home change the way a person setting up a TV would meet it, then report the evidence. Use before saying a change is done, before committing, and when asked to verify, test or try a change.
---

# Verify a change

Passing the checks is not enough. Check the change the way a person setting up
a TV would meet it, and report what you saw.

## 1. Fast checks

`bash .github/scripts/check-files.sh`. Run it first; fix failures before going
further.

## 2. Start the project

There is no local app to start; the installer needs a real TV over ADB. Never
run it, or any ADB command, unless the owner asked for it in this session; then
start with `-PlanOnly`:

```powershell
pwsh -NoProfile -File .\Install-CalmHome-Unattended.ps1 -TvIp <ip> -PlanOnly
```

`-PlanOnly` prints the plan without changing the TV.

## 3. Use the change

List the main user flows as "do this → expect that", so they double as the
grading rubric:

- A changed guide → every command and parameter it quotes exists in
  `Install-CalmHome-Unattended.ps1` (read its `param` block) and its links
  work.
- A changed installer → `check-files.sh` parses it, and `-PlanOnly` (only when
  the owner asked) shows the expected plan.
- A new APK → its checksum matches in all the places `check-files.sh` compares.

Exercise the flows the change touches, plus one neighbouring flow it could
break. Say plainly what was not tried on a physical TV.

## 4. Report

- What you ran and what each step showed (output, screenshots, logs with
  personal data removed).
- What you could not verify, and why.
- Put the same summary in the PR's **Checks** section.

## Rules

- Never skip a failing or flaky test, add sleeps, or retry until it passes.
  Find the cause; if you cannot, say so and leave the test failing.
- Do not weaken, skip or delete a check, or change `check-files.sh`, CI, hooks
  or `REVIEW.md`, to make a change pass. A new check for the change, and updates
  to checks for behaviour it changes on purpose, go in the same PR; say in
  **Checks** why each existing check changed.
- After three failed rounds of fixing, stop and ask the owner.
