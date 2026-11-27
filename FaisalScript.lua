code = r'''-- FAISAL SCRIPT | BOBO HEIST PREMIUM EDITION
-- Authorized Roblox Studio GUI template.
-- Place this LocalScript in StarterPlayer > StarterPlayerScripts.
-- Intended for your own Roblox experience / Studio test place only.
-- Auto Collect and Auto Rebirth are UI switches only: connect them to your
-- own server-side game systems. Do not use this to exploit someone else's game.

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("FaisalScriptPremium")
if old then old:Destroy() end

local RED = Color3.fromRGB(255, 35, 48)
local DARK = Color3.fromRGB(12, 10, 14)
local PANEL = Color3.fromRGB(24, 20, 25)
local WHITE = Color3.fromRGB(245, 242, 245)
local MUTED = Color3.fromRGB(165, 155, 165)
local GREEN = Color3.fromRGB(50, 220, 110)

local gui = Instance.new("ScreenGui")
gui.Name = "FaisalScriptPremium"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.Parent = playerGui

local function corner(obj, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius or 10)
    c.Parent = obj
end

local function stroke(obj, color, thickness)
    local s = Instance.new("UIStroke")
    s.Color = color or RED
    s.Thickness = thickness or 1.5
    s.Parent = obj
end

local function make(class, props, parent)
    local obj = Instance.new(class)
    for k, v in pairs(props or {}) do obj[k] = v end
    obj.Parent = parent
    return obj
end

local main = make("Frame", {
    Name = "Main", Size = UDim2.fromOffset(650, 450),
    Position = UDim2.new(0.5, -325, 0.5, -225),
    BackgroundColor3 = DARK, BorderSizePixel = 0
}, gui)
corner(main, 16); stroke(main, RED, 2)

local top = make("Frame", {
    Size = UDim2.new(1, 0, 0, 100), BackgroundColor3 = Color3.fromRGB(18, 10, 14),
    BorderSizePixel = 0
}, main)
corner(top, 14)

make("TextLabel", {
    BackgroundTransparency = 1, Position = UDim2.fromOffset(18, 12),
    Size = UDim2.new(1, -130, 0, 42), Font = Enum.Font.GothamBlack,
    Text = "FAISAL SCRIPT", TextColor3 = RED, TextSize = 30,
    TextXAlignment = Enum.TextXAlignment.Left
}, top)
make("TextLabel", {
    BackgroundTransparency = 1, Position = UDim2.fromOffset(20, 53),
    Size = UDim2.new(1, -40, 0, 22), Font = Enum.Font.GothamBold,
    Text = "BOBO HEIST  •  PREMIUM EDITION", TextColor3 = WHITE, TextSize = 16,
    TextXAlignment = Enum.TextXAlignment.Left
}, top)

local close = make("TextButton", {
    Size = UDim2.fromOffset(38, 34), Position = UDim2.new(1, -48, 0, 14),
    BackgroundColor3 = RED, Text = "X", TextColor3 = WHITE,
    Font = Enum.Font.GothamBlack, TextSize = 18, AutoButtonColor = true
}, top)
corner(close, 8)

local minimize = make("TextButton", {
    Size = UDim2.fromOffset(38, 34), Position = UDim2.new(1, -92, 0, 14),
    BackgroundColor3 = PANEL, Text = "—", TextColor3 = WHITE,
    Font = Enum.Font.GothamBlack, TextSize = 18
}, top)
corner(minimize, 8); stroke(minimize, RED, 1)

local nav = make("Frame", {
    Position = UDim2.fromOffset(12, 112), Size = UDim2.fromOffset(145, 326),
    BackgroundColor3 = PANEL, BorderSizePixel = 0
}, main)
corner(nav, 12)

local content = make("Frame", {
    Position = UDim2.fromOffset(168, 112), Size = UDim2.new(1, -180, 1, -124),
    BackgroundColor3 = PANEL, BorderSizePixel = 0
}, main)
corner(content, 12)

local pages, navButtons = {}, {}
local currentPage
local function showPage(name)
    for pageName, page in pairs(pages) do page.Visible = pageName == name end
    for buttonName, button in pairs(navButtons) do
        button.BackgroundColor3 = buttonName == name and RED or Color3.fromRGB(35, 29, 36)
    end
    currentPage = name
end

local function newPage(name)
    local page = make("ScrollingFrame", {
        Name = name, Size = UDim2.new(1, -16, 1, -16), Position = UDim2.fromOffset(8, 8),
        BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 4,
        ScrollBarImageColor3 = RED, CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y, Visible = false
    }, content)
    local layout = make("UIListLayout", {
        Padding = UDim.new(0, 9), SortOrder = Enum.SortOrder.LayoutOrder
    }, page)
    pages[name] = page
    return page
end

local function section(parent, title)
    local box = make("Frame", {
        Size = UDim2.new(1, -4, 0, 44), AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundColor3 = Color3.fromRGB(16, 14, 18), BorderSizePixel = 0
    }, parent)
    corner(box, 10); stroke(box, Color3.fromRGB(80, 35, 45), 1)
    make("TextLabel", {
        BackgroundTransparency = 1, Position = UDim2.fromOffset(12, 7),
        Size = UDim2.new(1, -24, 0, 25), Font = Enum.Font.GothamBold,
        Text = title, TextColor3 = RED, TextSize = 16,
        TextXAlignment = Enum.TextXAlignment.Left
    }, box)
    local body = make("Frame", {
        Position = UDim2.fromOffset(10, 38), Size = UDim2.new(1, -20, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1
    }, box)
    make("UIListLayout", {Padding = UDim.new(0, 6)}, body)
    return body
end

local function row(parent, label, rightText)
    local holder = make("Frame", {
        Size = UDim2.new(1, 0, 0, 34), BackgroundTransparency = 1
    }, parent)
    make("TextLabel", {
        BackgroundTransparency = 1, Size = UDim2.new(1, -95, 1, 0),
        Font = Enum.Font.GothamMedium, Text = label, TextColor3 = WHITE,
        TextSize = 14, TextXAlignment = Enum.TextXAlignment.Left
    }, holder)
    local button = make("TextButton", {
        AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0),
        Size = UDim2.fromOffset(82, 28), BackgroundColor3 = Color3.fromRGB(65, 60, 68),
        Text = rightText or "OFF", TextColor3 = WHITE,
        Font = Enum.Font.GothamBold, TextSize = 12
    }, holder)
    corner(button, 8)
    return button
end

local function toggle(parent, label, callback)
    local state = false
    local b = row(parent, label, "OFF")
    b.MouseButton1Click:Connect(function()
        state = not state
        b.Text = state and "ON" or "OFF"
        b.BackgroundColor3 = state and RED or Color3.fromRGB(65, 60, 68)
        if callback then callback(state) end
    end)
    return function() return state end
end

local function action(parent, label, callback)
    local b = row(parent, label, "OPEN")
    b.MouseButton1Click:Connect(callback)
    return b
end

-- Character movement controls for your own Studio test experience.
local speedValue, jumpValue = 16, 50
local function applyMovement()
    local char = player.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum then
        hum.WalkSpeed = speedValue
        hum.UseJumpPower = true
        hum.JumpPower = jumpValue
    end
end
player.CharacterAdded:Connect(function()
    task.wait(0.5)
    applyMovement()
end)

local function slider(parent, label, minVal, maxVal, initial, callback)
    local holder = make("Frame", {Size = UDim2.new(1, 0, 0, 54), BackgroundTransparency = 1}, parent)
    local valueLabel = make("TextLabel", {
        BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 22),
        Font = Enum.Font.GothamMedium, TextColor3 = WHITE, TextSize = 14,
        Text = label .. ": " .. tostring(initial), TextXAlignment = Enum.TextXAlignment.Left
    }, holder)
    local bar = make("Frame", {
        Position = UDim2.fromOffset(0, 31), Size = UDim2.new(1, -4, 0, 10),
        BackgroundColor3 = Color3.fromRGB(65, 55, 65), BorderSizePixel = 0
    }, holder)
    corner(bar, 8)
    local fill = make("Frame", {
        Size = UDim2.new((initial-minVal)/(maxVal-minVal), 0, 1, 0),
        BackgroundColor3 = RED, BorderSizePixel = 0
    }, bar)
    corner(fill, 8)
    local knob = make("TextButton", {
        Size = UDim2.fromOffset(18, 18), AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new((initial-minVal)/(maxVal-minVal), 0, 0.5, 0),
        BackgroundColor3 = WHITE, Text = "", AutoButtonColor = false
    }, bar)
    corner(knob, 9)
    local dragging = false
    local function setFromX(x)
        local pct = math.clamp((x - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
        local value = math.floor(minVal + pct * (maxVal - minVal) + 0.5)
        fill.Size = UDim2.new(pct, 0, 1, 0)
        knob.Position = UDim2.new(pct, 0, 0.5, 0)
        valueLabel.Text = label .. ": " .. value
        callback(value)
    end
    knob.MouseButton1Down:Connect(function() dragging = true end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            setFromX(input.Position.X)
        end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
    end)
    bar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then setFromX(input.Position.X) end
    end)
end

local home = newPage("Home")
local auto = section(home, "★  AUTO FEATURES")
toggle(auto, "Auto Collect (connect your own system)", function(on)
    print("Auto Collect UI:", on, "- connect your own server-side system.")
end)
toggle(auto, "Auto Rebirth (connect your own system)", function(on)
    print("Auto Rebirth UI:", on, "- connect your own server-side system.")
end)
local controls = section(home, "⚡  CONTROL SETTINGS")
slider(controls, "Walk Speed", 8, 32, speedValue, function(v) speedValue = v; applyMovement() end)
slider(controls, "Jump Power", 20, 100, jumpValue, function(v) jumpValue = v; applyMovement() end)
local miscHome = section(home, "✦  QUICK OPTIONS")
toggle(miscHome, "Hide / Show GUI", function(on) main.Visible = not on end)

local farming = newPage("Farming")
local farmingBody = section(farming, "FARMING OPTIONS")
toggle(farmingBody, "Auto Collect", function(on) print("Connect to your own collection system:", on) end)
toggle(farmingBody, "Auto Rebirth", function(on) print("Connect to your own rebirth system:", on) end)
make("TextLabel", {
    Size = UDim2.new(1, 0, 0, 42), BackgroundTransparency = 1,
    Text = "These switches are UI placeholders until you connect your own game systems.",
    TextWrapped = true, Font = Enum.Font.Gotham, TextColor3 = MUTED, TextSize = 12
}, farmingBody)

local esp = newPage("ESP")
local espBody = section(esp, "ESP  •  STUDIO TEST TOOLS")
local playerHighlights, itemHighlights = {}, {}
local function clearHighlights(list)
    for obj, highlight in pairs(list) do
        if highlight then highlight:Destroy() end
        list[obj] = nil
    end
end
local function setPlayerHighlights(on)
    clearHighlights(playerHighlights)
    if not on then return end
    for _, other in ipairs(Players:GetPlayers()) do
        if other ~= player and other.Character then
            local h = Instance.new("Highlight")
            h.Name = "FaisalPlayerHighlight"
            h.FillColor = RED
            h.OutlineColor = WHITE
            h.Adornee = other.Character
            h.Parent = other.Character
            playerHighlights[other.Character] = h
        end
    end
end
local function setItemHighlights(on)
    clearHighlights(itemHighlights)
    if not on then return end
    -- Tag your own test items with the CollectionService tag "ESPItem".
    local CollectionService = game:GetService("CollectionService")
    for _, item in ipairs(CollectionService:GetTagged("ESPItem")) do
        if item:IsA("Model") or item:IsA("BasePart") then
            local h = Instance.new("Highlight")
            h.Name = "FaisalItemHighlight"
            h.FillColor = Color3.fromRGB(255, 190, 40)
            h.Adornee = item
            h.Parent = item
            itemHighlights[item] = h
        end
    end
end
toggle(espBody, "Player ESP (Studio test)", setPlayerHighlights)
toggle(espBody, "Item ESP (tag items ESPItem)", setItemHighlights)

local teleport = newPage("Teleport")
local tpBody = section(teleport, "TELEPORT MENU")
local destinations = {"Spawn", "Bank", "Shop", "Safe", "Other"}
local function teleportTo(name)
    local target = workspace:FindFirstChild(name, true)
    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not root then return end
    if target then
        local part = target:IsA("Model") and (target.PrimaryPart or target:FindFirstChildWhichIsA("BasePart", true)) or target
        if part and part:IsA("BasePart") then
            root.CFrame = part.CFrame + Vector3.new(0, 4, 0)
        else
            warn("Destination has no BasePart:", name)
        end
    else
        warn("Add a Part or Model named '" .. name .. "' to Workspace.")
    end
end
for _, name in ipairs(destinations) do
    action(tpBody, "Teleport: " .. name, function() teleportTo(name) end)
end
make("TextLabel", {
    Size = UDim2.new(1, 0, 0, 38), BackgroundTransparency = 1,
    Text = "Add matching Parts or Models named Spawn, Bank, Shop, Safe and Other in Workspace.",
    TextWrapped = true, Font = Enum.Font.Gotham, TextColor3 = MUTED, TextSize = 12
}, tpBody)

local playerPage = newPage("Player")
local playerBody = section(playerPage, "PLAYER SETTINGS")
action(playerBody, "Reset Character", function()
    local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
    if hum then hum.Health = 0 end
end)
toggle(playerBody, "Re-apply movement settings", function(on)
    if on then applyMovement() end
end)

local settings = newPage("Settings")
local settingsBody = section(settings, "INTERFACE SETTINGS")
toggle(settingsBody, "Always show GUI", function(on) main.Visible = on end)
action(settingsBody, "Restore default movement", function()
    speedValue, jumpValue = 16, 50
    applyMovement()
end)

local misc = newPage("Misc")
local miscBody = section(misc, "MISC & EXTRA")
toggle(miscBody, "Anti AFK (own experience)", function(on)
    print("Anti AFK switch:", on, "- implement according to your experience's rules.")
end)
toggle(miscBody, "Hide GUI", function(on) main.Visible = not on end)

local info = newPage("Info")
local infoBody = section(info, "INFORMATION")
make("TextLabel", {
    Size = UDim2.new(1, 0, 0, 100), BackgroundTransparency = 1,
    Text = "FAISAL SCRIPT\\nBOBO HEIST • PREMIUM EDITION\\nAuthorized Roblox Studio template.\\nAuto features need your own server-side game logic.",
    TextWrapped = true, Font = Enum.Font.GothamBold, TextColor3 = WHITE,
    TextSize = 14, TextYAlignment = Enum.TextYAlignment.Top
}, infoBody)

local order = {"Home", "Farming", "ESP", "Teleport", "Player", "Settings", "Misc", "Info"}
for i, name in ipairs(order) do
    local b = make("TextButton", {
        Name = name .. "Button", Size = UDim2.new(1, -12, 0, 34),
        Position = UDim2.fromOffset(6, 6 + (i-1)*39),
        BackgroundColor3 = Color3.fromRGB(35, 29, 36), Text = name,
        TextColor3 = WHITE, Font = Enum.Font.GothamBold, TextSize = 13
    }, nav)
    corner(b, 8)
    navButtons[name] = b
    b.MouseButton1Click:Connect(function() showPage(name) end)
end
showPage("Home")

-- Drag the window using the top bar.
local dragging, dragStart, startPos
top.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)
UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

local minimized = false
minimize.MouseButton1Click:Connect(function()
    minimized = not minimized
    content.Visible = not minimized
    nav.Visible = not minimized
    main.Size = minimized and UDim2.fromOffset(650, 100) or UDim2.fromOffset(650, 450)
    minimize.Text = minimized and "+" or "—"
end)
close.MouseButton1Click:Connect(function() gui:Destroy() end)

print("FAISAL SCRIPT Premium GUI loaded for your own Roblox Studio experience.")
'''
path = "/mnt/data/FAISAL_SCRIPT_BOBO_HEIST_PREMIUM.lua"
with open(path, "w", encoding="utf-8") as f:
    f.write(code)
print(path, len(code.splitlines()))
