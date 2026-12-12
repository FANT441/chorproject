--[[ CHOR FLING V1 : all SCRIPSTERLINGS fling/target/support modules in one ]]
local ENV = getgenv()
local G = ENV
local globals = (getfenv and getfenv(0)) or _G

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer
if not player then return end

-- shared context: modules isi table me globals likhte hain
local context = setmetatable({}, {__index = function(_, key)
    return globals[key]
end})
context.game = game
context.workspace = workspace
context.Players = Players
context.RunService = RunService
context.UserInputService = game:GetService("UserInputService")
context.playerGui = player:WaitForChild("PlayerGui")
context.player = player
context.LocalPlayer = player
context.isES = true
context.getgenv = function() return context end
context._genv = context.getgenv
context._G = context
context.Settings = {}
context.SaveLocalData = function() end

-- stubs jo modules expect karte hain
context.TargetRootResolver = {
    Resolve = function(_, target, _)
        local c = target and target.Character
        return c and c:FindFirstChild("HumanoidRootPart")
    end
}
context.Fling2Core = {Running=false, SetTarget=function() end, Stop=function() end}
context.CarFling = {Running=false, Stop=function() end}
context.Fling2AutoController = {Running=false}
context.ExperimentalFlingCore = {IsAuthorized=function() return true end}
for _, n in ipairs({"UpdateFling2Panel","UpdateContactFlingPanel","UpdateAdjustableContactFlingPanel",
    "UpdateCarFling2Panel","UpdateAnchorPanel","UpdateMoveAnchoredPanel","UpdateAutoAnchorPanel",
    "UpdateCameraControlPanel","UpdateCinematicCameraPanel","UpdateFlightControlPanel","UpdateMovementControlPanel"}) do
    context[n] = function() end
end
G.CHOR_FLING_CTX = context


-- =========================================================
-- DIRECT FLING LOOP : nam par click = start, dobara click = stop
-- =========================================================
local DIRECT = {Running=false, Target=nil, Ticks=0, Err="", Broken=false}

-- SELF SAFE: tum kabhi nahi maroge
local function protectSelf()
    pcall(function()
        local ch = player.Character
        local hum = ch and ch:FindFirstChildOfClass("Humanoid")
        if not hum then return end
        hum.BreakJointsOnDeath = false
        hum.MaxHealth = 1000000
        if hum.Health < 1000000 then hum.Health = 1000000 end
        hum.PlatformStand = false
        pcall(function() hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false) end)
    end)
end
protectSelf()
local FLING_POWER = 100000000000 -- 2x (purana 5e10)
-- SELF spin wahi 5e10: tumhara character na toote
local SELF_SPIN = Vector3.new(50000000000,50000000000,50000000000)
local function dirRoot(plr)
    local ch = plr and plr.Character
    if ch then local r=ch:FindFirstChild("HumanoidRootPart") if r then return r end end
    local ok, model = pcall(function() return workspace:FindFirstChild(plr and plr.Name or "") end)
    if ok and model then local r=model:FindFirstChild("HumanoidRootPart") if r then return r end end
    return nil
end
task.spawn(function()
    while true do
        task.wait()
        if DIRECT.Running then
            DIRECT.Ticks = DIRECT.Ticks + 1
            local ok, e = pcall(function()
                protectSelf()
                local hr = dirRoot(player)
                local tr = dirRoot(DIRECT.Target)
                if not hr or not tr then return end
                local toTarget = (tr.Position - hr.Position)
                local dist = toTarget.Magnitude
                local d = (dist > 0.01) and toTarget.Unit or Vector3.new(0,1,0)
                -- har taraf se: target ke andar + random offset
                local side = Vector3.new(
                    (math.random(0,1)==0 and -1 or 1),
                    (math.random(0,1)==0 and -1 or 1),
                    (math.random(0,1)==0 and -1 or 1)
                ).Unit
                hr.CFrame = CFrame.new(tr.Position + side * 1.5)
                if dist > 8 then
                    hr.AssemblyLinearVelocity = d * FLING_POWER
                    hr.Velocity = d * FLING_POWER
                end
                hr.CanCollide = false
                hr.AssemblyLinearVelocity = d * FLING_POWER
                hr.AssemblyAngularVelocity = SELF_SPIN
                hr.Velocity = d * FLING_POWER
                local ch = DIRECT.Target.Character
                if ch then
                    -- joints ek baar tod do (parts alag ho jayein)
                    if not DIRECT.Broken then
                        DIRECT.Broken = true
                        pcall(function()
                            for _, o in ipairs(ch:GetDescendants()) do
                                if o:IsA("JointInstance") or o:IsA("WeldConstraint") then o:Destroy() end
                            end
                        end)
                    end
                    -- HAR CHOTA PART: alag direction + CFrame jump
                    for _, part in ipairs(ch:GetDescendants()) do
                        if part:IsA("BasePart") and not part.Anchored then
                            pcall(function()
                                local pd = Vector3.new(
                                    (math.random(0,1)==0 and -1 or 1)*math.random(1,9),
                                    (math.random(0,1)==0 and -1 or 1)*math.random(1,9),
                                    (math.random(0,1)==0 and -1 or 1)*math.random(1,9)
                                ).Unit
                                part.CanCollide = false
                                if DIRECT.Ticks % 3 == 0 then
                                    part.CFrame = part.CFrame + pd * math.random(50, 300)
                                end
                                part.AssemblyLinearVelocity = pd * FLING_POWER
                                part.AssemblyAngularVelocity = Vector3.new(FLING_POWER,FLING_POWER,FLING_POWER)
                                part.Velocity = pd * FLING_POWER
                                part.RotVelocity = Vector3.new(FLING_POWER,FLING_POWER,FLING_POWER)
                            end)
                        end
                    end
                end
            end)
            if not ok then DIRECT.Err = tostring(e) end
        end
    end
end)

-- ================= CHOR FLING V1 GUI =================
local scr = Instance.new("ScreenGui")
scr.Name = "CHOR_FLING_V1"
scr.ResetOnSpawn = false
scr.IgnoreGuiInset = true
scr.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
scr.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 300, 0, 210)
main.Position = UDim2.new(0.5,-150,0.5,-105)
main.BackgroundColor3 = Color3.fromRGB(8,0,12)
main.BorderSizePixel = 0
main.Active = true
main.Draggable = true
main.Parent = scr

local pic = Instance.new("ImageLabel")
pic.Size = UDim2.new(1,0,1,0)
pic.Image = "rbxassetid://101178657287568"
pic.BackgroundTransparency = 1
pic.ScaleType = Enum.ScaleType.Fit
pic.ImageTransparency = 0.55
pic.Parent = main

local icon = Instance.new("ImageLabel")
icon.Size = UDim2.new(0,34,0,34)
icon.Position = UDim2.new(0,6,0,6)
icon.Image = "rbxassetid://95179871657877"
icon.BackgroundTransparency = 1
icon.Parent = main

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,-50,0,34)
title.Position = UDim2.new(0,42,0,6)
title.BackgroundTransparency = 1
title.Text = "CHOR  FLING  V1"
title.TextColor3 = Color3.fromRGB(255,40,60)
title.TextSize = 16
title.Font = Enum.Font.GothamBlack
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = main

-- touch drag (mouse ke liye main.Draggable = true upar hai)
local drag = {On=false, Start=nil, Origin=nil}
title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch then
        drag.On = true
        drag.Start = Vector2.new(input.Position.X, input.Position.Y)
        drag.Origin = Vector2.new(main.Position.X.Offset, main.Position.Y.Offset)
    end
end)
game:GetService("UserInputService").InputChanged:Connect(function(input)
    if drag.On and input.UserInputType == Enum.UserInputType.Touch then
        main.Position = UDim2.new(0, drag.Origin.X + input.Position.X - drag.Start.X,
                                  0, drag.Origin.Y + input.Position.Y - drag.Start.Y)
    end
end)
game:GetService("UserInputService").InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch then drag.On = false end
end)

local selected = nil
local status = Instance.new("TextLabel")
status.Size = UDim2.new(1,-12,0,38)
status.Position = UDim2.new(0,6,0,42)
status.BackgroundTransparency = 1
status.TextColor3 = Color3.fromRGB(255,70,80)
status.TextSize = 10
status.Font = Enum.Font.GothamBold
status.Parent = main

local list = Instance.new("ScrollingFrame")
list.Size = UDim2.new(1,-12,0,115)
list.Position = UDim2.new(0,6,0,84)
list.BackgroundColor3 = Color3.fromRGB(18,0,22)
list.BackgroundTransparency = 0.3
list.BorderSizePixel = 0
list.ScrollBarThickness = 5
list.Parent = main

