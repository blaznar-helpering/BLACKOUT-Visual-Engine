-- LocalScript for a Roblox Studio experience you own or are authorized to edit.
-- B starts the client-only underground scene; Escape restores the original camera.
local Players=game:GetService("Players")
local ReplicatedStorage=game:GetService("ReplicatedStorage")
local UserInputService=game:GetService("UserInputService")
local player=Players.LocalPlayer
local shared=ReplicatedStorage:WaitForChild("BlackoutShared")
local Config=require(shared:WaitForChild("Config"))
local MapGenerator=require(shared:WaitForChild("MapGenerator"))
local MonsterFactory=require(shared:WaitForChild("MonsterFactory"))
local Audio=require(shared:WaitForChild("AudioController"))
local Cinematic=require(shared:WaitForChild("CinematicController"))
local controller=Cinematic.new(player,Config)
local activeFolder,music,busy
local function rootPart()
 local character=player.Character or player.CharacterAdded:Wait()
 return character:WaitForChild("HumanoidRootPart",10)
end
local function cleanup()
 controller:Stop(); Audio.Stop(music); music=nil
 if activeFolder then activeFolder:Destroy(); activeFolder=nil end
 busy=false
end
local function runScene()
 if busy then return end
 local root=rootPart(); if not root then warn("[BLACKOUT] Character root unavailable"); return end
 busy=true
 local ok,err=pcall(function()
  activeFolder=Instance.new("Folder"); activeFolder.Name="BLACKOUT_LocalVisuals"; activeFolder.Parent=workspace
  -- 5,000 studs below the current player. Character position and Humanoid are not changed.
  local stage=root.Position+Vector3.new(0,-Config.UndergroundDepth,0)
  MapGenerator.Generate(activeFolder,CFrame.new(stage),Config.Map,Config.MapSeed)
  local monster=MonsterFactory.CreateColossus(activeFolder,stage+Vector3.new(0,4,-35))
  controller:Start(stage,monster.PrimaryPart.Position+Vector3.new(0,30,0))
  music=Audio.Play(activeFolder,Config.Audio.Music,"BLACKOUT_Music",.55,true)
  Audio.Play(activeFolder,Config.Audio.Ambient,"BLACKOUT_Ambience",.5,true)
  Audio.Play(activeFolder,Config.Audio.Effects.MonsterReveal,"MonsterReveal",.85,false)
  for _,line in ipairs(Config.Audio.VoiceLines) do
   controller:ShowDialogue(line.Character,line.Text,4)
   Audio.PlayVoiceLine(activeFolder,line)
   task.wait(4)
  end
  task.wait(Config.SceneDuration)
 end)
 if not ok then warn("[BLACKOUT] Scene error: "..tostring(err)) end
 cleanup()
end
UserInputService.InputBegan:Connect(function(input,processed)
 if processed then return end
 if input.KeyCode==Config.SceneKey then task.spawn(runScene)
 elseif input.KeyCode==Config.StopKey and busy then cleanup() end
end)
player.CharacterAdded:Connect(function() if busy then cleanup() end end)
print("[BLACKOUT] Visual Engine ready. Press B to start; Escape to stop.")
