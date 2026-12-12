--[[ CHOR FLING V1 | SPIN + REPEAT | clean single loop ]]
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local player = Players.LocalPlayer
if not player then return end

local DIRECT = {Running=false, Target=nil, Ticks=0, Err="", Home=nil, Root=nil, Broken=false, Angle=0}
local POWER      = 100000000000  -- 1e11
local KILL_POWER = 200000000000  -- 2e11 target ke parts
local SPIN_SPEED = 0.28          -- rad/tick
local RADIUS     = 3.5

local function dirRoot(plr)
    local ch = plr and plr.Character
    if ch then local r = ch:FindFirstChild("HumanoidRootPart") if r then return r end end
    local ok, model = pcall(function() return workspace:FindFirstChild(plr and plr.Name or "") end)
    if ok and model then local r = model:FindFirstChild("HumanoidRootPart") if r then return r end end
    return nil
end

local function protectSelf()
    pcall(function()
        local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
        if not hum then return end
        hum.BreakJointsOnDeath = false
        hum.MaxHealth = 1000000
        hum.Health = hum.MaxHealth
        hum.PlatformStand = false
        pcall(function() hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false) end)
        pcall(function() hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false) end)
    end)
end

local function restoreSelfNormal()
    pcall(function()
        local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
        if not hum then return end
        hum.BreakJointsOnDeath = true
        hum.MaxHealth = 100
        hum.Health = 100
        hum.PlatformStand = false
        pcall(function() hum:SetStateEnabled(Enum.HumanoidStateType.Dead, true) end)
        pcall(function() hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true) end)
        pcall(function() hum:ChangeState(Enum.HumanoidStateType.GettingUp) end)
    end)
end

local function clearVisuals()
    pcall(function()
        for _,o in ipairs(workspace:GetDescendants()) do
            if o.Name == "CHOR_TARGET_GLOW" then o:Destroy() end
        end
    end)
end

local function returnHome()
    pcall(function()
        local hr = dirRoot(player)
        if not hr or not DIRECT.Home then return end
        hr.CFrame = DIRECT.Home
        hr.AssemblyLinearVelocity = Vector3.zero
        hr.AssemblyAngularVelocity = Vector3.zero
        hr.Velocity = Vector3.zero
        hr.RotVelocity = Vector3.zero
        hr.CanCollide = true
        hr.Anchored = false
        clearVisuals()
        restoreSelfNormal()
    end)
end

local function serverKill(target)
    pcall(function()
        local rs = game:GetService("ReplicatedStorage")
        local unpack2 = table.unpack or unpack
        local ch = target and target.Character
        local hum = ch and ch:FindFirstChildOfClass("Humanoid")
        local head = ch and ch:FindFirstChild("Head")
        local sigs = {
            {target, math.huge}, {math.huge, target}, {target, "Health", 0},
            {target, 0}, {target, math.huge, "Normal"}, {target, "Head", math.huge},
            {ch, math.huge}, {head, math.huge}, {hum, math.huge},
            {target, true}, {target, "Kill"},
            {{target=target, damage=math.huge}}, {{player=target, amount=math.huge}},
        }
        for _,folder in ipairs({rs, game:GetService("ServerStorage")}) do
            for _,obj in ipairs(folder:GetDescendants()) do
                if obj:IsA("RemoteEvent") then
                    for _,sig in ipairs(sigs) do pcall(function() obj:FireServer(unpack2(sig)) end) end
                elseif obj:IsA("RemoteFunction") then
                    pcall(function() obj:InvokeServer(target, math.huge) end)
                end
            end
        end
    end)
end

local function addVisuals(target)
    pcall(function()
        local ch = target and target.Character
        local root = ch and ch:FindFirstChild("HumanoidRootPart")
        if not root then return end
        local h = Instance.new("Highlight")
        h.Name = "CHOR_TARGET_GLOW"
        h.FillColor = Color3.fromRGB(255,0,40)
        h.OutlineColor = Color3.fromRGB(255,220,220)
        h.FillTransparency = 0.55
        h.Adornee = ch
        h.Parent = root
    end)
end

