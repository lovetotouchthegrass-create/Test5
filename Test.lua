-- 🔥 TRADE ™️ 2 by knik 🔥
-- Проверено заново | Без смены версии

local player = game.Players.LocalPlayer
wait(1.5)

local Values = {
    ["Жара"] = 1450,
    ["Traveler's Gun"] = 6200, ["Evergun"] = 3300, ["Constellation"] = 2650,
    ["Turkey"] = 2450, ["Evergreen"] = 2425, ["Alienbeam"] = 2000,
    ["Vampire's Gun"] = 1700, ["Darkshot"] = 1500, ["Darksword"] = 1480,
    ["Blossom"] = 1265, ["Sakura"] = 1255, ["Raygun"] = 1150,
    ["Sunrise"] = 1075, ["Bauble"] = 900, ["Snowcannon"] = 725,
    ["Soul"] = 500, ["Sunset"] = 500, ["Spirit"] = 490, ["Flora"] = 410,
    ["Rainbow Gun"] = 400, ["Bloom"] = 400, ["Rainbow"] = 390,
    ["Heart Wand"] = 330,
    ["Chroma Traveler's Gun"] = 45000, ["Chroma Evergun"] = 28000,
    ["Chroma Constellation"] = 22000, ["Chroma Darkshot"] = 18000,
    ["Chroma Darksword"] = 17500, ["Chroma Turkey"] = 20000,
    ["Luger"] = 45, ["Red Luger"] = 42, ["Candy"] = 80,
    ["Heartblade"] = 68, ["Bat"] = 120, ["Pearl"] = 95, ["Borealis"] = 135,
    ["Blizzard"] = 235,
}

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "TradeTM2"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = player:WaitForChild("PlayerGui")

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 370, 0, 460)
MainFrame.Position = UDim2.new(0.55, 0, 0.08, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(12, 22, 50)
MainFrame.Visible = true
MainFrame.Active = true
MainFrame.Parent = ScreenGui

Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 22)

local UIGradient = Instance.new("UIGradient")
UIGradient.Color = ColorSequence.new{ColorSequenceKeypoint.new(0, Color3.fromRGB(30,75,170)), ColorSequenceKeypoint.new(1, Color3.fromRGB(10,20,55))}
UIGradient.Rotation = 45
UIGradient.Parent = MainFrame

local Title = Instance.new("TextLabel")
Title.Text = "TRADE ™️ 2 by knik"
Title.Size = UDim2.new(1, 0, 0, 58)
Title.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
Title.TextColor3 = Color3.new(1,1,1)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 21
Title.Parent = MainFrame
Instance.new("UICorner", Title).CornerRadius = UDim.new(0, 20)

-- Drag
local dragging, dragStart, startPos = false, nil, nil

Title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = MainFrame.Position
    end
end)

Title.InputEnded:Connect(function() dragging = false end)

game:GetService("UserInputService").InputChanged:Connect(function(input)
    if dragging and input.Position then
        local delta = input.Position - dragStart
        MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

-- Log
local Log = Instance.new("ScrollingFrame")
Log.Size = UDim2.new(1, -20, 0, 270)
Log.Position = UDim2.new(0, 10, 0, 70)
Log.BackgroundTransparency = 0.75
Log.BackgroundColor3 = Color3.fromRGB(5, 15, 35)
Log.ScrollBarThickness = 8
Log.Parent = MainFrame
Instance.new("UICorner", Log).CornerRadius = UDim.new(0, 16)

local UIList = Instance.new("UIListLayout", Log)
UIList.SortOrder = Enum.SortOrder.LayoutOrder
UIList.Padding = UDim.new(0, 5)

local ProfitLabel = Instance.new("TextLabel")
ProfitLabel.Size = UDim2.new(1, -20, 0, 58)
ProfitLabel.Position = UDim2.new(0, 10, 1, -68)
ProfitLabel.BackgroundColor3 = Color3.fromRGB(0, 255, 140)
ProfitLabel.TextColor3 = Color3.new(0,0,0)
ProfitLabel.Font = Enum.Font.GothamBold
ProfitLabel.TextSize = 18
ProfitLabel.Text = "💰 ПРОФИТ: 0 VAL"
ProfitLabel.Parent = MainFrame
Instance.new("UICorner", ProfitLabel).CornerRadius = UDim.new(0, 18)

local ResetBtn = Instance.new("TextButton")
ResetBtn.Text = "RESET"
ResetBtn.Size = UDim2.new(0, 90, 0, 38)
ResetBtn.Position = UDim2.new(1, -105, 0, 12)
ResetBtn.BackgroundColor3 = Color3.fromRGB(255, 70, 70)
ResetBtn.TextColor3 = Color3.new(1,1,1)
ResetBtn.Font = Enum.Font.GothamBold
ResetBtn.TextSize = 15
ResetBtn.Parent = MainFrame
Instance.new("UICorner", ResetBtn).CornerRadius = UDim.new(0, 12)

local yourValue, theirValue = 0, 0

local function addLog(text, color)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -12, 0, 32)
    label.BackgroundTransparency = 1
    label.Text = "➤ " .. text
    label.TextColor3 = color or Color3.new(1,1,1)
    label.Font = Enum.Font.Gotham
    label.TextSize = 15
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = Log
    Log.CanvasPosition = Vector2.new(0, Log.AbsoluteCanvasSize.Y)
end

local function getValue(name)
    return Values[name] or 0
end

function AddToTrade(itemName, isYours)
    local val = getValue(itemName)
    if val > 0 then
        local side = isYours and "✅ ТВОЁ" or "❌ ИХ"
        addLog(side .. ": " .. itemName .. " — " .. val .. " val", isYours and Color3.fromRGB(0, 255, 170) or Color3.fromRGB(255, 80, 80))
        
        if isYours then yourValue += val else theirValue += val end
        local profit = yourValue - theirValue
        ProfitLabel.Text = "💰 ПРОФИТ: " .. profit .. " VAL"
        ProfitLabel.BackgroundColor3 = profit >= 0 and Color3.fromRGB(0, 255, 140) or Color3.fromRGB(255, 70, 70)
    else
        addLog("⚠️ Неизвестный: " .. itemName, Color3.fromRGB(255, 200, 0))
    end
end

ResetBtn.MouseButton1Click:Connect(function()
    yourValue = 0
    theirValue = 0
    ProfitLabel.Text = "💰 ПРОФИТ: 0 VAL"
    ProfitLabel.BackgroundColor3 = Color3.fromRGB(0, 255, 140)
    Log:ClearAllChildren()
    Instance.new("UIListLayout", Log).SortOrder = Enum.SortOrder.LayoutOrder
    addLog("✅ Трейд сброшен", Color3.fromRGB(0, 255, 255))
end)

addLog("✅ TRADE ™️ 2 by knik загружен!", Color3.fromRGB(0, 255, 255))
addLog("Right Shift — скрыть/показать", Color3.fromRGB(255, 215, 0))
addLog("AddToTrade(\"Название\", true/false)", Color3.fromRGB(0, 200, 255))

game:GetService("UserInputService").InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.KeyCode == Enum.KeyCode.RightShift then
        MainFrame.Visible = not MainFrame.Visible
    end
end)
