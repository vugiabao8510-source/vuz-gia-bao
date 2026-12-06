
-- B IPHONE FPS BOOST | CYBER BLUE
-- Tối ưu hiệu ứng đồ họa phía máy người chơi

local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local UIS = game:GetService("UserInputService")
local player = Players.LocalPlayer

-- Xóa menu cũ nếu có
local oldGui
pcall(function()
    oldGui = gethui():FindFirstChild("B_IPHONE_BOOST")
end)
if not oldGui then
    pcall(function()
        oldGui = game:GetService("CoreGui"):FindFirstChild("B_IPHONE_BOOST")
    end)
end
if oldGui then oldGui:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "B_IPHONE_BOOST"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local parent
pcall(function() parent = gethui() end)
if not parent then
    parent = game:GetService("CoreGui")
end
gui.Parent = parent

local blue = Color3.fromRGB(0, 170, 255)
local dark = Color3.fromRGB(10, 15, 27)
local gray = Color3.fromRGB(35, 43, 58)
local white = Color3.fromRGB(240, 248, 255)

local active = {
    fps = false,
    lag = false,
    graphics = false
}

-- Lưu cài đặt gốc để khôi phục
local saved = {}

local function change(obj, prop, value)
    if not obj then return end
    saved[obj] = saved[obj] or {}
    if saved[obj][prop] == nil then
        local ok, old = pcall(function()
            return obj[prop]
        end)
        if not ok then return end
        saved[obj][prop] = old
    end
    pcall(function() obj[prop] = value end)
end

local function restore()
    for obj, props in pairs(saved) do
        for prop, value in pairs(props) do
            pcall(function() obj[prop] = value end)
        end
    end
    table.clear(saved)
end

local function optimizeObject(obj)
    if active.fps then
        if obj:IsA("PostEffect") then
            change(obj, "Enabled", false)
        end
    end

    if active.lag then
        if obj:IsA("ParticleEmitter")
        or obj:IsA("Trail")
        or obj:IsA("Beam")
        or obj:IsA("Smoke")
        or obj:IsA("Fire")
        or obj:IsA("Sparkles") then
            change(obj, "Enabled", false)
        end
    end

    if active.graphics then
        if obj:IsA("BasePart") then
            change(obj, "CastShadow", false)
        end
    end
end

local function applyAll()
    restore()

    if active.fps then
        change(Lighting, "GlobalShadows", false)
        change(Lighting, "EnvironmentDiffuseScale", 0)
        change(Lighting, "EnvironmentSpecularScale", 0)
    end

    if active.graphics then
        local terrain = workspace:FindFirstChildOfClass("Terrain")
        if terrain then
            change(terrain, "Decoration", false)
            change(terrain, "WaterWaveSize", 0)
            change(terrain, "WaterWaveSpeed", 0)
        end
    end

    for _, obj in ipairs(game:GetDescendants()) do
        optimizeObject(obj)
    end
end

game.DescendantAdded:Connect(function(obj)
    task.defer(function()
        optimizeObject(obj)
    end)
end)

-- Menu chính
local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(440, 245)
main.Position = UDim2.new(0.5, -220, 0.5, -122)
main.BackgroundColor3 = dark
main.BorderSizePixel = 0
main.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 14)
corner.Parent = main

local stroke = Instance.new("UIStroke")
stroke.Color = blue
stroke.Thickness = 2
stroke.Parent = main

local scale = Instance.new("UIScale")
scale.Parent = main

local camera = workspace.CurrentCamera
local function resize()
    if camera then
        local v = camera.ViewportSize
        scale.Scale = math.min(1, v.X / 470, v.Y / 290)
    end
end
resize()
if camera then
    camera:GetPropertyChangedSignal("ViewportSize"):Connect(resize)
end

-- Thanh tiêu đề
local top = Instance.new("TextButton")
top.Size = UDim2.new(1, 0, 0, 48)
top.BackgroundColor3 = Color3.fromRGB(15, 30, 50)
top.Text = "  B   |   TĂNG FPS IPHONE"
top.TextColor3 = white
top.TextSize = 18
top.Font = Enum.Font.GothamBold
top.Parent = main

