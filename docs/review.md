# Issue and review workflow

1. Dante applies `ready` to one issue at a time. One assigned writer applies `in-progress` and uses one branch and one PR per issue.
2. Open the PR with `Closes #<issue>`, Studio evidence, and reasons for inapplicable checks. Apply `in-review`. An applicable untested check blocks merge. Use `blocked` and document the gap if it prevents completion.
3. Claude independently reviews the latest PR revision read-only. Claude records **APPROVE** or **CHANGES REQUESTED**, with failing lines and evidence as applicable. Use `changes-requested` while the writer addresses findings.
4. Dante playtests and is the only merger. After each merge, Claude records handoff problems. At the Friday retro, review them, agree on process fixes, and have Dante select the next issue to mark ready.

## Server authority

The server owns outcomes, session rewards, currency, damage, and inventory. The client presents server-recorded outcomes. Future server handlers validate input type and range, authorization, current state, and per-player cooldowns. Keep server-only assets and modules in ServerStorage or ServerScriptService. This issue adds no remotes or reward logic.
