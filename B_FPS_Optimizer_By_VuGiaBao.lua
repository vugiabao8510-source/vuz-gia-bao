
--====================================================
-- B FPS OPTIMIZER
-- BY VU GIA BAO
-- MOBILE EDITION | BLACK & NEON BLUE
--====================================================

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")

local Player = Players.LocalPlayer
local CoreGui = game:GetService("CoreGui")

pcall(function()
    CoreGui:FindFirstChild("B_FPS_VUGIABAO"):Destroy()
end)

local GUI = Instance.new("ScreenGui")
GUI.Name = "B_FPS_VUGIABAO"
GUI.ResetOnSpawn = false
GUI.DisplayOrder = 999

local success = pcall(function()
    GUI.Parent = CoreGui
end)

if not success then
    GUI.Parent = Player:WaitForChild("PlayerGui")
end

local BLUE = Color3.fromRGB(0, 170, 255)
local DARK = Color3.fromRGB(5, 10, 22)
local PANEL = Color3.fromRGB(12, 22, 39)
local WHITE = Color3.fromRGB(245, 250, 255)
local GREY = Color3.fromRGB(145, 165, 190)

local states = {
    Graphics = false,
    Shadows = false,
    Particles = false,
    Texture = false,
    Weather = false,
    FPS = false
}

local saved = {}
local connections = {}

local function save(obj, property)
    saved[obj] = saved[obj] or {}

    if saved[obj][property] == nil then
        pcall(function()
            saved[obj][property] = obj[property]
        end)
    end
end

local function change(obj, property, value)
    save(obj, property)
    pcall(function()
        obj[property] = value
    end)
end

local function restoreProperty(obj, property)
    if saved[obj] and saved[obj][property] ~= nil then
        pcall(function()
            obj[property] = saved[obj][property]
        end)
    end
end

local function restoreAll()
    for obj, properties in pairs(saved) do
        if obj and obj.Parent then
            for property, value in pairs(properties) do
                pcall(function()
                    obj[property] = value
                end)
            end
        end
    end
    table.clear(saved)
end

--====================================================
-- OPTIMIZATION
--====================================================

local function optimizeObject(obj, key)
    if key == "Shadows" and obj:IsA("BasePart") then
        change(obj, "CastShadow", false)

    elseif key == "Particles" then
        if obj:IsA("ParticleEmitter")
        or obj:IsA("Trail")
        or obj:IsA("Beam") then
            change(obj, "Enabled", false)
        end

    elseif key == "Texture" and obj:IsA("BasePart") then
        change(obj, "Material", Enum.Material.SmoothPlastic)

    elseif key == "Weather" and obj:IsA("PostEffect") then
        change(obj, "Enabled", false)
    end
end

local function apply(key)
    if key == "Graphics" or key == "FPS" then
        pcall(function()
            settings().Rendering.QualityLevel =
                Enum.QualityLevel.Level01
        end)
    end

    if key == "Shadows" then
        change(Lighting, "GlobalShadows", false)
    end

    if key == "Shadows" or key == "Particles"
    or key == "Texture" or key == "Weather" then

        for _, obj in ipairs(Workspace:GetDescendants()) do
            optimizeObject(obj, key)
        end

        for _, obj in ipairs(Lighting:GetDescendants()) do
            optimizeObject(obj, key)
        end

        if connections[key] then
            connections[key]:Disconnect()
        end

        connections[key] = Workspace.DescendantAdded:Connect(function(obj)
            if states[key] then
                optimizeObject(obj, key)
            end
        end)
    end
end

local function setOption(key, value)
    states[key] = value

    if value then
        apply(key)
    else
        if connections[key] then
            connections[key]:Disconnect()
            connections[key] = nil
        end

        if key == "Shadows" then
            restoreProperty(Lighting, "GlobalShadows")
        end

        local property

        if key == "Shadows" then
            property = "CastShadow"
        elseif key == "Particles" then
            property = "Enabled"
        elseif key == "Texture" then
            property = "Material"
        elseif key == "Weather" then
            property = "Enabled"
        end

        if property then
            for obj in pairs(saved) do
                restoreProperty(obj, property)
            end
        end
    end
