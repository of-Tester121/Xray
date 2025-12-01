-- Optimized X-Ray Panel with Key System and Credits
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Workspace = game:GetService("Workspace")

local XRayEnabled = false
local Key = "EduHubOnly"
local XRayParts = {} -- store parts once

-- Create UI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "XRay_AdminPanel"
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 300, 0, 200)
MainFrame.Position = UDim2.new(0.5, -150, 0.5, -100)
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
MainFrame.BorderSizePixel = 0
MainFrame.Visible = false
MainFrame.Parent = ScreenGui

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 40)
Title.BackgroundTransparency = 1
Title.Text = "Edu Hub X-Ray Panel"
Title.TextColor3 = Color3.new(1,1,1)
Title.Font = Enum.Font.GothamBold
Title.TextScaled = true
Title.Parent = MainFrame

local ToggleButton = Instance.new("TextButton")
ToggleButton.Size = UDim2.new(0, 200, 0, 50)
ToggleButton.Position = UDim2.new(0.5, -100, 0.5, -25)
ToggleButton.Text = "Toggle X-Ray"
ToggleButton.BackgroundColor3 = Color3.fromRGB(50,50,50)
ToggleButton.TextColor3 = Color3.new(1,1,1)
ToggleButton.Font = Enum.Font.GothamBold
ToggleButton.TextScaled = true
ToggleButton.Parent = MainFrame

local MinimizeButton = Instance.new("TextButton")
MinimizeButton.Size = UDim2.new(0, 30, 0, 30)
MinimizeButton.Position = UDim2.new(1, -35, 0, 5)
MinimizeButton.Text = "_"
MinimizeButton.BackgroundColor3 = Color3.fromRGB(80,80,80)
MinimizeButton.TextColor3 = Color3.new(1,1,1)
MinimizeButton.Font = Enum.Font.GothamBold
MinimizeButton.Parent = MainFrame

-- Key Frame
local KeyFrame = Instance.new("Frame")
KeyFrame.Size = UDim2.new(0, 300, 0, 150)
KeyFrame.Position = UDim2.new(0.5, -150, 0.5, -75)
KeyFrame.BackgroundColor3 = Color3.fromRGB(25,25,25)
KeyFrame.BorderSizePixel = 0
KeyFrame.Parent = ScreenGui

local KeyLabel = Instance.new("TextLabel")
KeyLabel.Size = UDim2.new(1,0,0,40)
KeyLabel.Text = "Enter Key to Access Panel"
KeyLabel.BackgroundTransparency = 1
KeyLabel.TextColor3 = Color3.new(1,1,1)
KeyLabel.Font = Enum.Font.GothamBold
KeyLabel.TextScaled = true
KeyLabel.Parent = KeyFrame

local KeyBox = Instance.new("TextBox")
KeyBox.Size = UDim2.new(0, 200, 0, 40)
KeyBox.Position = UDim2.new(0.5, -100, 0.5, -20)
KeyBox.PlaceholderText = "Enter Key..."
KeyBox.Text = ""
KeyBox.ClearTextOnFocus = false
KeyBox.Font = Enum.Font.Gotham
KeyBox.TextColor3 = Color3.new(1,1,1)
KeyBox.BackgroundColor3 = Color3.fromRGB(50,50,50)
KeyBox.TextScaled = true
KeyBox.Parent = KeyFrame

local KeyButton = Instance.new("TextButton")
KeyButton.Size = UDim2.new(0, 100, 0, 40)
KeyButton.Position = UDim2.new(0.5, -50, 0.8, -20)
KeyButton.Text = "Verify"
KeyButton.BackgroundColor3 = Color3.fromRGB(70,70,70)
KeyButton.TextColor3 = Color3.new(1,1,1)
KeyButton.Font = Enum.Font.GothamBold
KeyButton.TextScaled = true
KeyButton.Parent = KeyFrame

-- Verify key
KeyButton.MouseButton1Click:Connect(function()
    if KeyBox.Text == Key then
        KeyFrame:Destroy()
        MainFrame.Visible = true

        -- Store all parts that can be X-Rayed once
        for _, part in pairs(Workspace:GetDescendants()) do
            if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
                table.insert(XRayParts, part)
            end
        end
    else
        KeyLabel.Text = "Incorrect Key!"
        KeyLabel.TextColor3 = Color3.new(1,0,0)
    end
end)

-- Toggle X-Ray logic
ToggleButton.MouseButton1Click:Connect(function()
    XRayEnabled = not XRayEnabled
    for _, part in pairs(XRayParts) do
        if part and part.Parent then
            part.Transparency = XRayEnabled and 0.5 or 0
        end
    end
end)

-- Minimize logic
MinimizeButton.MouseButton1Click:Connect(function()
    MainFrame.Visible = false
end)
