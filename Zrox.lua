-- Darkus.lua
local P=game:GetService("Players")
local R=game:GetService("RunService")
local U=game:GetService("UserInputService")
local T=game:GetService("TweenService")
local L=game:GetService("Lighting")
local LP=P.LocalPlayer
local M=LP:GetMouse()

local CG=game:GetService("CoreGui")
if CG:FindFirstChild("DarkusUI")then CG.DarkusUI:Destroy()end
if CG:FindFirstChild("DarkusIntro")then CG.DarkusIntro:Destroy()end

local intro=Instance.new("ScreenGui")
intro.Name="DarkusIntro"
intro.ResetOnSpawn=false
intro.Parent=CG
local bg=Instance.new("Frame")
bg.Size=UDim2.new(1,0,1,0)
bg.BackgroundColor3=Color3.fromRGB(0,0,0)
bg.BackgroundTransparency=1
bg.BorderSizePixel=0
bg.Parent=intro
local txt=Instance.new("TextLabel")
txt.Size=UDim2.new(1,0,1,0)
txt.BackgroundTransparency=1
txt.TextColor3=Color3.fromRGB(0,170,255)
txt.Font=Enum.Font.GothamBold
txt.TextScaled=true
txt.Text=""
txt.Parent=bg
T:Create(bg,TweenInfo.new(0.5),{BackgroundTransparency=0}):Play()
local s="Darkus.lua"
local shown=""
for i=1,#s do
shown=shown..s:sub(i,i)
txt.Text=shown
task.wait(0.09)
end
task.wait(0.7)
T:Create(bg,TweenInfo.new(0.5),{BackgroundTransparency=1}):Play()
T:Create(txt,TweenInfo.new(0.5),{TextTransparency=1}):Play()
task.wait(0.6)
intro:Destroy()

local ui=Instance.new("ScreenGui")
ui.Name="DarkusUI"
ui.ResetOnSpawn=false
ui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
ui.Parent=CG

local head=Instance.new("Frame")
head.Size=UDim2.new(0,180,0,90)
head.Position=UDim2.new(0,20,0,20)
head.BackgroundColor3=Color3.fromRGB(0,170,255)
head.BorderSizePixel=0
head.Parent=ui
Instance.new("UICorner",head).CornerRadius=UDim.new(0,20)
local hi=Instance.new("TextLabel")
hi.Size=UDim2.new(1,0,0,50)
hi.BackgroundTransparency=1
hi.Text="🐱"
hi.TextScaled=true
hi.Font=Enum.Font.GothamBold
hi.Parent=head
local ht=Instance.new("TextLabel")
ht.Size=UDim2.new(1,0,0,35)
ht.Position=UDim2.new(0,0,0,52)
ht.BackgroundTransparency=1
ht.Text="Darkus.lua"
ht.TextColor3=Color3.fromRGB(255,255,255)
ht.Font=Enum.Font.GothamBold
ht.TextSize=18
ht.Parent=head

local menu=Instance.new("Frame")
menu.Size=UDim2.new(0,0,0,0)
menu.Position=UDim2.new(0,20,0,20)
menu.BackgroundColor3=Color3.fromRGB(15,25,40)
menu.BorderSizePixel=0
menu.Visible=false
menu.Parent=ui
Instance.new("UICorner",menu).CornerRadius=UDim.new(0,25)
local eL=Instance.new("Frame")
eL.Size=UDim2.new(0,40,0,40)
eL.Position=UDim2.new(0,20,0,-18)
eL.BackgroundColor3=Color3.fromRGB(15,25,40)
eL.Rotation=45
eL.BorderSizePixel=0
eL.Parent=menu
Instance.new("UICorner",eL).CornerRadius=UDim.new(0,10)
local eR=Instance.new("Frame")
eR.Size=UDim2.new(0,40,0,40)
eR.Position=UDim2.new(1,-60,0,-18)
eR.BackgroundColor3=Color3.fromRGB(15,25,40)
eR.Rotation=45
eR.BorderSizePixel=0
eR.Parent=menu
Instance.new("UICorner",eR).CornerRadius=UDim.new(0,10)