end

--====================================================
-- UI HELPERS
--====================================================

local function corner(obj, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius)
    c.Parent = obj
end

local function stroke(obj, color, thickness)
    local s = Instance.new("UIStroke")
    s.Color = color
    s.Thickness = thickness
    s.Parent = obj
end

local function label(parent, text, size, position, fontSize, color)
    local t = Instance.new("TextLabel")
    t.Size = size
    t.Position = position
    t.BackgroundTransparency = 1
    t.Text = text
    t.TextColor3 = color or WHITE
    t.TextSize = fontSize
    t.Font = Enum.Font.GothamBold
    t.Parent = parent
    return t
end

local function button(parent, text, size, position)
    local b = Instance.new("TextButton")
    b.Size = size
    b.Position = position
    b.BackgroundColor3 = PANEL
    b.Text = text
    b.TextColor3 = WHITE
    b.TextSize = 14
    b.Font = Enum.Font.GothamBold
    b.Parent = parent
    corner(b, 10)
    stroke(b, BLUE, 1.5)
    return b
end

--====================================================
-- MAIN PANEL
--====================================================

local Main = Instance.new("Frame")
Main.Name = "MainPanel"
Main.Size = UDim2.fromOffset(350, 465)
Main.Position = UDim2.new(0.5, -175, 0.5, -232)
Main.BackgroundColor3 = DARK
Main.BorderSizePixel = 0
Main.Parent = GUI

corner(Main, 18)
stroke(Main, BLUE, 2)

-- HEADER
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 105)
Header.BackgroundTransparency = 1
Header.Parent = Main

local Title = label(
    Header, "B FPS OPTIMIZER",
    UDim2.new(1, -90, 0, 35),
    UDim2.fromOffset(12, 15), 23, BLUE
)

local Brand = label(
    Header, "BY VŨ GIA BẢO",
    UDim2.new(1, -20, 0, 25),
    UDim2.fromOffset(10, 53), 15, BLUE
)

local Minimize = button(
    Header, "—",
    UDim2.fromOffset(37, 37),
    UDim2.new(1, -83, 0, 12)
)

local Close = button(
    Header, "×",
    UDim2.fromOffset(37, 37),
    UDim2.new(1, -42, 0, 12)
)

--====================================================
-- TOGGLE LIST
--====================================================

local Scroll = Instance.new("ScrollingFrame")
Scroll.Size = UDim2.new(1, -20, 1, -165)
Scroll.Position = UDim2.fromOffset(10, 105)
Scroll.BackgroundTransparency = 1
Scroll.BorderSizePixel = 0
Scroll.ScrollBarThickness = 3
Scroll.ScrollBarImageColor3 = BLUE
Scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
Scroll.Parent = Main

local List = Instance.new("UIListLayout")
List.Padding = UDim.new(0, 6)
List.SortOrder = Enum.SortOrder.LayoutOrder
List.Parent = Scroll

local function addToggle(title, description, key)
    local Row = Instance.new("Frame")
    Row.Size = UDim2.new(1, -5, 0, 53)
    Row.BackgroundColor3 = PANEL
    Row.BorderSizePixel = 0
    Row.Parent = Scroll
    corner(Row, 9)

    label(
        Row, title,
        UDim2.new(1, -90, 0, 25),
        UDim2.fromOffset(12, 3), 14, WHITE
    )

    local desc = label(
        Row, description,
        UDim2.new(1, -90, 0, 20),
        UDim2.fromOffset(12, 28), 11, GREY
    )

    desc.Font = Enum.Font.Gotham

    local Toggle = Instance.new("TextButton")
    Toggle.Size = UDim2.fromOffset(54, 27)
    Toggle.Position = UDim2.new(1, -67, 0.5, -13)
    Toggle.Text = ""
    Toggle.BackgroundColor3 = Color3.fromRGB(50, 60, 80)
    Toggle.Parent = Row
    corner(Toggle, 20)

    local Dot = Instance.new("Frame")
    Dot.Size = UDim2.fromOffset(21, 21)
    Dot.Position = UDim2.fromOffset(3, 3)
    Dot.BackgroundColor3 = WHITE
    Dot.Parent = Toggle
    corner(Dot, 20)

    local function refresh()
        if states[key] then
            Toggle.BackgroundColor3 = BLUE
            Dot.Position = UDim2.new(1, -24, 0, 3)
        else
            Toggle.BackgroundColor3 = Color3.fromRGB(50, 60, 80)
            Dot.Position = UDim2.fromOffset(3, 3)
        end
    end

    Toggle.MouseButton1Click:Connect(function()
        setOption(key, not states[key])
        refresh()
    end)

    refresh()