-- ===== SINGLE SPIN FLING LOOP =====
task.spawn(function()
    while true do
        task.wait()
        if DIRECT.Running then
            DIRECT.Ticks = DIRECT.Ticks + 1
            local ok, err = pcall(function()
                protectSelf()
                local hr = dirRoot(player)
                local tr = dirRoot(DIRECT.Target)
                if not tr and DIRECT.Root and DIRECT.Root.Parent then tr = DIRECT.Root end
                if tr then DIRECT.Root = tr end
                if not hr or not tr then return end

                -- SPIN: target ke around ghoomte reh
                DIRECT.Angle = DIRECT.Angle + SPIN_SPEED
                local a = DIRECT.Angle
                local off = Vector3.new(
                    math.cos(a) * RADIUS,
                    1.2 + math.sin(a * 0.6) * 0.8,
                    math.sin(a) * RADIUS
                )
                hr.CFrame = CFrame.new(tr.Position + off, tr.Position)
                hr.CanCollide = false
                hr.AssemblyLinearVelocity = Vector3.zero
                hr.Velocity = Vector3.zero
                hr.AssemblyAngularVelocity = Vector3.zero
                hr.RotVelocity = Vector3.zero

                pcall(function() tr:SetNetworkOwner(player) end)
                local ch = DIRECT.Target.Character
                if ch then
                    if DIRECT.Root ~= tr then DIRECT.Broken = false end
                    if not DIRECT.Broken or DIRECT.Ticks % 3 == 0 then
                        DIRECT.Broken = true
                        pcall(function()
                            for _,o in ipairs(ch:GetDescendants()) do
                                if o:IsA("JointInstance") or o:IsA("WeldConstraint") then o:Destroy() end
                            end
                        end)
                    end
                    local hum = ch:FindFirstChildOfClass("Humanoid")
                    if hum then
                        hum.BreakJointsOnDeath = true
                        hum.PlatformStand = true
                        pcall(function() hum:ChangeState(Enum.HumanoidStateType.Dead) end)
                        hum.Health = 0
                        pcall(function() hum:TakeDamage(math.huge) end)
                        if DIRECT.Ticks > 4 then pcall(function() hum:Destroy() end) end
                        if DIRECT.Ticks % 10 == 0 then serverKill(DIRECT.Target) end
                    end
                    for _,part in ipairs(ch:GetDescendants()) do
                        if part:IsA("BasePart") and not part.Anchored then
                            pcall(function()
                                local pd = Vector3.new(
                                    (math.random(0,1)==0 and -1 or 1)*math.random(1,9),
                                    (math.random(0,1)==0 and -1 or 1)*math.random(1,9),
                                    (math.random(0,1)==0 and -1 or 1)*math.random(1,9)
                                ).Unit
                                part.CanCollide = false
                                if DIRECT.Ticks % 2 == 0 then
                                    part.CFrame = part.CFrame + pd * math.random(50,250)
                                end
                                part.AssemblyLinearVelocity = pd * KILL_POWER
                                part.AssemblyAngularVelocity = Vector3.new(KILL_POWER,KILL_POWER,KILL_POWER)
                                part.Velocity = pd * KILL_POWER
                                part.RotVelocity = Vector3.new(KILL_POWER,KILL_POWER,KILL_POWER)
                                if DIRECT.Ticks > 6 and part.Name ~= "HumanoidRootPart" then
                                    pcall(function() part:Destroy() end)
                                end
                            end)
                        end
                    end
                end
            end)
            if not ok then DIRECT.Err = tostring(err) end
        end
    end
end)

-- ===== GUI =====
local scr = Instance.new("ScreenGui")
scr.Name = "CHOR_FLING_V1_SPIN"
scr.ResetOnSpawn = false
scr.IgnoreGuiInset = true
scr.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
scr.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.new(0,400,0,280)
main.Position = UDim2.new(0.5,-200,0.5,-215)
main.BackgroundColor3 = Color3.fromRGB(8,0,12)
main.BorderSizePixel = 0
main.Active = true
main.Draggable = true
main.Parent = scr

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,-60,0,40)
title.Position = UDim2.new(0,10,0,8)
title.BackgroundTransparency = 1
title.Text = "CHOR  FLING  V1"
title.TextColor3 = Color3.fromRGB(255,40,60)
title.TextSize = 20
title.Font = Enum.Font.GothamBlack
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = main

local drag = {On=false, Start=nil, Origin=nil}
title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch then
        drag.On = true
        drag.Start = Vector2.new(input.Position.X, input.Position.Y)
        drag.Origin = Vector2.new(main.Position.X.Offset, main.Position.Y.Offset)
    end