local tbar=Instance.new("Frame")
tbar.Size=UDim2.new(1,0,0,50)
tbar.BackgroundColor3=Color3.fromRGB(0,170,255)
tbar.BorderSizePixel=0
tbar.Parent=menu
Instance.new("UICorner",tbar).CornerRadius=UDim.new(0,25)
local mtitle=Instance.new("TextLabel")
mtitle.Size=UDim2.new(1,-40,1,0)
mtitle.Position=UDim2.new(0,20,0,0)
mtitle.BackgroundTransparency=1
mtitle.Text="🐱 Darkus.lua - 30 Hile"
mtitle.TextColor3=Color3.fromRGB(255,255,255)
mtitle.Font=Enum.Font.GothamBold
mtitle.TextSize=20
mtitle.TextXAlignment=Enum.TextXAlignment.Left
mtitle.Parent=tbar

local side=Instance.new("Frame")
side.Size=UDim2.new(0,150,1,-60)
side.Position=UDim2.new(0,10,0,55)
side.BackgroundColor3=Color3.fromRGB(20,35,55)
side.BorderSizePixel=0
side.Parent=menu
Instance.new("UICorner",side).CornerRadius=UDim.new(0,15)

local cont=Instance.new("ScrollingFrame")
cont.Size=UDim2.new(1,-180,1,-70)
cont.Position=UDim2.new(0,170,0,55)
cont.BackgroundColor3=Color3.fromRGB(20,35,55)
cont.BorderSizePixel=0
cont.ScrollBarThickness=6
cont.CanvasSize=UDim2.new(0,0,0,0)
cont.Parent=menu
Instance.new("UICorner",cont).CornerRadius=UDim.new(0,15)

local tg={}
local function initToggle(n,a,b,c)
tg[n]=false
if a then
R.RenderStepped:Connect(function()
if not tg[n]then return end
if LP.Character and LP.Character:FindFirstChild("Head")then
local cl,ds=nil,math.huge
for _,p in pairs(P:GetPlayers())do
if p~=LP and p.Character and p.Character:FindFirstChild("Head")then
local d=(p.Character.Head.Position-LP.Character.Head.Position).Magnitude
if d<ds and d<300 then ds=d cl=p.Character.Head end
end
end
if cl then
workspace.CurrentCamera.CFrame=CFrame.new(workspace.CurrentCamera.CFrame.Position,cl.Position)
end
end
end)
end
if b then
task.spawn(function()
U.JumpRequest:Connect(function()
if tg[n] and LP.Character and LP.Character:FindFirstChild("Humanoid")then
LP.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
end
end)
end)
end
if c then
R.Heartbeat:Connect(function()
if tg[n] and LP.Character and LP.Character:FindFirstChild("Humanoid")then
LP.Character.Humanoid.WalkSpeed=c
end
end)
end
end

tg["Aimbot"]=false
R.RenderStepped:Connect(function()
if not tg["Aimbot"]then return end
if not(LP.Character and LP.Character:FindFirstChild("Head"))then return end
local cl,ds=nil,math.huge
for _,p in pairs(P:GetPlayers())do
if p~=LP and p.Character and p.Character:FindFirstChild("Head")then
local d=(p.Character.Head.Position-LP.Character.Head.Position).Magnitude
if d<ds and d<300 then ds=d cl=p.Character.Head end
end
end
if cl then
workspace.CurrentCamera.CFrame=CFrame.new(workspace.CurrentCamera.CFrame.Position,cl.Position)
end
end)