end

addToggle("Graphics Optimization", "Giảm chất lượng đồ họa", "Graphics")
addToggle("Shadow Optimization", "Tắt bóng đổ", "Shadows")
addToggle("Particle Optimization", "Giảm hiệu ứng hạt", "Particles")
addToggle("Texture Optimization", "Giảm chất lượng vật liệu", "Texture")
addToggle("Weather Effects", "Tắt hiệu ứng hậu kỳ", "Weather")
addToggle("FPS Stability", "Ưu tiên đồ họa thấp", "FPS")

--====================================================
-- BOTTOM BUTTONS
--====================================================

local Footer = Instance.new("Frame")
Footer.Size = UDim2.new(1, -16, 0, 47)
Footer.Position = UDim2.new(0, 8, 1, -53)
Footer.BackgroundTransparency = 1
Footer.Parent = Main

local Restore = button(
    Footer, "↶  Khôi phục",
    UDim2.new(0.32, -3, 1, 0),
    UDim2.new(0, 0, 0, 0)
)

local Clean = button(
    Footer, "✦  Dọn Game",
    UDim2.new(0.32, -3, 1, 0),
    UDim2.new(0.34, 0, 0, 0)
)

local Advanced = button(
    Footer, "⚙  Cài đặt",
    UDim2.new(0.32, -3, 1, 0),
    UDim2.new(0.68, 0, 0, 0)
)

--====================================================
-- STATUS
--====================================================

local Status = label(
    Main, "B FPS  •  READY",
    UDim2.new(1, 0, 0, 15),
    UDim2.new(0, 0, 1, -16), 10, BLUE
)

--====================================================
-- ADVANCED SETTINGS WINDOW
--====================================================

local AdvancedPanel = Instance.new("Frame")
AdvancedPanel.Size = UDim2.fromOffset(250, 190)
AdvancedPanel.Position = UDim2.new(0.5, -125, 0.5, -95)
AdvancedPanel.BackgroundColor3 = DARK
AdvancedPanel.Visible = false
AdvancedPanel.ZIndex = 10
AdvancedPanel.Parent = GUI
corner(AdvancedPanel, 14)
stroke(AdvancedPanel, BLUE, 2)

label(
    AdvancedPanel, "B CYBER SETTINGS",
    UDim2.new(1, 0, 0, 38),
    UDim2.fromOffset(0, 5), 17, BLUE
).ZIndex = 11

local ResetPosition = button(
    AdvancedPanel, "Đặt lại vị trí menu",
    UDim2.new(1, -24, 0, 37),
    UDim2.fromOffset(12, 53)
)
ResetPosition.ZIndex = 11

local LogoInfo = label(
    AdvancedPanel, "Logo B có thể kéo độc lập",
    UDim2.new(1, -20, 0, 25),
    UDim2.fromOffset(10, 98), 11, GREY
)
LogoInfo.ZIndex = 11

local AdvancedClose = button(
    AdvancedPanel, "ĐÓNG",
    UDim2.new(1, -24, 0, 35),
    UDim2.fromOffset(12, 140)
)
AdvancedClose.ZIndex = 11

Advanced.MouseButton1Click:Connect(function()
    AdvancedPanel.Visible = not AdvancedPanel.Visible
end)

AdvancedClose.MouseButton1Click:Connect(function()
    AdvancedPanel.Visible = false
end)

