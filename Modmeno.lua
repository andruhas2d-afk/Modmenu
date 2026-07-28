-- ===== МОД МЕНЮ (КОМПАКТНОЕ) + ПРИЗРАК =====
local p, c = game.Players.LocalPlayer, (game.Players.LocalPlayer.Character or game.Players.LocalPlayer.CharacterAdded:Wait())
local r, h = c:WaitForChild("HumanoidRootPart"), c:WaitForChild("Humanoid")
local f, fs, j, jp, s, ws, aim, ghost, sy = false, 30, false, 50, false, 16, false, false, 0
local sc, m = Instance.new("ScreenGui"), Instance.new("Frame")
sc.Parent, sc.ResetOnSpawn, m.Parent, m.Size, m.Position, m.BackgroundColor3, m.BorderSizePixel, m.BorderColor3, m.Visible, m.ZIndex = p.PlayerGui, false, sc, UDim2.new(0,230,0,410), UDim2.new(0.5,-115,0.4,-205), Color3.new(0.25,0.05,0.4), 2, Color3.new(0.6,0.2,0.9), false, 15

local function B(t,y,c) local b=Instance.new("TextButton") b.Parent,b.Size,b.Position,b.Text,b.BackgroundColor3,b.TextColor3,b.TextScaled,b.ZIndex,b.BorderSizePixel=m,UDim2.new(0,200,0,28),UDim2.new(0.5,-100,0,y),t,c,Color3.new(1,1,1),true,16,0 return b end
local function L(t,y) local l=Instance.new("TextLabel") l.Parent,l.Size,l.Position,l.Text,l.TextColor3,l.TextScaled,l.BackgroundTransparency,l.ZIndex=m,UDim2.new(0,80,0,22),UDim2.new(0.5,-40,0,y),t,Color3.new(0.7,0.4,1),true,1,16 return l end
local function S(t,y,x,c) local b=Instance.new("TextButton") b.Parent,b.Size,b.Position,b.Text,b.BackgroundColor3,b.TextColor3,b.TextScaled,b.ZIndex,b.BorderSizePixel=m,UDim2.new(0,40,0,24),UDim2.new(x,0,0,y),t,c,Color3.new(1,1,1),true,16,0 return b end

local T=Instance.new("TextLabel") T.Parent,T.Size,T.Position,T.Text,T.TextColor3,T.TextScaled,T.BackgroundColor3,T.ZIndex=m,UDim2.new(1,0,0,26),UDim2.new(0,0,0,0),"⚡МОД",Color3.new(0.8,0.3,1),true,Color3.new(0.35,0.1,0.55),16
local C=Instance.new("TextButton") C.Parent,C.Size,C.Position,C.Text,C.BackgroundColor3,C.TextColor3,C.TextScaled,C.ZIndex,C.BorderSizePixel=m,UDim2.new(0,24,0,24),UDim2.new(1,-28,0,1),"✕",Color3.new(0.6,0.1,0.1),Color3.new(1,1,1),true,16,0
local O=Instance.new("ImageButton") O.Parent,O.Size,O.Position,O.BackgroundColor3,O.BorderSizePixel,O.ZIndex,O.Image=sc,UDim2.new(0,50,0,50),UDim2.new(0.02,0,0.85,0),Color3.new(0.4,0.1,0.6),0,20,"https://i.imgur.com/DyirSQP.jpeg"

local y=32
local FB=B("🛸ПОЛЁТ:ВЫКЛ",y,Color3.new(0.3,0.1,0.5)) local SL=L("⚡"..fs,y+30) local SM,SP=S("➖",y+54,0.28,Color3.new(0.5,0.1,0.1)),S("➕",y+54,0.62,Color3.new(0.1,0.5,0.1))
local JB=B("🦘ПРЫЖОК:ВЫКЛ",y+85,Color3.new(0.3,0.1,0.5)) local JL=L("💪"..jp,y+115) local JM,JU=S("➖",y+139,0.28,Color3.new(0.5,0.1,0.1)),S("➕",y+139,0.62,Color3.new(0.1,0.5,0.1))
local SB=B("🏃СКОРОСТЬ:ВЫКЛ",y+170,Color3.new(0.3,0.1,0.5)) local SWL=L("🚀"..ws,y+200) local SWM,SWP=S("➖",y+224,0.28,Color3.new(0.5,0.1,0.1)),S("➕",y+224,0.62,Color3.new(0.1,0.5,0.1))
local AB=B("🎯АВТО:ВЫКЛ",y+255,Color3.new(0.3,0.1,0.5))
local GB=B("👻ПРИЗРАК:ВЫКЛ",y+290,Color3.new(0.3,0.1,0.5))

