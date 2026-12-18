local TweenService=game:GetService("TweenService")
local Controller={}; Controller.__index=Controller
function Controller.new(player,config)
 return setmetatable({Player=player,Config=config,Camera=workspace.CurrentCamera,Active=false,Gui=nil,Saved=nil},Controller)
end
function Controller:Start(origin,focus)
 if self.Active then return end; self.Active=true; self.Camera=workspace.CurrentCamera
 self.Saved={Type=self.Camera.CameraType,Subject=self.Camera.CameraSubject,CFrame=self.Camera.CFrame,FOV=self.Camera.FieldOfView}
 self.Camera.CameraType=Enum.CameraType.Scriptable; self.Camera.FieldOfView=self.Config.Camera.FieldOfView or 55
 self.Camera.CFrame=CFrame.lookAt(origin+self.Config.Camera.IntroOffset,focus)
 local tween=TweenService:Create(self.Camera,TweenInfo.new(4,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut),{CFrame=CFrame.lookAt(origin+self.Config.Camera.FocusOffset,focus)})
 tween:Play(); return tween
end
function Controller:ShowDialogue(speaker,line,duration)
 if not self.Active then return end
 if not self.Gui then
  local gui=Instance.new("ScreenGui"); gui.Name="BLACKOUT_Dialogue"; gui.ResetOnSpawn=false; gui.IgnoreGuiInset=true
  local label=Instance.new("TextLabel"); label.Name="Caption"; label.AnchorPoint=Vector2.new(.5,1); label.Position=UDim2.fromScale(.5,.92)
  label.Size=UDim2.fromScale(.8,.1); label.BackgroundColor3=Color3.fromRGB(5,9,12); label.BackgroundTransparency=.2
  label.TextColor3=Color3.fromRGB(235,245,245); label.TextScaled=true; label.Font=Enum.Font.GothamMedium; label.Parent=gui
  gui.Parent=self.Player:WaitForChild("PlayerGui"); self.Gui=gui
 end
 local label=self.Gui:FindFirstChild("Caption")
 if label then label.Text=string.upper(speaker or "UNKNOWN").."  //  "..tostring(line or "")
  task.delay(duration or 4,function() if self.Gui and label.Parent then label.Text="" end end)
 end
end
function Controller:Stop()
 if not self.Active then return end; self.Active=false
 if self.Gui then self.Gui:Destroy(); self.Gui=nil end
 if self.Saved then self.Camera.CameraType=self.Saved.Type; self.Camera.CameraSubject=self.Saved.Subject; self.Camera.FieldOfView=self.Saved.FOV; self.Camera.CFrame=self.Saved.CFrame end
 self.Saved=nil
end
return Controller