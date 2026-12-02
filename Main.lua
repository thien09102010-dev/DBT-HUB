--[[
    DBT HUB V1 - MOBILE EDITION
    Developer: DUONG BAO THIEN
    Platform: Roblox Studio
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "DBT_HUB"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local BLUE = Color3.fromRGB(0, 170, 255)
local DARK = Color3.fromRGB(12, 17, 29)
local PANEL = Color3.fromRGB(20, 29, 45)
local WHITE = Color3.fromRGB(235, 245, 255)

local function create(class, props, parent)
    local obj = Instance.new(class)
    for k, v in pairs(props) do
        obj[k] = v
    end
    obj.Parent = parent
    return obj
end

-- Main window
local main = create("Frame", {
    Size = UDim2.fromOffset(340, 420),
    Position = UDim2.new(0.5, -170, 0.5, -210),
    BackgroundColor3 = DARK,
    BorderSizePixel = 0
}, gui)

create("UICorner", {CornerRadius = UDim.new(0, 14)}, main)

create("UIStroke", {
    Color = BLUE,
    Thickness = 1.5,
    Transparency = 0.15
}, main)

-- Header
local header = create("Frame", {
    Size = UDim2.new(1, 0, 0, 58),
    BackgroundColor3 = PANEL,
    BorderSizePixel = 0
}, main)

create("UICorner", {CornerRadius = UDim.new(0, 14)}, header)

create("TextLabel", {
    Size = UDim2.new(0.7, 0, 1, 0),
    Position = UDim2.fromOffset(15, 0),
    BackgroundTransparency = 1,
    Text = "DBT HUB",
    TextColor3 = BLUE,
    TextSize = 25,
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Left
}, header)

local minimize = create("TextButton", {
    Size = UDim2.fromOffset(35, 35),
    Position = UDim2.new(1, -45, 0, 11),
    Text = "—",
    TextSize = 22,
    TextColor3 = WHITE,
    BackgroundColor3 = DARK,
    Font = Enum.Font.GothamBold
}, header)

create("UICorner", {CornerRadius = UDim.new(0, 8)}, minimize)

-- Dragging
local dragging = false
local dragStart, startPos

header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

-- Tab bar
local tabs = create("Frame", {
    Size = UDim2.new(1, -20, 0, 42),
    Position = UDim2.fromOffset(10, 68),
    BackgroundTransparency = 1
}, main)

local tabNames = {"Home", "Player", "Teleport", "Settings"}
local pages = {}

local content = create("Frame", {
    Size = UDim2.new(1, -20, 1, -125),
    Position = UDim2.fromOffset(10, 115),
    BackgroundColor3 = PANEL,
    BorderSizePixel = 0
}, main)

create("UICorner", {CornerRadius = UDim.new(0, 10)}, content)

for _, name in ipairs(tabNames) do
    local page = create("ScrollingFrame", {
        Size = UDim2.new(1, -16, 1, -16),
        Position = UDim2.fromOffset(8, 8),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 3,
        Visible = false,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y
    }, content)

    create("UIListLayout", {
        Padding = UDim.new(0, 9),
        SortOrder = Enum.SortOrder.LayoutOrder
    }, page)

    pages[name] = page
end

local function label(parent, text)
    return create("TextLabel", {
        Size = UDim2.new(1, -8, 0, 38),
        BackgroundColor3 = DARK,
        Text = text,
        TextColor3 = WHITE,
        TextSize = 14,
        Font = Enum.Font.GothamMedium
    }, parent)
end

local function button(parent, text, callback)
    local b = create("TextButton", {
        Size = UDim2.new(1, -8, 0, 42),
        BackgroundColor3 = DARK,
        Text = text,
        TextColor3 = WHITE,
        TextSize = 14,
        Font = Enum.Font.GothamBold,
        AutoButtonColor = true
    }, parent)

    create("UICorner", {
        CornerRadius = UDim.new(0, 8)
    }, b)

    create("UIStroke", {
        Color = BLUE,
        Transparency = 0.55
    }, b)

    b.Activated:Connect(callback)
    return b
end

-- HOME
label(pages.Home, "WELCOME TO DBT HUB")
label(pages.Home, "Developer: DUONG BAO THIEN")
label(pages.Home, "Version: 1.0 Mobile Edition")
label(pages.Home, "Status: UI Ready")

-- PLAYER
local stats = label(pages.Player, "Loading player information...")

local function updateStats()
    local character = player.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")

    if humanoid then
        stats.Text = "PLAYER: " .. player.Name ..
            "\nHealth: " .. math.floor(humanoid.Health) ..
            "\nMax Health: " .. math.floor(humanoid.MaxHealth) ..
            "\nWalkSpeed: " .. math.floor(humanoid.WalkSpeed)
    else
        stats.Text = "Waiting for character..."
    end
end

button(pages.Player, "REFRESH PLAYER INFO", updateStats)

-- TELEPORT (for destinations in your own Roblox game)
label(pages.Teleport, "YOUR GAME DESTINATIONS")

button(pages.Teleport, "Teleport: Spawn", function()
    local destinations = workspace:FindFirstChild("DBT_Destinations")
    local spawn = destinations and destinations:FindFirstChild("Spawn")

    local character = player.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")

    if spawn and spawn:IsA("BasePart") and root then
        character:PivotTo(spawn.CFrame + Vector3.new(0, 3, 0))
    end
end)

-- SETTINGS
label(pages.Settings, "CUSTOMIZE YOUR HUB")

local effects = true

button(pages.Settings, "TOGGLE BLUE BORDER", function()
    effects = not effects
    local stroke = main:FindFirstChildOfClass("UIStroke")
    if stroke then
        stroke.Enabled = effects
    end
end)

button(pages.Settings, "RESET WINDOW POSITION", function()
    main.Position = UDim2.new(0.5, -170, 0.5, -210)
end)

-- Tab buttons
for i, name in ipairs(tabNames) do
    local tab = create("TextButton", {
        Size = UDim2.new(0.25, -4, 1, 0),
        Position = UDim2.new((i-1)*0.25, 0, 0, 0),
        BackgroundColor3 = DARK,
        Text = name,
        TextColor3 = WHITE,
        TextSize = 11,
        Font = Enum.Font.GothamBold
    }, tabs)

    create("UICorner", {CornerRadius = UDim.new(0, 7)}, tab)

    tab.Activated:Connect(function()
        for _, page in pairs(pages) do
            page.Visible = false
        end

        pages[name].Visible = true

        for _, child in ipairs(tabs:GetChildren()) do
            if child:IsA("TextButton") then
                child.BackgroundColor3 = DARK
            end
        end

        tab.BackgroundColor3 = BLUE

        if name == "Player" then
            updateStats()
        end
    end)
end

pages.Home.Visible = true

-- Minimize / Restore
local minimized = false

minimize.Activated:Connect(function()
    minimized = not minimized

    TweenService:Create(main, TweenInfo.new(0.2), {
        Size = minimized
            and UDim2.fromOffset(180, 58)
            or UDim2.fromOffset(340, 420)
    }):Play()

    tabs.Visible = not minimized
    content.Visible = not minimized
    minimize.Text = minimized and "+" or "—"
end)

print("DBT HUB V1 LOADED")