local function refresh()
    for _,c in ipairs(list:GetChildren()) do if c:IsA("TextButton") then c:Destroy() end end
    local y=0
    for _,p in ipairs(Players:GetPlayers()) do
        if p~=player then
            local b=Instance.new("TextButton")
            b.Size=UDim2.new(1,-6,0,26)
            b.Position=UDim2.new(0,3,0,y)
            b.BackgroundColor3=(selected==p) and Color3.fromRGB(170,0,30) or Color3.fromRGB(28,4,34)
            b.TextColor3=Color3.fromRGB(255,255,255)
            b.Text=(selected==p and "> " or "   ")..p.DisplayName.." ("..p.Name..")"
            b.TextSize=10
            b.Font=Enum.Font.GothamBold
            b.Parent=list
            y=y+30
            b.MouseButton1Click:Connect(function()
                -- TOGGLE: same nam doosri baar = STOP
                if DIRECT.Running and DIRECT.Target == p then
                    DIRECT.Running = false
                    DIRECT.Target = nil
                    selected = nil
                    pcall(function() if context.Fling2EfficientCore then context.Fling2EfficientCore:Stop() end end)
                else
                    selected = p
                    DIRECT.Target = p
                    DIRECT.Running = true
                    DIRECT.Ticks = 0
                    DIRECT.Err = ""
                    DIRECT.Broken = false
                    -- sirf DIRECT chalega: module Start nahi (checkpoint reset se ladta tha)
                    pcall(function()
                        if context.Fling2EfficientCore then context.Fling2EfficientCore:SetTarget(p) end
                    end)
                end
                refresh()
            end)
        end
    end
    list.CanvasSize=UDim2.new(0,0,0,y)
end

local close=Instance.new("TextButton")
close.Size=UDim2.new(0,24,0,24)
close.Position=UDim2.new(1,-28,0,4)
close.BackgroundColor3=Color3.fromRGB(140,0,24)
close.Text="X"
close.TextColor3=Color3.fromRGB(255,255,255)
close.Font=Enum.Font.GothamBlack
close.Parent=main
close.MouseButton1Click:Connect(function()
    pcall(function()
        for _,k in ipairs({"Fling2AutoController","Fling2EfficientCore","AdjustableContactFlingController",
            "ContactFlingController","CarFling2Delta","CarFling2Xeno","XenoFlingReplicationAssist"}) do
            local o=context[k]
            if o then if o.Running then o:Stop() end if o.Destroy then o:Destroy() end end
        end
    end)
    scr:Destroy()
end)

local ui=0
RunService.Heartbeat:Connect(function()
    ui=ui+1
    if ui%10~=0 then return end
    status.Text="TARGET: "..(selected and (selected.DisplayName or selected.Name) or "none")
        .."  |  FLING: "..tostring(DIRECT.Running)
        .."  HR="..tostring(dirRoot(player)~=nil)
        .."  TR="..tostring(DIRECT.Target and dirRoot(DIRECT.Target)~=nil)
        ..(DIRECT.Err~="" and ("\nERR: "..DIRECT.Err) or "")
end)

refresh()
local function MOD_FlingEfficient(context)
	local LocalPlayer = player
local CONFIG = {
	SHORT_STABILITY_TEST = false, -- Original lateral thrust and rotation restored.
	VERTICAL_DISTANCE = 1.5,
	LINEAR_SPEED = 900000000,
	ANGULAR_SPEED = 900000000,
	FLINGER_VELOCITY = Vector3.new(900000000, 900000000, 900000000),
	MAX_FORCE = Vector3.new(math.huge, math.huge, math.huge),
	P = 1250,

	-- Force Target / Recovery
	RECOVERY_DISTANCE = 80,       -- si te alejas más → RECOVERY
	NEAR_DISTANCE = 6,            -- se considera recuperado
	REQUIRED_NEAR_FRAMES = 4,     -- frames consecutivos cerca para salir de RECOVERY
	MAX_RECOVERY_ATTEMPTS = 40,

	-- Front Flip
	FRONT_FLIP_SPEED = 60,        -- rad/s
	NEAR_MIN_TIME = 0.040,
	NEAR_MAX_TIME = 0.085,
	DIRECT_RETURN_TOLERANCE = 4,
	FAR_DISTANCES = {4487425, 7554477, 9193601, 11000000, 12572022, 15000000, 17003482, 21098414},
}

--------------------------------------------------
-- PROVIDER
--------------------------------------------------

local Provider = {}

function Provider:GetLocalCharacter()
	return LocalPlayer.Character
end

function Provider:GetTargetOptions()
	local result = {}
	for _, player in ipairs(Players:GetPlayers()) do
		if player ~= LocalPlayer then
			table.insert(result, player)
		end
	end
	return result
end

function Provider:ResolveTarget(option)
	if typeof(option) == "Instance" and option:IsA("Player") then
		return option
	end
	if typeof(option) == "Instance" and option:IsA("Model") and option.Parent then
		return option
	end
	return nil
end

function Provider:GetCharacterFromTarget(target)
	if not target then return nil end
	if target:IsA("Player") then
		return target.Character
	end
	return target
end

--------------------------------------------------
-- CORE
--------------------------------------------------

local VR7EfficientCore = {}
VR7EfficientCore.__index = VR7EfficientCore

function VR7EfficientCore.new(provider)
	local self = setmetatable({}, VR7EfficientCore)
	self.Provider = provider
	self.Running = false
	self.Stopping = false
	self.StopCycle = 0
	self.Connection = nil
	self.Flinger = nil
	self.AttackerCheckpoint = nil
	self.LastReturnCheckpoint = nil
	self.Direction = 1
	self.SelectedTarget = nil
	self.ShortDisplacementEnabled = false
	self.ShortContactTime = 0.05
	self.ShortHomeInterval = 0.05
	self.HomeUntil = 0
	self.ShortTravelTime = 0
	self.ShortTravel = nil
	self.ShortApproachAngle = 0
	self.ShortContactHeight = 1.5
	self.ShortAngleCos = 1
	self.ShortAngleSin = 0
	self.ShortOrbitDistance = 0
	self.ShortOrbitDirection = Vector3.new(1,0,0)
	self.WaitingForTarget = false
	self.WaitingForLocalCharacter = false
	self.CurrentAttackerRoot = nil
	self.CurrentTargetRoot = nil

	-- Front Flip
	self.FrontFlipEnabled = false
	self.FrontFlipAngular = nil
	self.FrontFlipAttachment = nil

	-- Force Target
	self.LastTargetCFrame = nil
	self.DistanceFromTarget = 0
	self.State = "IDLE" -- IDLE / NORMAL / RECOVERY
	self.RecoveryConsecutiveNear = 0

	return self
end

local function getParts(character)
	if not character then return nil, nil end
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	local root = character:FindFirstChild("HumanoidRootPart")
	if not humanoid or humanoid.Health <= 0 or not root then
		return nil, nil
	end
	return humanoid, root
end

function VR7EfficientCore:SetTarget(option)
	local resolved = self.Provider:ResolveTarget(option)
	self.SelectedTarget = resolved
	return resolved ~= nil
end

function VR7EfficientCore:GetTarget()
	return self.SelectedTarget
end

function VR7EfficientCore:SetShortDisplacementEnabled(enabled)
	self.ShortDisplacementEnabled = enabled and true or false
end

function VR7EfficientCore:IsShortDisplacementEnabled()
	return self.ShortDisplacementEnabled
end

function VR7EfficientCore:IsStableShortMode()
	return CONFIG.SHORT_STABILITY_TEST and self.ShortDisplacementEnabled
end

function VR7EfficientCore:GetFlingerVelocity()
	return self:IsStableShortMode() and Vector3.new(0, CONFIG.FLINGER_VELOCITY.Y, 0) or CONFIG.FLINGER_VELOCITY
end

function VR7EfficientCore:GetFlingerMaxForce()
	return self:IsStableShortMode() and Vector3.new(0, CONFIG.MAX_FORCE.Y, 0) or CONFIG.MAX_FORCE
end

function VR7EfficientCore:SetShortContactTime(value)
	value = tonumber(value)
	if not value or value ~= value or math.abs(value) == math.huge then return false end
	self.ShortContactTime = math.clamp(math.floor(value * 20 + 0.5) / 20, 0.05, 0.30)
	return true
end

function VR7EfficientCore:GetContactDuration(initial)
	if self.ShortDisplacementEnabled then return self.ShortContactTime end
	if initial then return CONFIG.NEAR_MIN_TIME end
	return CONFIG.NEAR_MIN_TIME + math.random() * (CONFIG.NEAR_MAX_TIME - CONFIG.NEAR_MIN_TIME)
end

function VR7EfficientCore:SetShortHomeInterval(value)
	value = tonumber(value)
	if not value or value ~= value or math.abs(value) == math.huge then return false end
	self.ShortHomeInterval = math.clamp(math.floor(value * 20 + 0.5) / 20, 0.05, 1)
	if self.Running and self.ShortDisplacementEnabled and self.EfficientPhase == "HOME" then
		self.HomeUntil = os.clock() + self.ShortHomeInterval
	end
	return true
end

function VR7EfficientCore:SetShortTravelTime(value)
	value = tonumber(value)
	if not value or value ~= value or math.abs(value) == math.huge then return false end
	self.ShortTravelTime = math.clamp(math.floor(value * 20 + 0.5) / 20, 0, 2)
	return true
end

function VR7EfficientCore:SetShortContactHeight(value)
	value = tonumber(value)
	if not value or value ~= value or math.abs(value) == math.huge then return false end
	self.ShortContactHeight = math.clamp(math.floor(value*10+0.5)/10,0,1.5)
	return true
end