tg["Aimlock"]=false
R.RenderStepped:Connect(function()
if not tg["Aimlock"]then return end
if not(LP.Character and LP.Character:FindFirstChild("Head"))then return end
local cl,ds=nil,math.huge
for _,p in pairs(P:GetPlayers())do
if p~=LP and p.Character and p.Character:FindFirstChild("Head")then
local d=(p.Character.Head.Position-LP.Character.Head.Position).Magnitude
if d<ds and d<500 then ds=d cl=p.Character.Head end
end
end
if cl then
workspace.CurrentCamera.CFrame=CFrame.new(workspace.CurrentCamera.CFrame.Position,cl.Position)
end
end)

tg["ESP"]=false
local espB={}
R.RenderStepped:Connect(function()
for _,p in pairs(P:GetPlayers())do
if p==LP then continue end
if tg["ESP"] and p.Character and p.Character:FindFirstChild("HumanoidRootPart")then
if not espB[p]then
local b=Instance.new("BoxHandleAdornment")
b.Size=Vector3.new(4,6,1)
b.Adornee=p.Character.HumanoidRootPart
b.AlwaysOnTop=true
b.ZIndex=5
b.Transparency=0.5
b.Color3=Color3.fromRGB(255,0,0)
b.Parent=p.Character.HumanoidRootPart
espB[p]=b
end
else
if espB[p]then espB[p]:Destroy() espB[p]=nil end
end
end
end)

tg["Speed Hack"]=false
R.Heartbeat:Connect(function()
if tg["Speed Hack"] and LP.Character and LP.Character:FindFirstChild("Humanoid")then
LP.Character.Humanoid.WalkSpeed=80
end
end)

tg["Jump Power"]=false
R.Heartbeat:Connect(function()
if tg["Jump Power"] and LP.Character and LP.Character:FindFirstChild("Humanoid")then
LP.Character.Humanoid.JumpPower=200
end
end)

tg["Infinite Jump"]=false
U.JumpRequest:Connect(function()
if tg["Infinite Jump"] and LP.Character and LP.Character:FindFirstChild("Humanoid")then
LP.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
end
end)

tg["Fly"]=false
local flyB=nil
R.RenderStepped:Connect(function()
if tg["Fly"] and LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")then
if not flyB then
flyB=Instance.new("BodyVelocity")
flyB.MaxForce=Vector3.new(99999,99999,99999)
flyB.Velocity=Vector3.new(0,0,0)
flyB.Parent=LP.Character.HumanoidRootPart
end
local v=Vector3.new(0,0,0)
if U:IsKeyDown(Enum.KeyCode.W)then v=v+workspace.CurrentCamera.CFrame.LookVector end
if U:IsKeyDown(Enum.KeyCode.S)then v=v-workspace.CurrentCamera.CFrame.LookVector end
if U:IsKeyDown(Enum.KeyCode.A)then v=v-workspace.CurrentCamera.CFrame.RightVector end
if U:IsKeyDown(Enum.KeyCode.D)then v=v+workspace.CurrentCamera.CFrame.RightVector end
if U:IsKeyDown(Enum.KeyCode.Space)then v=v+Vector3.new(0,1,0) end
flyB.Velocity=v*60
else
if flyB then flyB:Destroy() flyB=nil end
end
end)

tg["No Clip"]=false
R.Stepped:Connect(function()
if tg["No Clip"] and LP.Character then
for _,v in pairs(LP.Character:GetDescendants())do
if v:IsA("BasePart")then v.CanCollide=false end
end
end
end)

tg["Fullbright"]=false
R.Heartbeat:Connect(function()
if tg["Fullbright"]then
L.Brightness=2
L.ClockTime=12
L.FogEnd=100000
L.GlobalShadows=false
end
end)

tg["Anti AFK"]=true
LP.Idled:Connect(function()
if tg["Anti AFK"]then
local vu=game:GetService("VirtualUser")
vu:CaptureController()
vu:ClickButton2(Vector2.new())
end
end)

tg["Click TP"]=false
U.InputBegan:Connect(function(input,gp)
if gp then return end
if tg["Click TP"] and input.UserInputType==Enum.UserInputType.MouseButton1 then
if LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")then
LP.Character.HumanoidRootPart.CFrame=M.Hit
end
end
end)

