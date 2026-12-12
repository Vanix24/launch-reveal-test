# Launcher prize roll

Start with the [local Studio setup](studio.md). The place must have zero place and universe IDs. Copy the files manually and save the local place.

| Source | Studio instance |
|---|---|
| `src/server/PrizeSession.luau` | ModuleScript `ServerScriptService.PrizeSession` |
| `src/server/Launcher.server.luau` | Script `ServerScriptService.Launcher` |
| `src/client/Launcher.client.luau` | LocalScript `StarterPlayer.StarterPlayerScripts.Launcher` |

In Play, walk to the stage and use **Launch**. The server records one token before the initiating player sees its name. The weighted table has 60 Copper, 30 Silver, and 10 Gold tickets. Tokens, cooldown, and the last accepted request belong to the current server and are held by user ID until that server ends. An immediate reconnect to that same server retains the operation and cooldown. The client never supplies a prize, quantity, target player, or position.

## Repeatable QA

- Copy `tests/PrizeSession.spec.luau` into a temporary server Script. Run Play and check Output for `PrizeSession PASS`. Remove the Script before saving. The test exhausts all tickets and covers boundaries, fake input, exact cooldown, cross-player independence, and replay after a same-user reconnect.
- Run **Server & Clients** with two players. From each client, walk to the stage and Launch. Observe each prize only in the initiating player's window. Launch again after two seconds. The other player's cooldown is independent.
- With a test client far from the launcher, try `game.ReplicatedStorage.LauncherReveal:FireServer(1)` in its Command Bar. No reveal or operation change should occur. At the stage, send `FireServer("1")`, `FireServer(1, "Gold Token")`, or a skipped operation number. The server should reject all three. Send the next correct operation, then the same operation and the following operation immediately. Only the first request should be accepted. Retry the old operation after the cooldown and verify no extra grant. Inspect `LastLaunchOperation` on the server.
- Leave one local client after a grant and add a replacement client while keeping the server running. A different Studio test identity starts at operation zero. A client reconnecting with the same user ID resumes at its last accepted operation, as covered by the session spec. Start a new server and confirm all operations start at zero.
- On a small phone preset, check the built-in touch prompt and the prize message at low graphics. No cinematic, flipbook, or custom touch target is used.

[Roblox client-server boundary guidance](https://create.roblox.com/docs/scripting/security/client-server-boundary)