function VR7EfficientCore:GetContactHeight()
	return self.ShortDisplacementEnabled and self.ShortContactHeight or CONFIG.VERTICAL_DISTANCE
end

function VR7EfficientCore:SetShortApproachAngle(value)
	value = tonumber(value)
	if not value or value ~= value or math.abs(value) == math.huge then return false end
	self.ShortApproachAngle = math.clamp(math.floor(value+0.5),0,90)
	local radians = math.rad(self.ShortApproachAngle)
	self.ShortAngleCos = self.ShortApproachAngle == 90 and 0 or math.cos(radians)
	self.ShortAngleSin = math.sin(radians)
	return true
end

function VR7EfficientCore:GetShortHome(targetRoot)
	if Fling2AutoController and Fling2AutoController.Running then return self.AttackerCheckpoint end
	if not targetRoot then return self.AttackerCheckpoint end
	local offset = self.ShortOrbitDirection * (self.ShortOrbitDistance*self.ShortAngleCos)
		+ Vector3.new(0,self.ShortOrbitDistance*self.ShortAngleSin,0)
	return CFrame.new(targetRoot.Position+offset) * self.AttackerCheckpoint.Rotation
end

function VR7EfficientCore:BeginShortTravel(phase, root)
	self:DestroyFlinger()
	self:DestroyFrontFlip()
	self.EfficientPhase = phase
	self.ShortTravel = {From=root.CFrame,Started=os.clock(),Duration=self.ShortTravelTime}
	root.AssemblyLinearVelocity = Vector3.zero
	root.AssemblyAngularVelocity = Vector3.zero
end

function VR7EfficientCore:AdvanceShortTravel(root, targetRoot)
	local travel = self.ShortTravel
	if not travel then return false end
	local returning = self.EfficientPhase == "TO_HOME"
	local goal = returning and self:GetShortHome(targetRoot) or
		(CFrame.new((targetRoot.CFrame * CFrame.new(0, self:GetContactHeight() * self.Direction, 0)).Position) * travel.From.Rotation)
	local alpha = travel.Duration == 0 and 1 or math.clamp((os.clock()-travel.Started)/travel.Duration,0,1)
	root.CFrame = travel.From:Lerp(goal,alpha)
	root.AssemblyLinearVelocity = Vector3.zero
	root.AssemblyAngularVelocity = Vector3.zero
	if alpha < 1 then return false end
	self.ShortTravel = nil
	if returning then
		self.EfficientPhase = "HOME"
		self.HomeUntil = os.clock() + self.ShortHomeInterval
		if Fling2AutoController and Fling2AutoController.Running then Fling2AutoController:OnReturned() end
		return false
	end
	self.EfficientPhase = "NEAR"
	self.NearUntil = os.clock() + self:GetContactDuration()
	return true
end

function VR7EfficientCore:WaitForShortRespawn()
	if self.WaitingForLocalCharacter then return end
	self.WaitingForLocalCharacter = true
	self.CurrentAttackerRoot = nil
	self.ShortTravel = nil
	self:DestroyFlinger()
	self:DestroyFrontFlip()
end

function VR7EfficientCore:HoldShortHome(root, targetRoot)
	if self.Flinger then self:DestroyFlinger() end
	if self.FrontFlipAngular or self.FrontFlipAttachment then self:DestroyFrontFlip() end
	if self.AttackerCheckpoint then root.CFrame = self:GetShortHome(targetRoot) end
	root.AssemblyLinearVelocity = Vector3.zero
	root.AssemblyAngularVelocity = Vector3.zero
end

--------------------------------------------------
-- FRONT FLIP
--------------------------------------------------

function VR7EfficientCore:DestroyFrontFlip()
	if self.FrontFlipAngular then
		pcall(function() self.FrontFlipAngular:Destroy() end)
		self.FrontFlipAngular = nil
	end
	if self.FrontFlipAttachment then
		pcall(function() self.FrontFlipAttachment:Destroy() end)
		self.FrontFlipAttachment = nil
	end
end

function VR7EfficientCore:ActivateFrontFlip(root)
	self:DestroyFrontFlip()
	if self:IsStableShortMode() then return end
	if not root then return end

	local attachment = Instance.new("Attachment")
	attachment.Name = "FrontFlipAttachment"
	attachment.Parent = root

	local angular = Instance.new("AngularVelocity")
	angular.Name = "FrontFlipAngularVelocity"
	angular.Attachment0 = attachment
	angular.RelativeTo = Enum.ActuatorRelativeTo.Attachment0
	angular.AngularVelocity = Vector3.new(CONFIG.FRONT_FLIP_SPEED, 0, 0)
	angular.MaxTorque = math.huge
	angular.Parent = root

	self.FrontFlipAttachment = attachment
	self.FrontFlipAngular = angular
end

function VR7EfficientCore:SetFrontFlipEnabled(enabled)
	self.FrontFlipEnabled = enabled and true or false

	if not self.Running then
		self:DestroyFrontFlip()
		return
	end

	local _, root = getParts(self.Provider:GetLocalCharacter())
	if self.FrontFlipEnabled and root then
		self:ActivateFrontFlip(root)
	else
		self:DestroyFrontFlip()
	end
end

function VR7EfficientCore:EnsureFrontFlip(root)
	if self:IsStableShortMode() then self:DestroyFrontFlip(); return end
	if not self.FrontFlipEnabled or not root then
		return
	end
	if self.FrontFlipAngular and self.FrontFlipAngular.Parent == root then
		self.FrontFlipAngular.AngularVelocity = Vector3.new(CONFIG.FRONT_FLIP_SPEED, 0, 0)
		self.FrontFlipAngular.MaxTorque = math.huge
		return
	end
	self:ActivateFrontFlip(root)
end

--------------------------------------------------
-- FLINGER
--------------------------------------------------

function VR7EfficientCore:DestroyFlinger()
	if self.Flinger then
		pcall(function() self.Flinger:Destroy() end)
		self.Flinger = nil
	end
end

function VR7EfficientCore:Disconnect()
	if self.Connection then
		self.Connection:Disconnect()
		self.Connection = nil
	end
	self:DestroyFlinger()
	self:DestroyFrontFlip()
end

function VR7EfficientCore:CreateFlinger(root)
	self:DestroyFlinger()
	local bodyVelocity = Instance.new("BodyVelocity")
	bodyVelocity.Name = "VR7VerticalFlinger"
	bodyVelocity.P = CONFIG.P
	bodyVelocity.MaxForce = self:GetFlingerMaxForce()
	bodyVelocity.Velocity = self:GetFlingerVelocity()
	bodyVelocity.Parent = root
	self.Flinger = bodyVelocity
end

--------------------------------------------------
-- FORCE TARGET / RECOVERY
--------------------------------------------------

function VR7EfficientCore:UpdateLastTarget(currentTargetRoot)
	if currentTargetRoot then
		self.LastTargetCFrame = currentTargetRoot.CFrame
	end
	-- Si desaparece temporalmente, se conserva el último CFrame válido
end

function VR7EfficientCore:UpdateDistance(currentRoot)
	if currentRoot and self.LastTargetCFrame then
		self.DistanceFromTarget = (currentRoot.Position - self.LastTargetCFrame.Position).Magnitude
	else
		self.DistanceFromTarget = 0
	end
end

function VR7EfficientCore:GoNearLastTarget(currentRoot)
	if not currentRoot or not self.LastTargetCFrame then
		return
	end
	-- Posición relativa al último target conocido
	local desired = self.LastTargetCFrame * CFrame.new(0, CONFIG.VERTICAL_DISTANCE * self.Direction, 0)
	currentRoot.CFrame = CFrame.new(desired.Position) * currentRoot.CFrame.Rotation
end

function VR7EfficientCore:IsNearLastTarget(currentRoot)
	if not currentRoot or not self.LastTargetCFrame then
		return false
	end
	return (currentRoot.Position - self.LastTargetCFrame.Position).Magnitude <= CONFIG.NEAR_DISTANCE
end

--------------------------------------------------
-- START / STOP
--------------------------------------------------

