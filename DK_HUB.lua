
-- DK HUB | EVADE
-- Mobile Floating GUI
-- UI Prototype

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "DK_HUB_EVADE"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(240, 155)
main.Position = UDim2.new(0.5, -120, 0.4, 0)
main.BackgroundColor3 = Color3.fromRGB(18,18,18)
main.BorderSizePixel = 0
main.Active = true
main.Draggable = true
main.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0,10)
corner.Parent = main

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(220,0,0)
stroke.Thickness = 2
stroke.Parent = main

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,0,0,40)
title.BackgroundColor3 = Color3.fromRGB(130,0,0)
title.Text = "DK HUB | EVADE"
title.TextColor3 = Color3.new(1,1,1)
title.TextSize = 18
title.Font = Enum.Font.GothamBold
title.Parent = main

local button = Instance.new("TextButton")
button.Size = UDim2.new(0.85,0,0,45)
button.Position = UDim2.new(0.075,0,0,65)
button.BackgroundColor3 = Color3.fromRGB(65,65,65)
button.TextColor3 = Color3.new(1,1,1)
button.Text = "Auto Emote Dash : OFF"
button.TextSize = 13
button.Font = Enum.Font.GothamBold
button.Parent = main

local enabled = false

button.MouseButton1Click:Connect(function()
    enabled = not enabled

    button.Text = enabled
        and "Auto Emote Dash : ON"
        or "Auto Emote Dash : OFF"

    button.BackgroundColor3 = enabled
        and Color3.fromRGB(170,0,0)
        or Color3.fromRGB(65,65,65)
end)
