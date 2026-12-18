local MonsterFactory={}
local function piece(model,name,size,pos,color,material)
 local p=Instance.new("Part"); p.Name=name; p.Size=size; p.Anchored=true; p.CanCollide=false; p.CanTouch=false; p.CanQuery=false
 p.Color=color; p.Material=material or Enum.Material.Slate; p.CFrame=CFrame.new(pos); p.Parent=model; return p
end
function MonsterFactory.CreateColossus(parent,position)
 local model=Instance.new("Model"); model.Name="BLACKOUT_Colossus_Visual"; model.Parent=parent
 local stone=Color3.fromRGB(35,42,45); local cyan=Color3.fromRGB(0,235,220)
 local torso=piece(model,"Torso",Vector3.new(30,48,19),position+Vector3.new(0,42,0),stone)
 piece(model,"Head",Vector3.new(20,20,20),position+Vector3.new(0,77,-2),stone)
 for side=-1,1,2 do
  piece(model,"UpperArm",Vector3.new(11,42,12),position+Vector3.new(side*25,46,0),stone)
  piece(model,"LowerArm",Vector3.new(9,38,10),position+Vector3.new(side*32,12,-3),stone)
  piece(model,"CyaniteCore",Vector3.new(4,27,4),position+Vector3.new(side*25,46,-6.5),cyan,Enum.Material.Neon)
 end
 for i=-2,2 do piece(model,"BackSpine",Vector3.new(5,22,8),position+Vector3.new(i*5,66,15),stone) end
 local eyes=piece(model,"Eyes",Vector3.new(8,2,2),position+Vector3.new(0,79,-12),cyan,Enum.Material.Neon); eyes.CastShadow=false
 model.PrimaryPart=torso; return model
end
return MonsterFactory