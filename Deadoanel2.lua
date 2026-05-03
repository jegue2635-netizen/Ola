local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local plr = Players.LocalPlayer

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "DeadRailsStats"
gui.ResetOnSpawn = false
gui.Parent = game.CoreGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 210, 0, 190)
frame.Position = UDim2.new(0, 10, 0.5, -95)
frame.BackgroundColor3 = Color3.fromRGB(0,0,0)
frame.BackgroundTransparency = 0.25
frame.BorderSizePixel = 0
frame.Parent = gui

local corner = Instance.new("UICorner", frame)
corner.CornerRadius = UDim.new(0,8)

local label = Instance.new("TextLabel")
label.Size = UDim2.new(1,-10,1,-10)
label.Position = UDim2.new(0,5,0,5)
label.BackgroundTransparency = 1
label.TextColor3 = Color3.new(1,1,1)
label.TextXAlignment = Enum.TextXAlignment.Left
label.TextYAlignment = Enum.TextYAlignment.Top
label.Font = Enum.Font.GothamBold
label.TextSize = 15
label.TextWrapped = false
label.Text = ""
label.Parent = frame

-- FUNÇÕES

local function getClock()
    local lighting = game:GetService("Lighting")
    local hour = math.floor(lighting.ClockTime)

    local suffix = "AM"
    if hour >= 12 then
        suffix = "PM"
    end

    local display = hour % 12
    if display == 0 then
        display = 12
    end

    return tostring(display)..suffix
end

local function findTrain()
    for _,v in pairs(workspace:GetDescendants()) do
        if v.Name:lower():find("train") or v.Name:lower
