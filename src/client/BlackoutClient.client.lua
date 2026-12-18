-- LocalScript for a Roblox Studio experience you own or are authorized to edit.
-- B starts the client-only underground scene; Escape or the on-screen STOP button restores the camera.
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
local activeFolder,music,busy,sceneToken
sceneToken=0

local function rootPart()
 local character=player.Character or player.CharacterAdded:Wait()
 return character:WaitForChild("HumanoidRootPart",10)
end

local function cleanup()
 sceneToken+=1
 controller:Stop()
 Audio.Stop(music)
 music=nil
 if activeFolder then activeFolder:Destroy(); activeFolder=nil end
 busy=false
end

local function runScene()
 if busy then return end
 local root=rootPart()
 if not root then warn("[BLACKOUT] Character root unavailable"); return end
 busy=true
 sceneToken+=1
 local myToken=sceneToken
 local ok,err=pcall(function()
  activeFolder=Instance.new("Folder")
  activeFolder.Name="BLACKOUT_LocalVisuals"
  activeFolder.Parent=workspace
  -- 5,000 studs below the current player. Character position and Humanoid are not changed.
  local stage=root.Position+Vector3.new(0,-Config.UndergroundDepth,0)
  MapGenerator.Generate(activeFolder,CFrame.new(stage),Config.Map,Config.MapSeed)
  local monster=MonsterFactory.CreateColossus(activeFolder,stage+Vector3.new(0,4,-35))
  controller:Start(stage,monster.PrimaryPart.Position+Vector3.new(0,30,0))
  music=Audio.Play(activeFolder,Config.Audio.Music,"BLACKOUT_Music",.55,true)
  Audio.Play(activeFolder,Config.Audio.Ambient,"BLACKOUT_Ambience",.5,true)
  Audio.Play(activeFolder,Config.Audio.Effects.MonsterReveal,"MonsterReveal",.85,false)
  task.wait(2)
  if myToken~=sceneToken then return end
  Audio.Play(activeFolder,Config.Audio.Effects.Roar,"MonsterRoar",1,false)
  task.wait(2)
  if myToken~=sceneToken then return end
  Audio.Play(activeFolder,Config.Audio.Effects.Footstep,"MonsterFootstep",.9,false)
  task.wait(2)
  if myToken~=sceneToken then return end
  Audio.Play(activeFolder,Config.Audio.Effects.Impact,"MonsterImpact",1,false)
  for _,line in ipairs(Config.Audio.VoiceLines) do
   if myToken~=sceneToken then return end
   controller:ShowDialogue(line.Character,line.Text,4)
   Audio.PlayVoiceLine(activeFolder,line)
   task.wait(4)
  end
  if myToken==sceneToken then task.wait(Config.SceneDuration) end
 end)
 if not ok then warn("[BLACKOUT] Scene error: "..tostring(err)) end
 if myToken==sceneToken then cleanup() end
end

local function makeButton(parent,name,text,position,color)
 local button=Instance.new("TextButton")
 button.Name=name
 button.Text=text
 button.Size=UDim2.fromOffset(170,46)
 button.Position=position
 button.BackgroundColor3=color
 button.TextColor3=Color3.new(1,1,1)
 button.TextSize=16
 button.Font=Enum.Font.GothamBold
 button.AutoButtonColor=true
 button.Parent=parent
 local corner=Instance.new("UICorner")
 corner.CornerRadius=UDim.new(0,10)
 corner.Parent=button
 return button
end

local controls=Instance.new("ScreenGui")
controls.Name="BLACKOUT_Controls"
controls.ResetOnSpawn=false
controls.Parent=player:WaitForChild("PlayerGui")
local startButton=makeButton(controls,"StartCinematic","WATCH BLACKOUT",UDim2.fromOffset(18,90),Color3.fromRGB(0,105,105))
local stopButton=makeButton(controls,"StopCinematic","STOP",UDim2.fromOffset(18,144),Color3.fromRGB(125,35,35))
startButton.Activated:Connect(function() task.spawn(runScene) end)
stopButton.Activated:Connect(function() if busy then cleanup() end end)

UserInputService.InputBegan:Connect(function(input,processed)
 if processed then return end
 if input.KeyCode==Config.SceneKey then task.spawn(runScene)
 elseif input.KeyCode==Config.StopKey and busy then cleanup() end
end)
player.CharacterAdded:Connect(function() if busy then cleanup() end end)
print("[BLACKOUT] Visual Engine ready. Use WATCH BLACKOUT or press B; STOP or Escape exits.")
