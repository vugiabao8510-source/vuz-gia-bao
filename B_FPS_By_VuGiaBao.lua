
--[[
    B FPS OPTIMIZER
    BY VU GIA BAO
    Blox Fruits | Delta
]]

local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")

local Player = Players.LocalPlayer

local Settings = {
    LowGraphics = true,
    NoShadows = true,
    LowEffects = true,
    LowParticles = true
}

-- GUI
local Gui = Instance.new("ScreenGui")
Gui.Name = "B_FPS_Optimizer"
Gui.ResetOnSpawn = false

local ok = pcall(function()
    Gui.Parent = game:GetService("CoreGui")
end)

if not ok then
    Gui.Parent = Player:WaitForChild("PlayerGui")
end

local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(235, 300)
Main.Position = UDim2.new(0.5, -117, 0.35, 0)
Main.BackgroundColor3 = Color3.fromRGB(13, 17, 27)
Main.Parent = Gui

Instance.new("UICorner", Main).CornerRadius =
    UDim.new(0, 12)

local Stroke = Instance.new("UIStroke")
Stroke.Color = Color3.fromRGB(0, 160, 255)
Stroke.Thickness = 1.5
Stroke.Parent = Main

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 48)
Title.BackgroundTransparency = 1
Title.Text = "B  FPS OPTIMIZER"
Title.TextColor3 = Color3.fromRGB(50, 180, 255)
Title.TextSize = 19
Title.Font = Enum.Font.GothamBold
Title.Parent = Main

-- Menu drag
local dragging, dragStart, startPos

Title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = Main.Position
    end
end)

game:GetService("UserInputService").InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseMovement
    ) then
        local delta = input.Position - dragStart
        Main.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

game:GetService("UserInputService").InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

-- Safe graphics optimization
local function Optimize()
    if Settings.NoShadows then
        Lighting.GlobalShadows = false
    end

    if Settings.LowEffects then
        for _, obj in ipairs(Lighting:GetDescendants()) do
            if obj:IsA("PostEffect") then
                obj.Enabled = false
            end
        end
    end

    if Settings.LowParticles then
        for _, obj in ipairs(workspace:GetDescendants()) do
            if obj:IsA("ParticleEmitter")
            or obj:IsA("Trail")
            or obj:IsA("Beam") then
                obj.Enabled = false
            end
        end
    end

    if Settings.LowGraphics then
        pcall(function()
            settings().Rendering.QualityLevel = 1
        end)
    end
end

Optimize()

-- Minimize button
local Mini = Instance.new("TextButton")
Mini.Size = UDim2.fromOffset(48, 48)
Mini.Position = UDim2.new(0, 15, 0.5, 0)
Mini.Text = "B"
Mini.TextSize = 25
Mini.Font = Enum.Font.GothamBold
Mini.TextColor3 = Color3.fromRGB(50, 180, 255)
Mini.BackgroundColor3 = Color3.fromRGB(13, 17, 27)
Mini.Visible = false
Mini.Parent = Gui

local Hide = Instance.new("TextButton")
Hide.Size = UDim2.fromOffset(35, 30)
Hide.Position = UDim2.new(1, -40, 0, 8)
Hide.Text = "–"
Hide.TextSize = 22
Hide.TextColor3 = Color3.new(1, 1, 1)
Hide.BackgroundColor3 = Color3.fromRGB(25, 40, 60)
Hide.Parent = Main

Hide.MouseButton1Click:Connect(function()
    Main.Visible = false
    Mini.Visible = true
end)

Mini.MouseButton1Click:Connect(function()
    Main.Visible = true
    Mini.Visible = false
end)

-- Footer
local Footer = Instance.new("TextLabel")
Footer.Size = UDim2.new(1, 0, 0, 30)
Footer.Position = UDim2.new(0, 0, 1, -30)
Footer.BackgroundTransparency = 1
Footer.Text = "BY VU GIA BAO"
Footer.TextColor3 = Color3.fromRGB(90, 150, 190)
Footer.TextSize = 11
Footer.Parent = Main

print("B FPS OPTIMIZER LOADED")