function VR7EfficientCore:Start()
	-- Si INICIAR se pulsa durante la estabilización del Stop anterior,
	-- cancelar inmediatamente ese ciclo y liberar nuestro HumanoidRootPart.
	if self.Stopping then
		self.StopCycle = self.StopCycle + 1
		self.Stopping = false

		local _, currentRoot = getParts(self.Provider:GetLocalCharacter())
		if currentRoot then
			currentRoot.Anchored = false
			currentRoot.AssemblyLinearVelocity = Vector3.zero
			currentRoot.AssemblyAngularVelocity = Vector3.zero
		end
	end

	if self.Running then return true end
	if CarFling and CarFling.Running then CarFling:Stop() end
	if Fling2Core and Fling2Core.Running then Fling2Core:Stop() end

	local attackerCharacter = self.Provider:GetLocalCharacter()
	local targetCharacter = self.Provider:GetCharacterFromTarget(self.SelectedTarget)

	local attackerHumanoid, attackerRoot = getParts(attackerCharacter)
	local _, targetRoot = getParts(targetCharacter)
	if not targetRoot and not (Fling2AutoController and Fling2AutoController.Running) then
		targetRoot = TargetRootResolver:Resolve(self.SelectedTarget, 1)
	end

	if not attackerRoot then
		return false, "Tu personaje no está disponible."
	end
	if not targetRoot then
		return false, "El objetivo no tiene personaje cargado."
	end

	self:Disconnect()

	self.AttackerCheckpoint = attackerRoot.CFrame
	if self.ShortDisplacementEnabled and targetRoot then
		local offset = attackerRoot.Position-targetRoot.Position
		self.ShortOrbitDistance = offset.Magnitude
		local horizontal = Vector3.new(offset.X,0,offset.Z)
		if horizontal.Magnitude<0.001 then
			local look = targetRoot.CFrame.LookVector
			horizontal = Vector3.new(-look.X,0,-look.Z)
		end
		self.ShortOrbitDirection = horizontal.Magnitude>0.001 and horizontal.Unit or Vector3.new(1,0,0)
	end
	self.CurrentAttackerRoot = attackerRoot
	self.WaitingForLocalCharacter = false
	self.LastReturnCheckpoint = self.AttackerCheckpoint
	self.Direction = 1
	self.Running = true
	self.State = "NORMAL"
	self.RecoveryConsecutiveNear = 0
	self.LastTargetCFrame = targetRoot.CFrame
	self.CurrentTargetRoot = targetRoot
	self.WaitingForTarget = false
	self.DistanceFromTarget = 0
	self.EfficientPhase = self.ShortDisplacementEnabled and "HOME" or "NEAR"
	self.ShortTravel = nil
	self.HomeUntil = os.clock() + self.ShortHomeInterval
	self.NearUntil = os.clock() + self:GetContactDuration(true)
	self.ReturnSide = 1

	attackerHumanoid.PlatformStand = false
	attackerHumanoid.AutoRotate = true
	pcall(function()
		attackerHumanoid:ChangeState(Enum.HumanoidStateType.FallingDown)
	end)

	self:CreateFlinger(attackerRoot)

	if self.FrontFlipEnabled then
		self:ActivateFrontFlip(attackerRoot)
	end

	self.Connection = RunService.Heartbeat:Connect(function()
		if not self.Running then return end
		local currentHumanoid, currentRoot = getParts(self.Provider:GetLocalCharacter())
		if currentHumanoid and currentRoot and Fling2AutoController and Fling2AutoController.Running then Fling2AutoController:CheckTarget() end
		local _, currentTargetRoot = getParts(self.Provider:GetCharacterFromTarget(self.SelectedTarget))
		if not currentHumanoid or not currentRoot then
			if self.ShortDisplacementEnabled then self:WaitForShortRespawn() else self:Stop() end
			return
		end
		if self.ShortDisplacementEnabled and (self.WaitingForLocalCharacter or self.CurrentAttackerRoot ~= currentRoot) then
			self.WaitingForLocalCharacter = false
			self.CurrentAttackerRoot = currentRoot
			self.ShortTravel = nil
			self.EfficientPhase = "HOME"
			self.HomeUntil = os.clock() + self.ShortHomeInterval
			self.Direction = 1
			self.ReturnSide = 1
			currentHumanoid.PlatformStand = false
			currentHumanoid.AutoRotate = true
			self:HoldShortHome(currentRoot,currentTargetRoot)
		end

		-- Both modes keep the selected Player across target death/respawn.
		do
			if not currentTargetRoot then
				if not self.WaitingForTarget then
					self.WaitingForTarget = true
					self.ShortTravel = nil
					self.CurrentTargetRoot = nil
					self:DestroyFlinger()
					self:DestroyFrontFlip()
				end
				if self.AttackerCheckpoint then currentRoot.CFrame = self.AttackerCheckpoint end
				currentRoot.AssemblyLinearVelocity = Vector3.zero
				currentRoot.AssemblyAngularVelocity = Vector3.zero
				return
			end
			if self.WaitingForTarget or self.CurrentTargetRoot ~= currentTargetRoot then
				self.WaitingForTarget = false
				self.CurrentTargetRoot = currentTargetRoot
				self.EfficientPhase = self.ShortDisplacementEnabled and "HOME" or "NEAR"
				self.ShortTravel = nil
				self.HomeUntil = os.clock() + self.ShortHomeInterval
				self.NearUntil = os.clock() + self:GetContactDuration(true)
				self.Direction = 1
				self.ReturnSide = 1
				if not self.ShortDisplacementEnabled and self.FrontFlipEnabled then self:ActivateFrontFlip(currentRoot) end
			end
		end
		self:UpdateLastTarget(currentTargetRoot)
		if self.ShortDisplacementEnabled and self.EfficientPhase == "HOME" then
			self:HoldShortHome(currentRoot,currentTargetRoot)
			if os.clock() < self.HomeUntil then return end
			self:BeginShortTravel("TO_TARGET",currentRoot)
		end
		if self.ShortDisplacementEnabled and self.ShortTravel then
			if not self:AdvanceShortTravel(currentRoot,currentTargetRoot) then return end
		end
		if not self.Flinger or self.Flinger.Parent ~= currentRoot then self:CreateFlinger(currentRoot) end
		self.Flinger.Velocity = self:GetFlingerVelocity()
		self.Flinger.MaxForce = self:GetFlingerMaxForce()
		self.Flinger.P = CONFIG.P
		if self.ShortDisplacementEnabled then self:EnsureFrontFlip(currentRoot) end

		local function placeNear()
			self.Direction = -self.Direction
			local desired = currentTargetRoot.CFrame * CFrame.new(0, self:GetContactHeight() * self.Direction, 0)
			currentRoot.CFrame = CFrame.new(desired.Position) * currentRoot.CFrame.Rotation
			currentRoot.AssemblyLinearVelocity = Vector3.new(0, CONFIG.LINEAR_SPEED * self.Direction, 0)
			currentRoot.AssemblyAngularVelocity = self:IsStableShortMode() and Vector3.zero or Vector3.new(CONFIG.ANGULAR_SPEED, CONFIG.ANGULAR_SPEED, CONFIG.ANGULAR_SPEED)
		end

		if self.ShortDisplacementEnabled then
			-- Short loop: home -> live target -> contact -> original home, never FAR.
			if os.clock() >= self.NearUntil then
				self:BeginShortTravel("TO_HOME",currentRoot)
				self:AdvanceShortTravel(currentRoot,currentTargetRoot)
			else
				placeNear()
			end
			return
		end

		if self.EfficientPhase == "NEAR" then
			placeNear()
			if os.clock() >= self.NearUntil then self.EfficientPhase = "FAR" end
		elseif self.EfficientPhase == "FAR" then
			local far = CONFIG.FAR_DISTANCES[math.random(1, #CONFIG.FAR_DISTANCES)]
			local sx = math.random(0, 1) == 0 and -1 or 1
			local sz = math.random(0, 1) == 0 and -1 or 1
			currentRoot.CFrame = CFrame.new(currentTargetRoot.Position + Vector3.new(far * sx, far * 0.15 * self.Direction, far * sz))
			currentRoot.AssemblyLinearVelocity = CONFIG.FLINGER_VELOCITY
			self.EfficientPhase = "RETURN_DIRECT"
		elseif self.EfficientPhase == "RETURN_DIRECT" then
			placeNear()
			self.EfficientPhase = "VERIFY_RETURN"
		elseif self.EfficientPhase == "VERIFY_RETURN" then
			if (currentRoot.Position - currentTargetRoot.Position).Magnitude <= CONFIG.DIRECT_RETURN_TOLERANCE then
				self.EfficientPhase = "NEAR"
				self.NearUntil = os.clock() + self:GetContactDuration()
			else
				self.ReturnSide = -self.ReturnSide
				self.EfficientPhase = "RETURN_16"
			end
		elseif self.EfficientPhase == "RETURN_16" then
			currentRoot.CFrame = currentTargetRoot.CFrame * CFrame.new(0, CONFIG.VERTICAL_DISTANCE * self.Direction, 16 * self.ReturnSide)
			self.EfficientPhase = "RETURN_NEAR"
		else
			placeNear()
			self.EfficientPhase = "NEAR"
			self.NearUntil = os.clock() + self:GetContactDuration()
		end
	end)

	return true
end

function VR7EfficientCore:Stop()
	local wasRunning = self.Running

	-- Si ya existe un Stop estabilizando, no iniciar otro encima.
	if self.Stopping then
		return wasRunning
	end

	self.Running = false
	self.WaitingForTarget = false
	self.WaitingForLocalCharacter = false
	self.CurrentAttackerRoot = nil
	self.ShortTravel = nil
	self.CurrentTargetRoot = nil
	self.State = "IDLE"
	self.Stopping = true

	-- Nuevo identificador de este ciclo de estabilización.
	self.StopCycle = self.StopCycle + 1
	local myStopCycle = self.StopCycle

	-- Primero cortar el flujo activo y destruir fuerzas creadas por el script.
	self:Disconnect()

	local attackerCharacter = self.Provider:GetLocalCharacter()
	local humanoid, root = getParts(attackerCharacter)
	local checkpoint = self.AttackerCheckpoint

	if not root then
		self.Stopping = false
		self.AttackerCheckpoint = nil
		return wasRunning
	end

	local previousAnchored = root.Anchored

	local function clearPhysicsAndHold()
		-- Si otro Start canceló este Stop, salir sin tocar el nuevo ciclo.
		if self.StopCycle ~= myStopCycle then
			return false
		end

		if not root or not root.Parent then
			return false
		end

		-- Limpiar impulso residual.
		root.AssemblyLinearVelocity = Vector3.zero
		root.AssemblyAngularVelocity = Vector3.zero

		-- Mantener exactamente el checkpoint guardado al activar.
		if checkpoint then
			root.CFrame = checkpoint
		end

		root.AssemblyLinearVelocity = Vector3.zero
		root.AssemblyAngularVelocity = Vector3.zero
		return true
	end

	--------------------------------------------------
	-- 1) PRIMERO VOLVER AL CHECKPOINT
	--------------------------------------------------
	root.AssemblyLinearVelocity = Vector3.zero
	root.AssemblyAngularVelocity = Vector3.zero

	if checkpoint then
		root.CFrame = checkpoint
	end

	root.AssemblyLinearVelocity = Vector3.zero
	root.AssemblyAngularVelocity = Vector3.zero

	--------------------------------------------------
	-- 2) DESPUÉS ANCLAR EN ESE CHECKPOINT
	--------------------------------------------------
	root.Anchored = true

	--------------------------------------------------
	-- 3) ESTABILIZAR 2 SEGUNDOS, FRAME POR FRAME
	--------------------------------------------------
	local stabilizationStart = os.clock()
	while os.clock() - stabilizationStart < 2 do
		RunService.Heartbeat:Wait()

		-- Un nuevo Start invalida inmediatamente este Stop.
		if self.StopCycle ~= myStopCycle then
			return wasRunning
		end

		if not clearPhysicsAndHold() then
			break
		end
	end

	-- Si se canceló justo al salir del bucle, no interferir con Start().
	if self.StopCycle ~= myStopCycle then
		return wasRunning
	end

	--------------------------------------------------
	-- 4) LIMPIEZA FINAL ANTES DE DESANCLAR
	--------------------------------------------------
	clearPhysicsAndHold()

	if root and root.Parent then
		-- Normalmente era false; restauramos el estado que tenía antes.
		root.Anchored = previousAnchored
		root.AssemblyLinearVelocity = Vector3.zero
		root.AssemblyAngularVelocity = Vector3.zero
	end

	if humanoid and humanoid.Parent then
		humanoid.PlatformStand = false
		humanoid.AutoRotate = true
		pcall(function()
			humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
		end)
	end

	--------------------------------------------------
	-- 5) UN FRAME LIBRE + ÚLTIMA LIMPIEZA
	--------------------------------------------------
	RunService.Heartbeat:Wait()

	if self.StopCycle ~= myStopCycle then
		return wasRunning
	end

	if root and root.Parent then
		root.AssemblyLinearVelocity = Vector3.zero
		root.AssemblyAngularVelocity = Vector3.zero
	end

	self.AttackerCheckpoint = nil
	self.Direction = 1
	self.LastTargetCFrame = nil
	self.DistanceFromTarget = 0
	self.RecoveryConsecutiveNear = 0
	self.Stopping = false

	return wasRunning