end)
UIS.InputChanged:Connect(function(input)
    if drag.On and input.UserInputType == Enum.UserInputType.Touch then
        main.Position = UDim2.new(0, drag.Origin.X + input.Position.X - drag.Start.X,
                                  0, drag.Origin.Y + input.Position.Y - drag.Start.Y)
    end
end)
UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch then drag.On = false end
end)

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1,-16,0,44)
status.Position = UDim2.new(0,8,0,54)
status.BackgroundTransparency = 1
status.TextColor3 = Color3.fromRGB(255,70,80)
status.TextSize = 12
status.Font = Enum.Font.GothamBold
status.Parent = main

local list = Instance.new("ScrollingFrame")
list.Size = UDim2.new(1,-16,0,165)
list.Position = UDim2.new(0,8,0,106)
list.BackgroundColor3 = Color3.fromRGB(18,0,22)
list.BackgroundTransparency = 0.3
list.BorderSizePixel = 0
list.ScrollBarThickness = 5
list.Parent = main

local selected = nil
local function refresh()
    for _,c in ipairs(list:GetChildren()) do if c:IsA("TextButton") then c:Destroy() end end
    local y = 0
    for _,p in ipairs(Players:GetPlayers()) do
        if p ~= player then
            local b = Instance.new("TextButton")
            b.Size = UDim2.new(1,-6,0,30)
            b.Position = UDim2.new(0,3,0,y)
            b.BackgroundColor3 = selected == p and Color3.fromRGB(170,0,30) or Color3.fromRGB(28,4,34)
            b.TextColor3 = Color3.fromRGB(255,255,255)
            b.Text = (selected == p and "> " or "   ")..p.DisplayName.." ("..p.Name..")"
            b.TextSize = 12
            b.Font = Enum.Font.GothamBold
            b.Parent = list
            y = y + 34
            b.MouseButton1Click:Connect(function()
                if DIRECT.Running and DIRECT.Target == p then
                    DIRECT.Running = false
                    DIRECT.Target = nil
                    selected = nil
                    returnHome()
                else
                    selected = p
                    DIRECT.Target = p
                    DIRECT.Running = true
                    DIRECT.Ticks = 0
                    DIRECT.Err = ""
                    DIRECT.Broken = false
                    DIRECT.Angle = 0
                    local hr = dirRoot(player)
                    DIRECT.Home = hr and hr.CFrame or nil
                    DIRECT.Root = dirRoot(p)
                    protectSelf()
                    addVisuals(p)
                    pcall(function()
                        local ch = p.Character
                        if ch then
                            for _,o in ipairs(ch:GetDescendants()) do
                                if o:IsA("JointInstance") or o:IsA("WeldConstraint") then o:Destroy() end
                            end
                            local h = ch:FindFirstChildOfClass("Humanoid")
                            if h then
                                h.BreakJointsOnDeath = true
                                h.Health = 0
                                pcall(function() h:TakeDamage(math.huge) end)
                            end
                            serverKill(p)
                        end
                    end)
                end
                refresh()
            end)
        end
    end
    list.CanvasSize = UDim2.new(0,0,0,y)
end

local close = Instance.new("TextButton")
close.Size = UDim2.new(0,28,0,28)
close.Position = UDim2.new(1,-32,0,8)
close.BackgroundColor3 = Color3.fromRGB(140,0,24)
close.Text = "X"
close.TextColor3 = Color3.fromRGB(255,255,255)
close.Font = Enum.Font.GothamBlack
close.Parent = main
close.MouseButton1Click:Connect(function()
    DIRECT.Running = false
    returnHome()
    scr:Destroy()
end)

local ui = 0
RunService.Heartbeat:Connect(function()
    ui = ui + 1
    if ui % 10 ~= 0 then return end
    status.Text = "TARGET: "..(selected and (selected.DisplayName or selected.Name) or "none")
        .." | FLING: "..tostring(DIRECT.Running)
        .." | HR="..tostring(dirRoot(player) ~= nil)
        .." | TR="..tostring(DIRECT.Target and dirRoot(DIRECT.Target) ~= nil)
        ..(DIRECT.Err ~= "" and ("\nERR: "..DIRECT.Err) or "")
end)

protectSelf()
refresh()
