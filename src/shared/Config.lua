local Config = {}
Config.UndergroundDepth = 5000
Config.SceneKey = Enum.KeyCode.B
Config.StopKey = Enum.KeyCode.Escape
Config.SceneDuration = 45
Config.MapSeed = 271828
Config.Audio = {
 Music = "", Ambient = "",
 Effects = {MonsterReveal="", Footstep="", Roar="", Impact=""},
 VoiceLines = {
  -- {Character="Researcher", Text="Containment has failed.", SoundId="rbxassetid://YOUR_UPLOADED_VOICE_ID"}
 }
}
Config.Map = {Preset="Facility", Width=420, Length=420, WallHeight=90}
Config.Camera = {IntroOffset=Vector3.new(0,46,150), FocusOffset=Vector3.new(0,26,95), FieldOfView=55}
return Config