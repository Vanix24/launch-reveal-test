# Manual Studio workflow

1. Create a new standalone Baseplate in Studio. Delete its Baseplate and SpawnLocation. Save to disk using **Save to File** as `local/Launch & Reveal Lite.rbxlx`.
2. Confirm the local filename. In the Command Bar run `print(game.PlaceId, game.GameId, game:GetService("RunService"):IsStudio())`. Expect `0`, `0`, and `true`. Stop before editing any place with a nonzero ID.
3. In Explorer, add a Script named `Greybox` in `ServerScriptService`. Paste `src/server/Greybox.server.luau` as its entire source and save locally.
4. From Test, start **Test** for one player. Confirm the character spawns on the neutral pad and can move across the floor to the stage marker. Check that Workspace has one `LaunchRevealGreybox` folder with three parts. Stop and inspect Output.
5. Select **Server & Clients** in the Test toolbar, set two clients, and start. Confirm each player has a character on the same server and sees the same three parts. Check the server and both client Output views, then stop the test.
6. Use a small-phone Device Emulator preset. At low graphics, check rendering, movement, and camera. Record frame timing and Output. Emulator measurements reflect the host.

The grey-box is recreated each session. The stage marker has no input, reward, animation, or network behavior. [Roblox Studio testing modes](https://create.roblox.com/docs/studio/testing-modes)
