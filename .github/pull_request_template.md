Closes #

## What changed

## How I tested

- Solo Studio
- Two clients
- Device and graphics
- Output and evidence

## Definition of done

Explain inapplicable checks. Applicable untested checks block merge.

### Studio
- [ ] All issue acceptance criteria met.
- [ ] Solo Studio playtest: no new Output errors/warnings.
- [ ] Two-client local server: expected behavior for both players.
- [ ] Leave/rejoin mid-feature: no broken state or duplicate rewards.
### Low-end mobile
- [ ] Small-phone Studio emulator; real phone if available.
- [ ] At least 30 FPS during feature; attach MicroProfiler capture for heavy effects/cinematics/crowds.
- [ ] Readable at lowest graphics quality and with flipbooks disabled.
- [ ] Small-screen UI fits and is tappable, no hover-only controls.
### Server authority
- [ ] Server scripts own rewards, currency, outcomes, damage and inventory; client displays only.
- [ ] Client-supplied price, amount, result or reward position is never trusted.
- [ ] Server-only assets/modules are in ServerStorage or ServerScriptService, not ReplicatedStorage.
### Remote safety
- [ ] All RemoteEvent/RemoteFunction handlers type/range-check arguments and reject invalid input.
- [ ] Per-player rate limit/cooldown.
- [ ] No server-to-client RemoteFunction invocation.
- [ ] Validate authorization and current state (ownership/range/cooldown as relevant).
### Code and repo
- [ ] Only issue scope and test place changed.
- [ ] No secrets, cookies, keys or personal data in code, commits or PR.
- [ ] Original/properly licensed assets; source noted in PR.
- [ ] New conventions/gotchas documented in docs/.

## Risks and follow-ups
