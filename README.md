# BLACKOUT Visual Engine

A client-side Roblox Studio cinematic prototype for the BLACKOUT universe. It creates a visual set approximately **5,000 studs below the local character**, switches the local camera to that set, and restores the camera when the scene ends.

> This is a Studio project for an experience you own or are authorized to edit. It is not an executor script and is not intended to inject into, alter, or bypass another creator's experience. Client-created visuals are visible only to the local player. The character itself is not moved or anchored.

## Starter features

- Local procedural set generation with Facility, Cave, Ocean, and RuinedCity palettes.
- A modular placeholder Colossus creature.
- Scriptable cinematic camera with camera-state restoration.
- Dialogue captions.
- Music, ambience, sound-effect, and voice-line playback hooks.
- Configurable underground depth (default: 5,000 studs).
- Escape cleanup and character-respawn cleanup.

## Install with Roblox Studio

This repository uses Rojo project mapping.

1. Install Rojo and open this repository as a project.
2. Run `rojo serve` from the repository directory.
3. In Roblox Studio, connect the Rojo plugin to the local server.
4. Sync into a new test place you own.
5. Confirm ReplicatedStorage/BlackoutShared and StarterPlayer/StarterPlayerScripts/BlackoutClient exist.
6. Press Play, then use the on-screen **WATCH BLACKOUT** button or press **B** to start. Use **STOP** or **Escape** to stop.

You can also create the folders and ModuleScripts manually by copying each file into its matching Roblox Studio location.

## Add music, sound effects, and voice lines

No copied or unlicensed audio is included. Upload audio you created or have permission to use to Roblox, then paste each returned asset ID into src/shared/Config.lua using this format: `rbxassetid://1234567890`.

- Audio.Music: score.
- Audio.Ambient: facility ambience.
- Audio.Effects.MonsterReveal, Roar, Footstep, and Impact: sound effects.
- Audio.VoiceLines: ordered dialogue entries with Character, Text, and SoundId.

Example voice-line entry (replace with your own uploaded recording):

```lua
{ Character = "Researcher", Text = "Containment has failed.", SoundId = "rbxassetid://1234567890" }
```

Roblox controls audio permissions, moderation, and availability. Assets not permitted for the experience may not play.

## Safety and technical notes

- The underground stage is created by a LocalScript, so it does not replicate to other players or modify the server's map.
- The LocalScript does not move, anchor, or change the Humanoid. The character stays wherever normal gameplay leaves it; the camera looks at the local stage.
- 5,000 studs is a configurable target, not a universal guarantee. Experiences have different map heights, streaming settings, and world layouts. Test in your own place.
- Generated parts are anchored and non-colliding. No terrain edits, RemoteEvents, server scripts, executor APIs, or third-party game modifications are used.
- This is a starter prototype and still needs Studio playtests.

## Current limitations

The Colossus is a blockout model, not the final detailed creature. Procedural maps are modular starter layouts rather than fully authored levels. The audio hooks are ready, but actual music, effects, and voice recordings must be supplied by the project owner.

## Controls

- **B**: start cinematic.
- **Escape**: stop and restore camera.
