local MapGenerator = {}
local function makePart(parent, name, size, cf, color, material)
 local p=Instance.new("Part"); p.Name=name; p.Size=size; p.CFrame=cf
 p.Anchored=true; p.CanCollide=false; p.CanTouch=false; p.CanQuery=false
 p.Color=color; p.Material=material or Enum.Material.Concrete; p.Parent=parent
 return p
end
function MapGenerator.Generate(parent, origin, config, seed)
 local rng=Random.new(seed or 1); local w=config.Width or 420; local l=config.Length or 420
 local h=config.WallHeight or 90; local preset=config.Preset or "Facility"
 local floor=Color3.fromRGB(24,29,34); local wall=Color3.fromRGB(43,51,58); local glow=Color3.fromRGB(0,220,205)
 if preset=="Cave" then floor=Color3.fromRGB(30,34,31); wall=Color3.fromRGB(47,54,48); glow=Color3.fromRGB(85,235,190)
 elseif preset=="Ocean" then floor=Color3.fromRGB(8,34,48); wall=Color3.fromRGB(12,54,68); glow=Color3.fromRGB(40,190,220)
 elseif preset=="RuinedCity" then floor=Color3.fromRGB(39,36,35); wall=Color3.fromRGB(58,54,52); glow=Color3.fromRGB(255,135,65) end
 local folder=Instance.new("Folder"); folder.Name="Generated_"..preset; folder.Parent=parent
 makePart(folder,"StageFloor",Vector3.new(w,8,l),origin,floor,Enum.Material.Slate)
 local walls={{Vector3.new(0,h/2,-l/2),Vector3.new(w,h,8)},{Vector3.new(0,h/2,l/2),Vector3.new(w,h,8)},{Vector3.new(-w/2,h/2,0),Vector3.new(8,h,l)},{Vector3.new(w/2,h/2,0),Vector3.new(8,h,l)}}
 for _,v in ipairs(walls) do makePart(folder,"PerimeterWall",v[2],CFrame.new(origin.Position+v[1]),wall) end
 for i=1,24 do
  local x=rng:NextNumber(-w*.42,w*.42); local z=rng:NextNumber(-l*.42,l*.42)
  local height=rng:NextNumber(12,preset=="Cave" and 65 or 42); local width=rng:NextNumber(10,28); local depth=rng:NextNumber(10,28)
  local cf=CFrame.new(origin.Position+Vector3.new(x,height/2+4,z))*CFrame.Angles(0,rng:NextNumber(0,math.pi),0)
  local block=makePart(folder,"SetPiece_"..i,Vector3.new(width,height,depth),cf,wall,preset=="Cave" and Enum.Material.Rock or Enum.Material.Metal)
  if i%4==0 then local light=makePart(folder,"Accent_"..i,Vector3.new(1,math.max(5,height*.65),1),block.CFrame*CFrame.new(0,0,-depth/2-.7),glow,Enum.Material.Neon); light.CastShadow=false end
 end
 for i=1,32 do local a=math.pi*2*i/32; local pos=origin.Position+Vector3.new(math.cos(a)*76,3,math.sin(a)*76)
  local segment=makePart(folder,"ContainmentRing",Vector3.new(3,2,12),CFrame.lookAt(pos,origin.Position+Vector3.new(0,3,0)),glow,Enum.Material.Neon); segment.CastShadow=false
 end
 return folder
end
return MapGenerator