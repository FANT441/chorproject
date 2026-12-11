--[[ CHOR FLING V1 : all SCRIPSTERLINGS fling/target/support modules in one ]]
local ENV = getgenv()
local G = ENV
local globals = _G
pcall(function()
    local g = getfenv and getfenv(0)
    if type(g) == "table" then globals = g end
end)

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
-- Delta: modules ko globals context se do (setfenv available nahi hota)
pcall(function()
    for k, v in pairs(context) do
        if G[k] == nil then G[k] = v end
    end
end)


-- =========================================================
-- DIRECT FLING LOOP : nam par click = start, dobara click = stop
-- =========================================================
local DIRECT = {Running=false, Target=nil, Ticks=0, Err="", Broken=false, Home=nil, TargetRoot=nil}

-- SELF SAFE: tum kabhi nahi maroge
local function protectSelf()
    pcall(function()
        local ch = player.Character
        local hum = ch and ch:FindFirstChildOfClass("Humanoid")
        if not hum then return end
        hum.BreakJointsOnDeath = false
        hum.MaxHealth = 1000000
        hum.Health = hum.MaxHealth
        hum.PlatformStand = false
        pcall(function() hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false) end)
        pcall(function() hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false) end)
    end)
end
protectSelf()

-- STOP ke baad: apna character wapas normal (ab mar/respawn kar sakta hai)
local function restoreSelfNormal()
    pcall(function()
        local ch = player.Character
        local hum = ch and ch:FindFirstChildOfClass("Humanoid")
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
-- pehli script ki power x3
local MOVE_POWER = 5400000000
-- dusri (kill) script ki power x3
local FLING_POWER = 300000000000
-- SELF SPIN: reference jaisa strong physics, par khud na toote
local SELF_SPIN = Vector3.new(270000000,270000000,270000000)
