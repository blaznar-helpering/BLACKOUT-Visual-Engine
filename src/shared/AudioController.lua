local AudioController={}
local function valid(id) return typeof(id)=="string" and id~="" and string.match(id,"^rbxassetid://%d+$")~=nil end
function AudioController.Play(parent,id,name,volume,looped)
 if not valid(id) then return nil end
 local sound=Instance.new("Sound"); sound.Name=name or "BLACKOUT_Audio"; sound.SoundId=id
 sound.Volume=volume or .7; sound.Looped=looped or false; sound.Parent=parent; sound:Play()
 if not sound.Looped then sound.Ended:Once(function() sound:Destroy() end) end
 return sound
end
function AudioController.PlayVoiceLine(parent,line)
 if not line then return nil end
 return AudioController.Play(parent,line.SoundId,"Voice_"..(line.Character or "Character"),1,false)
end
function AudioController.Stop(sound) if sound then sound:Stop(); sound:Destroy() end end
return AudioController