end

function VR7EfficientCore:ForceReturn()
	if self.Running then return false, "Desactiva Fling 2 eficiente antes de forzar el regreso." end
	local checkpoint = self.AttackerCheckpoint or self.LastReturnCheckpoint
	local humanoid, root = getParts(self.Provider:GetLocalCharacter())
	if not checkpoint then return false, "No hay un checkpoint guardado." end
	if not root then return false, "Tu personaje no está disponible." end
	local previousAnchored = root.Anchored
	root.Anchored = true
	local holdStarted = os.clock()
	while os.clock() - holdStarted < 0.35 do
		RunService.Heartbeat:Wait()
		if not root.Parent then return false, "Tu personaje ya no está disponible." end
		root.CFrame = checkpoint
		root.AssemblyLinearVelocity = Vector3.zero
		root.AssemblyAngularVelocity = Vector3.zero
	end
	root.CFrame = checkpoint
	root.AssemblyLinearVelocity = Vector3.zero
	root.AssemblyAngularVelocity = Vector3.zero
	root.Anchored = previousAnchored
	if humanoid and humanoid.Parent then
		humanoid.PlatformStand = false
		humanoid.AutoRotate = true
		pcall(function() humanoid:ChangeState(Enum.HumanoidStateType.GettingUp) end)
	end
	return true
end

	Fling2EfficientCore = VR7EfficientCore.new(Provider)

	_fling2EfficientPlayerRemovingConn = Players.PlayerRemoving:Connect(function(leavingPlayer)
		if Fling2EfficientCore:GetTarget() == leavingPlayer then
			if Fling2AutoController and Fling2AutoController.Running then
				Fling2AutoController:SkipMissing(leavingPlayer)
			else
				if Fling2EfficientCore.Running then Fling2EfficientCore:Stop() end
				Fling2EfficientCore:SetTarget(nil)
				if UpdateFling2Panel then UpdateFling2Panel() end
			end
		end
	end)

	_fling2EfficientCharacterAddedConn = LocalPlayer.CharacterAdded:Connect(function()
		if Fling2EfficientCore.Running and Fling2EfficientCore:IsShortDisplacementEnabled() then
			Fling2EfficientCore:WaitForShortRespawn()
			if UpdateFling2Panel then UpdateFling2Panel() end
			return
		end
		if Fling2AutoController and Fling2AutoController.Running then
			Fling2AutoController:Stop()
		elseif Fling2EfficientCore.Running then
			Fling2EfficientCore:Stop()
		end
		Fling2EfficientCore.LastReturnCheckpoint = nil
		if UpdateFling2Panel then UpdateFling2Panel() end
	end)

	return true

end