tg["Freeze Target"]=false
R.Heartbeat:Connect(function()
if tg["Freeze Target"]then
for _,p in pairs(P:GetPlayers())do
if p~=LP and p.Character and p.Character:FindFirstChild("HumanoidRootPart")then
p.Character.HumanoidRootPart.Anchored=true
end
end
end
end)

tg["FOV Circle"]=false
local fov=nil
R.RenderStepped:Connect(function()
if tg["FOV Circle"] and not fov then
fov=Drawing.new("Circle")
fov.Radius=150
fov.Color=Color3.fromRGB(0,170,255)
fov.Thickness=2
fov.Transparency=1
fov.Filled=false
end
if fov then
fov.Visible=tg["FOV Circle"]
fov.Position=Vector2.new(M.X,M.Y)
end
end)

tg["Show FPS"]=false
local fpsL=Instance.new("TextLabel")
fpsL.Size=UDim2.new(0,120,0,30)
fpsL.Position=UDim2.new(0,10,0,10)
fpsL.BackgroundColor3=Color3.fromRGB(0,0,0)
fpsL.BackgroundTransparency=0.5
fpsL.TextColor3=Color3.fromRGB(0,170,255)
fpsL.Font=Enum.Font.GothamBold
fpsL.TextSize=16
fpsL.Text="FPS: 60"
fpsL.Parent=ui
fpsL.Visible=false
R.RenderStepped:Connect(function()
local f=math.floor(1/R.RenderStepped:Wait())
if tg["Show FPS"]then
fpsL.Visible=true
fpsL.Text="FPS: "..f
else
fpsL.Visible=false
end
end)

tg["Auto Farm"]=false
R.Heartbeat:Connect(function()
if tg["Auto Farm"] and LP.Character then
LP.Character:MoveTo(Vector3.new(math.random(-50,50),5,math.random(-50,50)))
end
end)

tg["Invisible"]=false
R.Heartbeat:Connect(function()
if tg["Invisible"] and LP.Character then
for _,v in pairs(LP.Character:GetDescendants())do
if v:IsA("BasePart")then v.Transparency=1 end
end
end
end)

tg["God Mode"]=false
R.Heartbeat:Connect(function()
if tg["God Mode"] and LP.Character and LP.Character:FindFirstChild("Humanoid")then
LP.Character.Humanoid.MaxHealth=math.huge
LP.Character.Humanoid.Health=math.huge
end
end)

tg["Walk on Water"]=false
R.Heartbeat:Connect(function()
if tg["Walk on Water"] and LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")then
local ray=Ray.new(LP.Character.HumanoidRootPart.Position,Vector3.new(0,-100,0))
local hit,pos=workspace:FindPartOnRay(ray,LP.Character)
if hit then
LP.Character.HumanoidRootPart.CFrame=CFrame.new(pos+Vector3.new(0,3,0))
end
end
end)

tg["Spin"]=false
R.Heartbeat:Connect(function()
if tg["Spin"] and LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")then
LP.Character.HumanoidRootPart.CFrame=LP.Character.HumanoidRootPart.CFrame*CFrame.Angles(0,math.rad(20),0)
end
end)

tg["High Jump"]=false
R.Heartbeat:Connect(function()
if tg["High Jump"] and LP.Character and LP.Character:FindFirstChild("Humanoid")then
LP.Character.Humanoid.JumpPower=500
end
end)

tg["Slow Motion"]=false
R.Heartbeat:Connect(function()
if tg["Slow Motion"]then
workspace.Gravity=50
else
workspace.Gravity=196.2
end
end)

tg["No Fog"]=false
R.Heartbeat:Connect(function()
if tg["No Fog"]then
L.FogEnd=1000000
L.FogStart=0
end
end)

