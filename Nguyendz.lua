--// QUANTUM WRAPPER LOADER

repeat task.wait() until game:IsLoaded()

if getgenv().QuantumLoaded then return end
getgenv().QuantumLoaded = true

--// Services
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")

--// CONFIG
local SCRIPT_URL = "https://raw.githubusercontent.com/flazhy/QuantumOnyx/refs/heads/main/QuantumOnyx.lua"

--// Blur
local blur = Instance.new("BlurEffect", Lighting)
blur.Size = 0
TweenService:Create(blur, TweenInfo.new(0.4), {Size = 12}):Play()

--// GUI
local gui = Instance.new("ScreenGui", game.CoreGui)

local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0, 300, 0, 130)
frame.Position = UDim2.new(0.5, -150, 0.5, -65)
frame.BackgroundColor3 = Color3.fromRGB(20,20,20)

local title = Instance.new("TextLabel", frame)
title.Size = UDim2.new(1,0,0,40)
title.Text = "Quantum Loader"
title.TextScaled = true
title.TextColor3 = Color3.fromRGB(0,170,255)
title.BackgroundTransparency = 1

local status = Instance.new("TextLabel", frame)
status.Size = UDim2.new(1,0,0,30)
status.Position = UDim2.new(0,0,0.35,0)
status.Text = "Starting..."
status.TextScaled = true
status.TextColor3 = Color3.new(1,1,1)
status.BackgroundTransparency = 1

local barBG = Instance.new("Frame", frame)
barBG.Size = UDim2.new(0.85,0,0,18)
barBG.Position = UDim2.new(0.075,0,0.7,0)
barBG.BackgroundColor3 = Color3.fromRGB(40,40,40)

local bar = Instance.new("Frame", barBG)
bar.Size = UDim2.new(0,0,1,0)
bar.BackgroundColor3 = Color3.fromRGB(0,170,255)

--// Step function
local function step(text, progress)
    status.Text = text
    TweenService:Create(bar, TweenInfo.new(0.4), {
        Size = UDim2.new(progress,0,1,0)
    }):Play()
    task.wait(0.5)
end

--// Steps
step("Checking executor...", 0.2)

-- Detect executor (basic)
local executor = identifyexecutor and identifyexecutor() or "Unknown"
print("Executor:", executor)

step("Fetching script...", 0.5)

-- Get script
local success, scriptData = pcall(function()
    return game:HttpGet(SCRIPT_URL)
end)

if not success then
    status.Text = "Failed to fetch!"
    warn(scriptData)
    task.wait(2)
    gui:Destroy()
    blur:Destroy()
    return
end

step("Executing...", 0.8)

-- Run script
local ok, err = pcall(function()
    loadstring(scriptData)()
end)

if ok then
    step("Done!", 1)
else
    status.Text = "Error!"
    warn(err)
end

task.wait(1)

-- Cleanup
TweenService:Create(blur, TweenInfo.new(0.5), {Size = 0}):Play()
task.wait(0.5)

gui:Destroy()
blur:Destroy()