local U,D=Instance.new("TextButton"),Instance.new("TextButton") for _,v in pairs({U,D})do v.Parent,v.Size,v.Position,v.BackgroundColor3,v.TextColor3,v.TextScaled,v.ZIndex,v.BorderSizePixel,v.Visible=sc,UDim2.new(0,55,0,55),v==U and UDim2.new(0.86,0,0.35,0)or UDim2.new(0.86,0,0.55,0),Color3.new(0.2,0.1,0.5),Color3.new(0.6,0.3,1),true,10,0,false end U.Text,D.Text="▲","▼"

O.MouseButton1Click:Connect(function()m.Visible=not m.Visible end)
C.MouseButton1Click:Connect(function()m.Visible=false end)

FB.MouseButton1Click:Connect(function()f=not f FB.Text,FB.BackgroundColor3=f and"🛸ПОЛЁТ:ВКЛ"or"🛸ПОЛЁТ:ВЫКЛ",f and Color3.new(0.5,0.05,0.05)or Color3.new(0.3,0.1,0.5)r.Anchored,h.PlatformStand=f,f if f then sy=r.Position.Y U.Visible,D.Visible=true,true else U.Visible,D.Visible=false,false r.Velocity=Vector3.new(0,0,0)end end)
SP.MouseButton1Click:Connect(function()fs=math.min(fs+5,100)SL.Text="⚡"..fs end) SM.MouseButton1Click:Connect(function()fs=math.max(fs-5,10)SL.Text="⚡"..fs end)
JB.MouseButton1Click:Connect(function()j=not j JB.Text,JB.BackgroundColor3=j and"🦘ПРЫЖОК:ВКЛ"or"🦘ПРЫЖОК:ВЫКЛ",j and Color3.new(0.5,0.05,0.05)or Color3.new(0.3,0.1,0.5)h.JumpPower=j and jp or 50 end)
JU.MouseButton1Click:Connect(function()jp=math.min(jp+10,300)JL.Text="💪"..jp if j then h.JumpPower=jp end end) JM.MouseButton1Click:Connect(function()jp=math.max(jp-10,20)JL.Text="💪"..jp if j then h.JumpPower=jp end end)
SB.MouseButton1Click:Connect(function()s=not s SB.Text,SB.BackgroundColor3=s and"🏃СКОРОСТЬ:ВКЛ"or"🏃СКОРОСТЬ:ВЫКЛ",s and Color3.new(0.5,0.05,0.05)or Color3.new(0.3,0.1,0.5)h.WalkSpeed=s and ws or 16 end)
SWP.MouseButton1Click:Connect(function()ws=math.min(ws+5,100)SWL.Text="🚀"..ws if s then h.WalkSpeed=ws end end) SWM.MouseButton1Click:Connect(function()ws=math.max(ws-5,10)SWL.Text="🚀"..ws if s then h.WalkSpeed=ws end end)
AB.MouseButton1Click:Connect(function()aim=not aim AB.Text,AB.BackgroundColor3=aim and"🎯АВТО:ВКЛ"or"🎯АВТО:ВЫКЛ",aim and Color3.new(0.5,0.05,0.05)or Color3.new(0.3,0.1,0.5)end)

-- ===== НОВАЯ ФУНКЦИЯ "ПРИЗРАК" =====
GB.MouseButton1Click:Connect(function()
    ghost = not ghost
    GB.Text, GB.BackgroundColor3 = ghost and "👻ПРИЗРАК:ВКЛ" or "👻ПРИЗРАК:ВЫКЛ", ghost and Color3.new(0.5,0.05,0.05) or Color3.new(0.3,0.1,0.5)
    if ghost then
        h.Health = 0
    else
        p:LoadCharacter() -- Воскрешаем персонажа
        c = p.Character
        r = c:WaitForChild("HumanoidRootPart")
        h = c:WaitForChild("Humanoid")
    end
end)

U.MouseButton1Click:Connect(function()if f then sy=r.Position.Y+fs r.Position=r.Position+Vector3.new(0,fs,0)end end) 
D.MouseButton1Click:Connect(function()if f then sy=r.Position.Y-fs r.Position=r.Position+Vector3.new(0,-fs,0)end end)

game:GetService("RunService").Heartbeat:Connect(function()
    if aim then local t,d=nil,math.huge for _,v in pairs(game.Players:GetPlayers())do if v~=p and v.Character and v.Character:FindFirstChild("HumanoidRootPart")then local dd=(r.Position-v.Character.HumanoidRootPart.Position).Magnitude if dd<d then d,t=dd,v.Character end end end if t then local tp=t.HumanoidRootPart.Position r.CFrame=CFrame.new(r.Position,Vector3.new(tp.X,r.Position.Y,tp.Z))end end
end)

game:GetService("RunService").Heartbeat:Connect(function()if f then local m=h.MoveDirection if m.Magnitude>0 then local p=r.Position r.Position=Vector3.new(p.X+m.X*fs*0.1,sy,p.Z+m.Z*fs*0.1)else local p=r.Position if p.Y~=sy then r.Position=Vector3.new(p.X,sy,p.Z)end end end end)
print("✅ МОД МЕНЮ + ПРИЗРАК ЗАГРУЖЕНО!")