tg["Tracers"]=false
local tracers={}
R.RenderStepped:Connect(function()
for _,p in pairs(P:GetPlayers())do
if p==LP then continue end
if tg["Tracers"] and p.Character and p.Character:FindFirstChild("Head")then
if not tracers[p]then
tracers[p]=Drawing.new("Line")
tracers[p].Color=Color3.fromRGB(0,170,255)
tracers[p].Thickness=2
end
local h=p.Character.Head
local sp,on=workspace.CurrentCamera:WorldToViewportPoint(h.Position)
tracers[p].From=Vector2.new(M.X,M.Y)
tracers[p].To=Vector2.new(sp.X,sp.Y)
tracers[p].Visible=on
else
if tracers[p]then tracers[p].Visible=false end
end
end
end)

tg["Damage Aura"]=false
R.Heartbeat:Connect(function()
if tg["Damage Aura"] and LP.Character then
for _,p in pairs(P:GetPlayers())do
if p~=LP and p.Character and p.Character:FindFirstChild("Humanoid") and p.Character:FindFirstChild("HumanoidRootPart")then
if(p.Character.HumanoidRootPart.Position-LP.Character.HumanoidRootPart.Position).Magnitude<20 then
p.Character.Humanoid.Health=p.Character.Humanoid.Health-5
end
end
end
end
end)

tg["Auto Click"]=false
R.Heartbeat:Connect(function()
if tg["Auto Click"]then
local vu=game:GetService("VirtualUser")
vu:ClickButton1(Vector2.new(M.X,M.Y))
end
end)

local function killAll()
for _,p in pairs(P:GetPlayers())do
if p~=LP and p.Character and p.Character:FindFirstChild("Humanoid")then
p.Character.Humanoid.Health=0
end
end
end
local function tpMouse()
if LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")then
LP.Character.HumanoidRootPart.CFrame=M.Hit
end
end
local function resetSpawn()
if LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")then
LP.Character.HumanoidRootPart.CFrame=CFrame.new(0,50,0)
end
end
local function rejoin()
game:GetService("TeleportService"):Teleport(game.PlaceId,LP)
end
local function bringAll()
for _,p in pairs(P:GetPlayers())do
if p~=LP and p.Character and p.Character:FindFirstChild("HumanoidRootPart") and LP.Character then
p.Character.HumanoidRootPart.CFrame=LP.Character.HumanoidRootPart.CFrame*CFrame.new(0,0,-5)
end
end
end
local function serverHop()
local s=game:GetService("HttpService"):JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/"..game.PlaceId.."/servers/Public?sortOrder=Asc&limit=100"))
for _,sv in pairs(s.data)do
if sv.playing<sv.maxPlayers then
game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId,sv.id,LP)
break
end
end
end