--====================================================
-- RESTORE BUTTON
--====================================================

Restore.MouseButton1Click:Connect(function()
    for key in pairs(states) do
        setOption(key, false)
    end

    restoreAll()
    Status.Text = "ĐÃ KHÔI PHỤC"
end)

--====================================================
-- CLEAN GAME BUTTON
-- Reapplies selected visual optimizations safely.
-- Does not delete game objects.
--====================================================

Clean.MouseButton1Click:Connect(function()
    for key, enabled in pairs(states) do
        if enabled then
            apply(key)
        end
    end

    Status.Text = "ĐÃ LÀM MỚI TỐI ƯU"
end)

--====================================================
-- CIRCULAR B CYBER LOGO
--====================================================

local Logo = Instance.new("TextButton")
Logo.Name = "B_Cyber_Logo"
Logo.Size = UDim2.fromOffset(78, 78)
Logo.Position = UDim2.new(0, 25, 0.5, -39)
Logo.BackgroundColor3 = Color3.fromRGB(3, 12, 30)
Logo.Text = ""
Logo.Parent = GUI
corner(Logo, 50)
stroke(Logo, BLUE, 3)

local Inner = Instance.new("Frame")
Inner.Size = UDim2.new(1, -10, 1, -10)
Inner.Position = UDim2.fromOffset(5, 5)
Inner.BackgroundColor3 = Color3.fromRGB(10, 28, 60)
Inner.Parent = Logo
corner(Inner, 50)
stroke(Inner, Color3.fromRGB(20, 100, 220), 1.5)

local Crown = label(
    Inner, "♛",
    UDim2.new(1, 0, 0, 22),
    UDim2.fromOffset(0, 4), 18, BLUE
)
Crown.ZIndex = 5

local BLetter = label(
    Inner, "B",
    UDim2.new(1, 0, 0, 45),
    UDim2.fromOffset(0, 22), 39, WHITE
)
BLetter.ZIndex = 5

--====================================================
-- DRAG SYSTEM
-- Separate dragging for menu and logo.
-- Logo tap opens the menu.
--====================================================

local function makeDraggable(object, handle, onClick)
    local dragging = false
    local moved = false
    local startPosition
    local startInput
    local inputObject

    handle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseButton1 then

            dragging = true
            moved = false
            startInput = input.Position
            startPosition = object.Position
            inputObject = input
        end
    end)

    UIS.InputChanged:Connect(function(input)
        if not dragging then return end

        if input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch then

            local delta = input.Position - startInput

            if math.abs(delta.X) > 5 or math.abs(delta.Y) > 5 then
                moved = true
            end

            object.Position = UDim2.new(
                startPosition.X.Scale,
                startPosition.X.Offset + delta.X,
                startPosition.Y.Scale,
                startPosition.Y.Offset + delta.Y
            )
        end
    end)

    UIS.InputEnded:Connect(function(input)
        if dragging and (
            input.UserInputType == Enum.UserInputType.Touch
            or input.UserInputType == Enum.UserInputType.MouseButton1
        ) then
            dragging = false

            if not moved and onClick then
                onClick()
            end
        end
    end)
end

makeDraggable(Main, Title)

makeDraggable(Logo, Logo, function()
    Main.Visible = not Main.Visible
end)

--====================================================
-- BUTTON EVENTS
--====================================================

Minimize.MouseButton1Click:Connect(function()
    Main.Visible = false
    Logo.Visible = true
end)

Close.MouseButton1Click:Connect(function()
    GUI:Destroy()

    for _, connection in pairs(connections) do
        if connection then
            connection:Disconnect()
        end
    end
end)

ResetPosition.MouseButton1Click:Connect(function()
    Main.Position = UDim2.new(0.5, -175, 0.5, -232)
    Logo.Position = UDim2.new(0, 25, 0.5, -39)
    AdvancedPanel.Position = UDim2.new(0.5, -125, 0.5, -95)
    Status.Text = "ĐÃ ĐẶT LẠI VỊ TRÍ"
end)

print("B FPS OPTIMIZER | BY VU GIA BAO")