local function MOD_FlingAuto(context)
	local controller={Running=false,CurrentTarget=nil,Cycle=0,Cursor=0}

	local function validTarget(target)
		if not target or target==player or not target.Parent then return false end
		local character=target.Character
		local humanoid=character and character:FindFirstChildOfClass("Humanoid")
		local root=character and character:FindFirstChild("HumanoidRootPart")
		return humanoid~=nil and humanoid.Health>0 and root~=nil
	end

	local function options()
		local result={}
		for _,target in ipairs(Fling2EfficientCore.Provider:GetTargetOptions()) do
			if target~=player then result[#result+1]=target end
		end
		table.sort(result,function(a,b) return a.UserId<b.UserId end)
		return result
	end

	local function nextTarget(self)
		local available=options()
		if #available==0 then return nil end
		for _,target in ipairs(available) do
			if target.UserId>self.Cursor and validTarget(target) then self.Cursor=target.UserId;return target end
		end
		for _,target in ipairs(available) do
			if validTarget(target) then self.Cursor=target.UserId;return target end
		end
		return nil
	end

	local function show(message)
		if UpdateFling2Panel then UpdateFling2Panel(message) end
	end

	function controller:Start()
		if self.Running then return true end
		self.Cursor=0
		local target=nextTarget(self)
		if not target then return false,isES and "No hay jugadores disponibles." or "No players are available." end
		if Fling2Core and Fling2Core.Running then Fling2Core:Stop() end
		if Fling2EfficientCore.Running then Fling2EfficientCore:Stop() end

		self.Running=true
		self.Cycle=self.Cycle+1
		self.CurrentTarget=target
		Fling2EfficientCore:SetTarget(target)
		Fling2EfficientCore:SetShortDisplacementEnabled(true)
		local ok,err=Fling2EfficientCore:Start()
		if not ok then
			self.Running=false
			self.CurrentTarget=nil
			return false,err
		end
		show((isES and "Objetivo automático: " or "Automatic target: ")..target.DisplayName)

		return true
	end

	function controller:OnReturned()
		if not self.Running then return end
		self.CurrentTarget=nextTarget(self)
		Fling2EfficientCore:SetTarget(self.CurrentTarget)
		self.RetryAt=os.clock()+.2
		show(self.CurrentTarget and ((isES and "Objetivo automático: " or "Automatic target: ")..self.CurrentTarget.DisplayName) or (isES and "Esperando jugadores…" or "Waiting for players…"))
	end
	function controller:CheckTarget()
		if not self.Running or validTarget(self.CurrentTarget) then return end
		if not self.CurrentTarget and os.clock()<(self.RetryAt or 0) then return end
		local core=Fling2EfficientCore
		core:DestroyFlinger();core:DestroyFrontFlip();core.ShortTravel=nil
		local c=player.Character;local root=c and c:FindFirstChild("HumanoidRootPart")
		if root then core:HoldShortHome(root,nil) end
		core.EfficientPhase="HOME";core.HomeUntil=os.clock()+core.ShortHomeInterval
		self:OnReturned()
	end

	function controller:Stop()
		local wasRunning=self.Running
		self.Running=false
		self.Cycle=self.Cycle+1
		self.CurrentTarget=nil
		if Fling2EfficientCore.Running or Fling2EfficientCore.Stopping then
			Fling2EfficientCore:Stop()
		end
		Fling2EfficientCore:SetTarget(nil)
		show()
		return wasRunning
	end

	function controller:ForceReturn()
		if self.Running or Fling2EfficientCore.Running then
			return false,isES and "Desactiva el fling automático antes de forzar el regreso." or "Disable automatic fling before forcing the return."
		end
		return Fling2EfficientCore:ForceReturn()
	end

	function controller:SkipMissing(target)
		if self.Running and self.CurrentTarget==target then
			self.CurrentTarget=nil
			self.RetryAt=0
			Fling2EfficientCore:SetTarget(nil)
		end
	end

	Fling2AutoController=controller
	return true

end

local function MOD_ContactFling(context)
    local PlayersService=game:GetService("Players")
    local RunServiceDirect=game:GetService("RunService")
    local LP=PlayersService.LocalPlayer
    local ENV=getgenv()

    if ENV.__WF_V3_CLEANUP then pcall(ENV.__WF_V3_CLEANUP) end
    if ENV.__WF_ADAPTIVE_CLEANUP then pcall(ENV.__WF_ADAPTIVE_CLEANUP) end
    if ENV.__VR7_CONTACT_FLING_CLEANUP then
        pcall(ENV.__VR7_CONTACT_FLING_CLEANUP)
    end

    local HUGE=Vector3.new(100000,100000,100000)
    local BIND_NAME="__WF_V3_RESTORE"

    local enabled=false
    local destroyed=false
    local connections={}
    local cycleRoot=nil
    local cycleVelocity=nil
    local cycleAssemblyVelocity=nil
    local pulseActive=false
    local originalCanCollide=nil

    local C={Running=false}
    C.Status=isES and "Fling por contacto desactivado" or "Contact Fling disabled"

    local function update(text)
        C.Status=text or C.Status
        if UpdateContactFlingPanel then UpdateContactFlingPanel(C.Status) end
    end

    local function getRoot()
        local character=LP.Character
        if not character then return nil end
        return character:FindFirstChild("HumanoidRootPart")
    end

    local function restoreCurrentPulse()
        if not pulseActive then return end

        local root=cycleRoot
        local oldVelocity=cycleVelocity
        local oldAssemblyVelocity=cycleAssemblyVelocity
        pulseActive=false
        cycleRoot=nil
        cycleVelocity=nil
        cycleAssemblyVelocity=nil

        if root and root.Parent and oldVelocity and oldAssemblyVelocity then
            pcall(function()
                local stillExtreme=root.Velocity.Magnitude>1000
                    or root.AssemblyLinearVelocity.Magnitude>1000
                if stillExtreme then
                    root.Velocity=oldVelocity
                    root.AssemblyLinearVelocity=oldAssemblyVelocity
                end
            end)
        end
    end

    local function stop(respawned)
        enabled=false
        C.Running=false
        restoreCurrentPulse()

        local root=getRoot()
        if root and originalCanCollide~=nil then
            pcall(function() root.CanCollide=originalCanCollide end)
        end
        originalCanCollide=nil

        if respawned then
            update(isES and "Reaparición: vuelve a activar" or "Respawn: enable it again")
        else
            update(isES and "Fling por contacto desactivado" or "Contact Fling disabled")
        end
    end

    local function onPostSimulation()
        if not enabled then return end
        restoreCurrentPulse()

        local root=getRoot()
        if not root then return end

        cycleRoot=root
        cycleVelocity=root.Velocity
        cycleAssemblyVelocity=root.AssemblyLinearVelocity
        pulseActive=true

        root.CanCollide=false
        root.Velocity=HUGE
        root.AssemblyLinearVelocity=HUGE
    end

    local function onRenderEnd()
        if not enabled then return end
        restoreCurrentPulse()
    end

    function C:Start()
        if enabled then return true end
        restoreCurrentPulse()

        local root=getRoot()
        if not root then
            local message=isES and "HumanoidRootPart no encontrado." or "HumanoidRootPart not found."
            update(message)
            return false,message
        end

        originalCanCollide=root.CanCollide
        enabled=true
        self.Running=true
        root.CanCollide=false
        update(isES and "Fling por contacto activo" or "Contact Fling active")
        return true
    end

    function C:Stop(respawned)
        stop(respawned)
    end

    local function cleanup()
        if destroyed then return end
        stop(false)
        destroyed=true
        for _,connection in ipairs(connections) do
            pcall(function() connection:Disconnect() end)
        end
        table.clear(connections)
        pcall(function() RunServiceDirect:UnbindFromRenderStep(BIND_NAME) end)
        if ENV.__VR7_CONTACT_FLING_CLEANUP==cleanup then
            ENV.__VR7_CONTACT_FLING_CLEANUP=nil
        end
    end

    function C:Destroy()
        cleanup()
    end

    connections[#connections+1]=RunServiceDirect.PostSimulation:Connect(onPostSimulation)
    pcall(function() RunServiceDirect:UnbindFromRenderStep(BIND_NAME) end)
    RunServiceDirect:BindToRenderStep(BIND_NAME,100000,onRenderEnd)
    connections[#connections+1]=LP.CharacterAdded:Connect(function() stop(true) end)

    ENV.__VR7_CONTACT_FLING_CLEANUP=cleanup
    ContactFlingController=C
    return true

end

local function MOD_ReturnGuard(context)
	local Guard = {Generation=0, Connection=nil, CharacterConnection=nil, Watching=false, Destroyed=false}
	local WATCH_SECONDS, GRACE_SECONDS = 6, 0.18
	local REQUIRED_SAMPLES, SPEED_LIMIT, STEP_LIMIT = 2, 145, 18
	local SEVERE_SPEED, SEVERE_STEP, MAX_RETURNS = 420, 65, 2

	local function disconnectWatch()
		if Guard.Connection then Guard.Connection:Disconnect(); Guard.Connection=nil end
		Guard.Watching=false
	end
	function Guard:Cancel()
		self.Generation+=1
		disconnectWatch()
	end
	local function getRoot()
		local character=player.Character
		return character and character:FindFirstChild("HumanoidRootPart")
	end
	function Guard:Arm(core)
		if self.Destroyed then return end
		self:Cancel()
		if not core or core.Running or core.Stopping then return end
		local root=getRoot()
		if not root then return end
		local generation=self.Generation
		local startedAt=os.clock()
		local lastAt=startedAt
		local lastPosition=root.Position
		local suspiciousSamples,returns=0,0
		local returning=false
		self.Watching=true
		self.Connection=RunService.Heartbeat:Connect(function()
			if generation~=self.Generation then return end
			if core.Running or core.Stopping then self:Cancel(); return end
			local now=os.clock()
			if now-startedAt>WATCH_SECONDS then self:Cancel(); return end
			local currentRoot=getRoot()
			if currentRoot~=root or not root.Parent then self:Cancel(); return end
			local position=root.Position
			local dt=math.max(now-lastAt,1/240)
			local displacement=(position-lastPosition).Magnitude
			local measuredSpeed=displacement/dt
			local physicsSpeed=root.AssemblyLinearVelocity.Magnitude
			lastAt,lastPosition=now,position
			if returning or now-startedAt<GRACE_SECONDS or root.Anchored then
				suspiciousSamples=0
				return
			end
			local severe=displacement>=SEVERE_STEP or measuredSpeed>=SEVERE_SPEED
			local suspicious=severe or displacement>=STEP_LIMIT
				or measuredSpeed>=SPEED_LIMIT or physicsSpeed>=SPEED_LIMIT
			if suspicious then suspiciousSamples+=1 else suspiciousSamples=0 end
			if not severe and suspiciousSamples<REQUIRED_SAMPLES then return end
			if returns>=MAX_RETURNS then self:Cancel(); return end
			returning=true
			returns+=1
			suspiciousSamples=0
			task.spawn(function()
				if generation~=self.Generation or core.Running then returning=false; return end
				pcall(function() core:ForceReturn() end)
				if generation~=self.Generation then return end
				root=getRoot()
				if not root then self:Cancel(); return end
				lastPosition,lastAt=root.Position,os.clock()
				returning=false
			end)
		end)
	end
	local function attach(core)
		if not core or core._returnGuardAttached then return end
		core._returnGuardAttached=true
		local originalStart,originalStop=core.Start,core.Stop
		function core:Start(...)
			Guard:Cancel()
			return originalStart(self,...)
		end
		function core:Stop(...)
			local wasRunning=self.Running
			local results=table.pack(originalStop(self,...))
			if wasRunning and not self.Running and not self.Stopping then Guard:Arm(self) end
			return table.unpack(results,1,results.n)
		end
	end
	attach(Fling2Core)
	attach(Fling2EfficientCore)
	Guard.CharacterConnection=player.CharacterAdded:Connect(function() Guard:Cancel() end)
	function Guard:Destroy()
		self.Destroyed=true
		self:Cancel()
		if self.CharacterConnection then self.CharacterConnection:Disconnect(); self.CharacterConnection=nil end
	end
	FlingReturnGuard=Guard
	return true

end

local function MOD_XenoAssist(context)
    local RunServiceDirect=game:GetService("RunService")
    local PlayersDirect=game:GetService("Players")
    local LP=PlayersDirect.LocalPlayer
    local ENV=getgenv()

    local function executorName()
        local ok,name=pcall(function()
            if type(identifyexecutor)=="function" then return identifyexecutor() end
            if type(getexecutorname)=="function" then return getexecutorname() end
            return ""
        end)
        return ok and string.lower(tostring(name or "")) or ""
    end

    local Core={
        Enabled=string.find(executorName(),"xeno",1,true)~=nil,
        Connection=nil,
        LastRadiusRefresh=0,
    }

    local function disconnectPrevious()
        local old=ENV.__VR7_XENO_FLING_ASSIST_CLEANUP
        if type(old)=="function" then pcall(old) end
    end
    disconnectPrevious()

    local function wake(part)
        if not part or not part.Parent or not part:IsA("BasePart") or part.Anchored then return end
        pcall(function()
            if type(sethiddenproperty)=="function" then
                sethiddenproperty(part,"NetworkIsSleeping",false)
            end
        end)
    end

    local function mirrorVelocity(part)
        if not part or not part.Parent or not part:IsA("BasePart") or part.Anchored then return end
        wake(part)

        local linear=part.AssemblyLinearVelocity
        local angular=part.AssemblyAngularVelocity
        if linear.Magnitude>1000 then
            pcall(function() part.Velocity=linear end)
        end
        if angular.Magnitude>1000 then
            pcall(function() part.RotVelocity=angular end)
        end
    end

    local function refreshSimulationRadius()
        local now=os.clock()
        if now-Core.LastRadiusRefresh<0.5 then return end
        Core.LastRadiusRefresh=now

        pcall(function()
            if type(setsimulationradius)=="function" then
                setsimulationradius(math.huge,math.huge)
            end
        end)
        pcall(function()
            if type(sethiddenproperty)=="function" then
                sethiddenproperty(LP,"SimulationRadius",math.huge)
                sethiddenproperty(LP,"MaximumSimulationRadius",math.huge)
            end
        end)
    end

    local function activeCharacterFling()
        return (Fling2Core and Fling2Core.Running)
            or (Fling2EfficientCore and Fling2EfficientCore.Running)
    end

    local function reinforceCharacter()
        if not activeCharacterFling() then return false end
        local character=LP.Character
        local root=character and character:FindFirstChild("HumanoidRootPart")
        if root then mirrorVelocity(root) end
        return root~=nil
    end

    local function reinforceVehicle(engine)
        if not engine or not engine.Running or type(engine.GetCar)~="function" then return false end
        local vehicle=engine:GetCar()
        if not vehicle or not vehicle.Parent then return false end

        if vehicle:IsA("BasePart") then
            mirrorVelocity(vehicle)
            return true
        end

        for _,part in ipairs(vehicle:GetDescendants()) do
            if part:IsA("BasePart") and not part.Anchored then
                mirrorVelocity(part)
            end
        end
        return true
    end

    local function onPostSimulation()
        if not Core.Enabled then return end

        local active=reinforceCharacter()
        active=reinforceVehicle(CarFlingXeno) or active
        active=reinforceVehicle(CarFling2Xeno) or active

        if active then refreshSimulationRadius() end
    end

    function Core:Destroy()
        if self.Connection then
            pcall(function() self.Connection:Disconnect() end)
            self.Connection=nil
        end
        if ENV.__VR7_XENO_FLING_ASSIST_CLEANUP then
            ENV.__VR7_XENO_FLING_ASSIST_CLEANUP=nil
        end
    end

    if Core.Enabled then
        Core.Connection=RunServiceDirect.PostSimulation:Connect(onPostSimulation)
    end

    ENV.__VR7_XENO_FLING_ASSIST_CLEANUP=function() Core:Destroy() end
    XenoFlingReplicationAssist=Core
    return true

end

local function MOD_CarFlingDelta(context)
	local Players = game:GetService("Players")
	local RunService = game:GetService("RunService")
	local Workspace = game:GetService("Workspace")
	local LocalPlayer = Players.LocalPlayer
	if not LocalPlayer then return false end
local CONFIG = {
	VERTICAL_DISTANCE = 1.5,
	LINEAR_SPEED = 900000000,
	ANGULAR_SPEED = 900000000,
	FLINGER_VELOCITY = Vector3.new(900000000, 900000000, 900000000),
	MAX_FORCE = Vector3.new(math.huge, math.huge, math.huge),
	P = 1250,

	NEAR_MIN_TIME = 0.300,
	NEAR_MAX_TIME = 0.300,
	DIRECT_RETURN_TOLERANCE = 4,

	FAR_DISTANCES = {50, 75, 100, 125, 150, 175, 200},

	STOP_STABILIZE_TIME = 2,
}

--------------------------------------------------
-- UTILIDADES CARRO + OWNER (CarSpawnPoints)
--------------------------------------------------

local function findCarRoot(model)
	if not model then return nil end
	if model:IsA("BasePart") then return model end
	if model.PrimaryPart then return model.PrimaryPart end

	local preferred = {
		"Body", "Chassis", "HumanoidRootPart",
		"VehicleSeat", "DriveSeat", "Seat",
		"WheelB", "W",
	}
	for _, name in ipairs(preferred) do
		local p = model:FindFirstChild(name, true)
		if p and p:IsA("BasePart") then return p end
	end

	for _, d in ipairs(model:GetDescendants()) do
		if d:IsA("BasePart") and not d.Anchored then
			return d
		end
	end
	for _, d in ipairs(model:GetDescendants()) do
		if d:IsA("BasePart") then return d end
	end
	return nil
end

local function isMyCar(car)
	if not car then return false end
	local vehicleOwner = car:FindFirstChild("VehicleOwner")
	if vehicleOwner and vehicleOwner:IsA("ObjectValue") then
		return vehicleOwner.Value == LocalPlayer
	end
	local spawnPoints = Workspace:FindFirstChild("CarSpawnPoints")
	if not spawnPoints then return false end

	local expected = LocalPlayer.Name .. "_" .. car.Name
	local spawn = spawnPoints:FindFirstChild(expected)
	if not spawn then return false end

	local owner = spawn:FindFirstChild("Owner")
	return owner and owner:IsA("StringValue") and owner.Value == LocalPlayer.Name
end

local function listMyCars()
	local result = {}
	local seen = {}

	local cars = Workspace:FindFirstChild("Cars")
	if not cars then return result end

	-- Las motos usan VehicleOwner en el modelo, sin entrada en CarSpawnPoints.
	for _, car in ipairs(cars:GetChildren()) do
		local vehicleOwner = car:FindFirstChild("VehicleOwner")
		if vehicleOwner and vehicleOwner:IsA("ObjectValue") and isMyCar(car) and findCarRoot(car) then
			seen[car] = true
			table.insert(result, car)
		end
	end

	local spawnPoints = Workspace:FindFirstChild("CarSpawnPoints")
	if not spawnPoints then return result end

	local myName = LocalPlayer.Name
	local prefix = myName .. "_"

	for _, spawn in ipairs(spawnPoints:GetChildren()) do
		local owner = spawn:FindFirstChild("Owner")
		if owner and owner:IsA("StringValue") and owner.Value == myName then
			local carName = nil
			if string.sub(spawn.Name, 1, #prefix) == prefix then
				carName = string.sub(spawn.Name, #prefix + 1)
			end

			if carName then
				local car = cars:FindFirstChild(carName)
				if car and not seen[car] and isMyCar(car) and findCarRoot(car) then
					seen[car] = true
					table.insert(result, car)
				end
			end
		end
	end

	table.sort(result, function(a, b)
		return a.Name < b.Name
	end)
	return result
end

local function getPlayerRoot(player)
	if not player then return nil end
	local char = player.Character
	if not char then return nil end
	local hum = char:FindFirstChildOfClass("Humanoid")
	local root = char:FindFirstChild("HumanoidRootPart")
	if not hum or hum.Health <= 0 or not root then return nil end
	return root
end

--------------------------------------------------
-- CORE
--------------------------------------------------

local CarFling2DeltaCore = {}
CarFling2DeltaCore.__index = CarFling2DeltaCore

function CarFling2DeltaCore.new()
	local self = setmetatable({}, CarFling2DeltaCore)
	self.Running = false
	self.Stopping = false
	self.StopCycle = 0
	self.Connection = nil
	self.Flinger = nil
	self.SelectedCar = nil
	self.SelectedPlayer = nil
	self.CarCheckpoint = nil
	self.Direction = 1
	self.EfficientPhase = "IDLE"
	self.NearUntil = 0
	self.ReturnSide = 1
	self.State = "IDLE"
	return self
end

function CarFling2DeltaCore:SetCar(car)
	self.SelectedCar = car
	return car ~= nil
end

function CarFling2DeltaCore:SetPlayer(player)
	self.SelectedPlayer = player
	return player ~= nil
end

function CarFling2DeltaCore:GetCar()
	return self.SelectedCar
end

function CarFling2DeltaCore:GetPlayer()
	return self.SelectedPlayer
end

function CarFling2DeltaCore:DestroyFlinger()
	if self.Flinger then
		pcall(function() self.Flinger:Destroy() end)
		self.Flinger = nil
	end
end

function CarFling2DeltaCore:Disconnect()
	if self.Connection then
		self.Connection:Disconnect()
		self.Connection = nil
	end
	self:DestroyFlinger()
end

function CarFling2DeltaCore:CreateFlinger(root)
	self:DestroyFlinger()
	if not root then return end
	local bv = Instance.new("BodyVelocity")
	bv.Name = "VR7CarFling2Deltaer"
	bv.P = CONFIG.P
	bv.MaxForce = CONFIG.MAX_FORCE
	bv.Velocity = CONFIG.FLINGER_VELOCITY
	bv.Parent = root
	self.Flinger = bv
end

function CarFling2DeltaCore:Start()
	if AutoAnchorCore then
		local anchorOK,anchorErr=AutoAnchorCore:PrepareForFling()
		if not anchorOK then return false,anchorErr end
	end
	if self.Stopping then
		self.StopCycle = self.StopCycle + 1
		self.Stopping = false
	end
	if self.Running then return true end

	local car = self.SelectedCar
	if not car or not car.Parent then
		return false, "Selecciona un carro válido."
	end
	if not isMyCar(car) then
		return false, "Ese carro no es tuyo."
	end

	local carRoot = findCarRoot(car)
	if not carRoot then
		return false, "El carro no tiene pieza usable."
	end

	local targetRoot = getPlayerRoot(self.SelectedPlayer)
	if not targetRoot then targetRoot = TargetRootResolver:Resolve(self.SelectedPlayer, 1) end
	if not targetRoot then
		return false, "Selecciona un jugador con personaje cargado."
	end

	self:Disconnect()

	self.CarCheckpoint = carRoot.CFrame
	self.Direction = 1
	self.Running = true
	self.State = "NORMAL"
	self.EfficientPhase = "NEAR"
	self.NearUntil = os.clock() + CONFIG.NEAR_MIN_TIME
	self.ReturnSide = 1

	pcall(function()
		carRoot:SetNetworkOwner(LocalPlayer)
	end)

	self:CreateFlinger(carRoot)
	self.Connection = RunService.Heartbeat:Connect(function()
		if not self.Running then return end

		local currentCar = self.SelectedCar
		if not currentCar or not currentCar.Parent then
			self:Stop()
			return
		end

		local currentCarRoot = findCarRoot(currentCar)
		local currentTargetRoot = getPlayerRoot(self.SelectedPlayer)

		if not currentCarRoot then
			self:Stop()
			return
		end

		if not currentTargetRoot then
			return
		end

		if not self.Flinger or self.Flinger.Parent ~= currentCarRoot then
			self:CreateFlinger(currentCarRoot)
		end
		if self.Flinger and self.Flinger.Parent then
			self.Flinger.Velocity = CONFIG.FLINGER_VELOCITY
			self.Flinger.MaxForce = CONFIG.MAX_FORCE
			self.Flinger.P = CONFIG.P
		end

		local function placeNear()
			self.Direction = -self.Direction
			local desired = currentTargetRoot.CFrame * CFrame.new(0, CONFIG.VERTICAL_DISTANCE * self.Direction, 0)
			currentCarRoot.CFrame = CFrame.new(desired.Position) * currentCarRoot.CFrame.Rotation
			currentCarRoot.AssemblyLinearVelocity = Vector3.new(0, CONFIG.LINEAR_SPEED * self.Direction, 0)
			currentCarRoot.AssemblyAngularVelocity = Vector3.new(
				CONFIG.ANGULAR_SPEED,
				CONFIG.ANGULAR_SPEED,
				CONFIG.ANGULAR_SPEED
			)
		end

		if self.EfficientPhase == "NEAR" then
			placeNear()
			if os.clock() >= self.NearUntil then
				self.EfficientPhase = "FAR"
			end

		elseif self.EfficientPhase == "FAR" then
			local far = CONFIG.FAR_DISTANCES[math.random(1, #CONFIG.FAR_DISTANCES)]
			local sx = math.random(0, 1) == 0 and -1 or 1
			local sz = math.random(0, 1) == 0 and -1 or 1
			currentCarRoot.CFrame = CFrame.new(
				currentTargetRoot.Position + Vector3.new(far * sx, far * 0.15 * self.Direction, far * sz)
			)
			currentCarRoot.AssemblyLinearVelocity = CONFIG.FLINGER_VELOCITY
			self.EfficientPhase = "RETURN_DIRECT"

		elseif self.EfficientPhase == "RETURN_DIRECT" then
			placeNear()
			self.EfficientPhase = "VERIFY_RETURN"

		elseif self.EfficientPhase == "VERIFY_RETURN" then
			local dist = (currentCarRoot.Position - currentTargetRoot.Position).Magnitude
			if dist <= CONFIG.DIRECT_RETURN_TOLERANCE then
				self.EfficientPhase = "NEAR"
				self.NearUntil = os.clock()
					+ CONFIG.NEAR_MIN_TIME
					+ math.random() * (CONFIG.NEAR_MAX_TIME - CONFIG.NEAR_MIN_TIME)
			else
				self.ReturnSide = -self.ReturnSide
				self.EfficientPhase = "RETURN_16"
			end

		elseif self.EfficientPhase == "RETURN_16" then
			currentCarRoot.CFrame = currentTargetRoot.CFrame
				* CFrame.new(0, CONFIG.VERTICAL_DISTANCE * self.Direction, 16 * self.ReturnSide)
			self.EfficientPhase = "RETURN_NEAR"

		else
			placeNear()
			self.EfficientPhase = "NEAR"
			self.NearUntil = os.clock()
				+ CONFIG.NEAR_MIN_TIME
				+ math.random() * (CONFIG.NEAR_MAX_TIME - CONFIG.NEAR_MIN_TIME)
		end
	end)

	return true
end

function CarFling2DeltaCore:Stop()
	local wasRunning = self.Running
	if self.Stopping then return wasRunning end

	self.Running = false
	self.State = "IDLE"
	self.Stopping = true
	self.StopCycle = self.StopCycle + 1
	local myStopCycle = self.StopCycle

	self:Disconnect()

	local car = self.SelectedCar
	local root = car and findCarRoot(car)
	local checkpoint = self.CarCheckpoint

	if not root then
		self.Stopping = false
		self.CarCheckpoint = nil
		self.EfficientPhase = "IDLE"
		return wasRunning
	end

	local previousAnchored = root.Anchored

	local function clearAndHold()
		if self.StopCycle ~= myStopCycle then return false end
		if not root or not root.Parent then return false end
		root.AssemblyLinearVelocity = Vector3.zero
		root.AssemblyAngularVelocity = Vector3.zero
		if checkpoint then
			root.CFrame = checkpoint
		end
		root.AssemblyLinearVelocity = Vector3.zero
		root.AssemblyAngularVelocity = Vector3.zero
		return true
	end

	clearAndHold()
	root.Anchored = true

	local start = os.clock()
	while os.clock() - start < CONFIG.STOP_STABILIZE_TIME do
		RunService.Heartbeat:Wait()
		if self.StopCycle ~= myStopCycle then return wasRunning end
		if not clearAndHold() then break end
	end

	if self.StopCycle ~= myStopCycle then return wasRunning end

	clearAndHold()
	if root and root.Parent then
		root.Anchored = previousAnchored
		root.AssemblyLinearVelocity = Vector3.zero
		root.AssemblyAngularVelocity = Vector3.zero
	end

	RunService.Heartbeat:Wait()
	if self.StopCycle ~= myStopCycle then return wasRunning end

	if root and root.Parent then
		root.AssemblyLinearVelocity = Vector3.zero
		root.AssemblyAngularVelocity = Vector3.zero
	end

	self.CarCheckpoint = nil
	self.Direction = 1
	self.EfficientPhase = "IDLE"
	self.Stopping = false
	return wasRunning
end

	function CarFling2DeltaCore:GetCarOptions()
		return listMyCars()
	end

	CarFling2Delta = CarFling2DeltaCore.new()
	_carFling2DeltaPlayerRemovingConn = Players.PlayerRemoving:Connect(function(leaving)
		if CarFling2Delta:GetPlayer() == leaving then
			if CarFling2Delta.Running then CarFling2Delta:Stop() end
			CarFling2Delta:SetPlayer(nil)
			if UpdateCarFling2Panel then UpdateCarFling2Panel() end
		end
	end)

	local monitorElapsed = 0
	_carFling2DeltaMonitorConn = RunService.Heartbeat:Connect(function(dt)
		monitorElapsed = monitorElapsed + dt
		if monitorElapsed < 0.5 then return end
		monitorElapsed = 0
		local car = CarFling2Delta:GetCar()
		if car and (not car.Parent or (not isMyCar(car) and not (CarFling2Delta.Running and car.Name == "ltp2_car_7"))) then
			if CarFling2Delta.Running then CarFling2Delta:Stop() end
			CarFling2Delta:SetCar(nil)
			if UpdateCarFling2Panel then UpdateCarFling2Panel() end
		end
	end)

	return true

end

-- ==== load all modules ====
-- player_fling2_efficient.lua
pcall(function() MOD_FlingEfficient(context) end)

-- player_fling2_auto.lua
pcall(function() MOD_FlingAuto(context) end)

-- player_contact_fling.lua
pcall(function() MOD_ContactFling(context) end)

-- player_fling_return_guard.lua
pcall(function() MOD_ReturnGuard(context) end)

-- player_xeno_fling_replication_assist.lua
pcall(function() MOD_XenoAssist(context) end)

-- player_fling_car2_delta.lua
pcall(function() MOD_CarFlingDelta(context) end)