local cats={
{name="Aimbot",items={"Aimbot","Aimlock","FOV Circle","Tracers"}},
{name="Movement",items={"Speed Hack","Jump Power","Infinite Jump","Fly","No Clip","High Jump","Spin"}},
{name="Player",items={"God Mode","Invisible","Walk on Water","Freeze Target"}},
{name="Visual",items={"ESP","Fullbright","No Fog","Show FPS"}},
{name="Utility",items={"Anti AFK","Click TP","Auto Farm","Auto Click","Damage Aura"}},
{name="Actions",items={"Kill All","Bring All","TpToMouse","Reset Spawn","Rejoin","Server Hop"}}
}
local function buildCat(cat)
cont:ClearAllChildren()
local list=Instance.new("UIListLayout")
list.Padding=UDim.new(0,8)
list.SortOrder=Enum.SortOrder.LayoutOrder
list.Parent=cont
for _,n in pairs(cat.items)do
local b=Instance.new("TextButton")
b.Size=UDim2.new(1,-10,0,40)
b.BackgroundColor3=Color3.fromRGB(30,50,80)
b.BorderSizePixel=0
b.Text="  "..n
b.TextColor3=Color3.fromRGB(255,255,255)
b.Font=Enum.Font.GothamBold
b.TextSize=16
b.TextXAlignment=Enum.TextXAlignment.Left
b.Parent=cont
Instance.new("UICorner",b).CornerRadius=UDim.new(0,10)
b.MouseButton1Click:Connect(function()
if tg[n]~=nil then
tg[n]=not tg[n]
b.BackgroundColor3=tg[n] and Color3.fromRGB(0,170,255) or Color3.fromRGB(30,50,80)
else
if n=="Kill All"then killAll()
elseif n=="Bring All"then bringAll()
elseif n=="TpToMouse"then tpMouse()
elseif n=="Reset Spawn"then resetSpawn()
elseif n=="Rejoin"then rejoin()
elseif n=="Server Hop"then serverHop()
end
b.BackgroundColor3=Color3.fromRGB(0,200,120)
task.wait(0.2)
b.BackgroundColor3=Color3.fromRGB(30,50,80)
end
end)
end
cont.CanvasSize=UDim2.new(0,0,0,#cat.items*48)
end

for _,cat in ipairs(cats)do
local sb=Instance.new("TextButton")
sb.Size=UDim2.new(1,-10,0,35)
sb.BackgroundColor3=Color3.fromRGB(30,50,80)
sb.BorderSizePixel=0
sb.Text="🐾 "..cat.name
sb.TextColor3=Color3.fromRGB(255,255,255)
sb.Font=Enum.Font.GothamBold
sb.TextSize=14
sb.Parent=side
Instance.new("UICorner",sb).CornerRadius=UDim.new(0,10)
sb.MouseButton1Click:Connect(function()
for _,c in pairs(side:GetChildren())do
if c:IsA("TextButton")then c.BackgroundColor3=Color3.fromRGB(30,50,80) end
end
sb.BackgroundColor3=Color3.fromRGB(0,170,255)
buildCat(cat)
end)
end
buildCat(cats[1])

local open=false
local function toggleMenu()
open=not open
if open then
menu.Visible=true
head.Visible=false
T:Create(menu,TweenInfo.new(0.3,Enum.EasingStyle.Back),{Size=UDim2.new(0,480,0,420)}):Play()
else
T:Create(menu,TweenInfo.new(0.3,Enum.EasingStyle.Back),{Size=UDim2.new(0,0,0,0)}):Play()
task.wait(0.3)
menu.Visible=false
head.Visible=true
end
end

head.MouseButton1Click:Connect(toggleMenu)
tbar.InputBegan:Connect(function(input)
if input.UserInputType==Enum.UserInputType.MouseButton1 then
local sp=input.Position
local sf=menu.Position
local cn
cn=U.InputChanged:Connect(function(ic)
if ic.UserInputType==Enum.UserInputType.MouseMovement then
local d=ic.Position-sp
menu.Position=UDim2.new(0,sf.X.Offset+d.X,0,sf.Y.Offset+d.Y)
end
end)
U.InputEnded:Connect(function(ie)
if ie.UserInputType==Enum.UserInputType.MouseButton1 then
if cn then cn:Disconnect() end
end
end)
end
end)
head.InputBegan:Connect(function(input)
if input.UserInputType==Enum.UserInputType.MouseButton1 then
local sp=input.Position
local sf=head.Position
local cn
cn=U.InputChanged:Connect(function(ic)
if ic.UserInputType==Enum.UserInputType.MouseMovement then
local d=ic.Position-sp
head.Position=UDim2.new(0,sf.X.Offset+d.X,0,sf.Y.Offset+d.Y)
end
end)
U.InputEnded:Connect(function(ie)
if ie.UserInputType==Enum.UserInputType.MouseButton1 then
if cn then cn:Disconnect() end
end
end)
end
end)

U.InputBegan:Connect(function(input,gp)
if gp then return end
if input.KeyCode==Enum.KeyCode.RightShift then
toggleMenu()
end
end)

print("Darkus.lua loaded! 🐱 30 hile hazir")
end