local topCorner = Instance.new("UICorner")
topCorner.CornerRadius = UDim.new(0, 12)
topCorner.Parent = top

-- Logo B
local logo = Instance.new("TextLabel")
logo.Size = UDim2.fromOffset(48, 48)
logo.Position = UDim2.fromOffset(8, 60)
logo.BackgroundColor3 = Color3.fromRGB(0, 65, 110)
logo.Text = "B"
logo.TextColor3 = white
logo.TextSize = 30
logo.Font = Enum.Font.GothamBlack
logo.Parent = main

local logoCorner = Instance.new("UICorner")
logoCorner.CornerRadius = UDim.new(1, 0)
logoCorner.Parent = logo

local function makeButton(text, y)
    local b = Instance.new("TextButton")
    b.Size = UDim2.fromOffset(345, 39)
    b.Position = UDim2.fromOffset(75, y)
    b.BackgroundColor3 = gray
    b.TextColor3 = white
    b.TextSize = 14
    b.Font = Enum.Font.GothamBold
    b.Text = text
    b.Parent = main

    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 8)
    c.Parent = b
    return b
end

local function toggleButton(name, key, y)
    local b = makeButton(name .. "  [TẮT]", y)

    local function update()
        b.Text = name .. (active[key] and "  [BẬT]" or "  [TẮT]")
        b.BackgroundColor3 = active[key] and blue or gray
    end

    b.MouseButton1Click:Connect(function()
        active[key] = not active[key]
        applyAll()
        update()
    end)

    return update
end

local updateFPS = toggleButton("TĂNG FPS", "fps", 60)
local updateLag = toggleButton("CHỐNG GIẬT LAG", "lag", 105)
local updateGraphics = toggleButton("GIẢM ĐỒ HỌA", "graphics", 150)

local restoreBtn = makeButton("KHÔI PHỤC CÀI ĐẶT", 198)
restoreBtn.Size = UDim2.fromOffset(170, 32)
restoreBtn.Position = UDim2.fromOffset(75, 198)
restoreBtn.BackgroundColor3 = Color3.fromRGB(45, 55, 75)

restoreBtn.MouseButton1Click:Connect(function()
    active.fps = false
    active.lag = false
    active.graphics = false
    applyAll()
    updateFPS()
    updateLag()
    updateGraphics()
end)

local hideBtn = makeButton("ẨN MENU", 198)
hideBtn.Size = UDim2.fromOffset(165, 32)
hideBtn.Position = UDim2.fromOffset(255, 198)
hideBtn.BackgroundColor3 = Color3.fromRGB(0, 100, 165)

-- Nút B nổi khi ẩn menu
local bubble = Instance.new("TextButton")
bubble.Size = UDim2.fromOffset(54, 54)
bubble.Position = UDim2.new(1, -75, 0.5, -27)
bubble.BackgroundColor3 = Color3.fromRGB(0, 75, 130)
bubble.Text = "B"
bubble.TextColor3 = white
bubble.TextSize = 30
bubble.Font = Enum.Font.GothamBlack
bubble.Visible = false
bubble.Parent = gui

local bubbleCorner = Instance.new("UICorner")
bubbleCorner.CornerRadius = UDim.new(1, 0)
bubbleCorner.Parent = bubble

local bubbleStroke = Instance.new("UIStroke")
bubbleStroke.Color = blue
bubbleStroke.Thickness = 2
bubbleStroke.Parent = bubble

hideBtn.MouseButton1Click:Connect(function()
    main.Visible = false
    bubble.Visible = true
end)

bubble.MouseButton1Click:Connect(function()
    bubble.Visible = false
    main.Visible = true
end)

-- Kéo menu bằng thanh tiêu đề
local dragging = false
local dragStart, startPos

top.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseMovement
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

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)
