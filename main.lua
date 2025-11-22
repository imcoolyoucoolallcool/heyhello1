-- Music Player GUI Script by ROBLOX СКРИПТЫ
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local SoundService = game:GetService("SoundService")

local player = Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "MusicPlayer"
gui.ResetOnSpawn = false

-- Main Frame
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 350, 0, 200)
mainFrame.Position = UDim2.new(0.5, -175, 0.5, -100)
mainFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
mainFrame.BorderSizePixel = 0
mainFrame.Parent = gui

-- Corner
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = mainFrame

-- Drag detector
local dragDetector = Instance.new("TextButton")
dragDetector.Size = UDim2.new(1, 0, 0, 30)
dragDetector.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
dragDetector.Text = ""
dragDetector.AutoButtonColor = false
dragDetector.Parent = mainFrame

local dragCorner = Instance.new("UICorner")
dragCorner.CornerRadius = UDim.new(0, 12)
dragCorner.Parent = dragDetector

-- Title
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 1, 0)
title.BackgroundTransparency = 1
title.Text = "Music Player"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.Font = Enum.Font.GothamBold
title.TextSize = 14
title.Parent = dragDetector

-- ID Input
local idBox = Instance.new("TextBox")
idBox.Size = UDim2.new(0.8, 0, 0, 35)
idBox.Position = UDim2.new(0.1, 0, 0.2, 0)
idBox.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
idBox.PlaceholderText = "Enter Sound ID"
idBox.Text = ""
idBox.TextColor3 = Color3.fromRGB(255, 255, 255)
idBox.Font = Enum.Font.Gotham
idBox.TextSize = 12
idBox.Parent = mainFrame

local idCorner = Instance.new("UICorner")
idCorner.CornerRadius = UDim.new(0, 8)
idCorner.Parent = idBox

-- Play Button
local playBtn = Instance.new("TextButton")
playBtn.Size = UDim2.new(0.3, 0, 0, 35)
playBtn.Position = UDim2.new(0.1, 0, 0.45, 0)
playBtn.BackgroundColor3 = Color3.fromRGB(76, 175, 80)
playBtn.Text = "PLAY"
playBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
playBtn.Font = Enum.Font.GothamBold
playBtn.TextSize = 12
playBtn.Parent = mainFrame

local playCorner = Instance.new("UICorner")
playCorner.CornerRadius = UDim.new(0, 8)
playCorner.Parent = playBtn

-- Stop Button
local stopBtn = Instance.new("TextButton")
stopBtn.Size = UDim2.new(0.3, 0, 0, 35)
stopBtn.Position = UDim2.new(0.6, 0, 0.45, 0)
stopBtn.BackgroundColor3 = Color3.fromRGB(244, 67, 54)
stopBtn.Text = "STOP"
stopBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
stopBtn.Font = Enum.Font.GothamBold
stopBtn.TextSize = 12
stopBtn.Parent = mainFrame

local stopCorner = Instance.new("UICorner")
stopCorner.CornerRadius = UDim.new(0, 8)
stopCorner.Parent = stopBtn

-- Status
local status = Instance.new("TextLabel")
status.Size = UDim2.new(0.8, 0, 0, 25)
status.Position = UDim2.new(0.1, 0, 0.75, 0)
status.BackgroundTransparency = 1
status.Text = "Enter Sound ID and press PLAY"
status.TextColor3 = Color3.fromRGB(200, 200, 200)
status.Font = Enum.Font.Gotham
status.TextSize = 11
status.Parent = mainFrame

-- Footer
local footer = Instance.new("TextLabel")
footer.Size = UDim2.new(1, 0, 0, 20)
footer.Position = UDim2.new(0, 0, 1, -20)
footer.BackgroundTransparency = 1
footer.Text = "by ROBLOX СКРИПТЫ"
footer.TextColor3 = Color3.fromRGB(150, 150, 150)
footer.Font = Enum.Font.Gotham
footer.TextSize = 10
footer.Parent = mainFrame

-- Drag functionality
local dragging = false
local dragInput, dragStart, startPos

local function update(input)
    local delta = input.Position - dragStart
    mainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end

dragDetector.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = mainFrame.Position
        
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

dragDetector.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement then
        dragInput = input
    end
end)

game:GetService("UserInputService").InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        update(input)
    end
end)

-- Music functionality
local currentSound

playBtn.MouseButton1Click:Connect(function()
    local soundId = tonumber(idBox.Text)
    if soundId then
        if currentSound then
            currentSound:Stop()
            currentSound:Destroy()
        end
        
        currentSound = Instance.new("Sound")
        currentSound.SoundId = "rbxassetid://" .. soundId
        currentSound.Parent = SoundService
        currentSound:Play()
        
        status.Text = "Playing: " .. soundId
        status.TextColor3 = Color3.fromRGB(76, 175, 80)
        
        -- Button animation
        playBtn.BackgroundColor3 = Color3.fromRGB(56, 142, 60)
        wait(0.1)
        playBtn.BackgroundColor3 = Color3.fromRGB(76, 175, 80)
    else
        status.Text = "Invalid Sound ID!"
        status.TextColor3 = Color3.fromRGB(244, 67, 54)
    end
end)

stopBtn.MouseButton1Click:Connect(function()
    if currentSound then
        currentSound:Stop()
        currentSound:Destroy()
        currentSound = nil
        status.Text = "Music stopped"
        status.TextColor3 = Color3.fromRGB(244, 67, 54)
        
        -- Button animation
        stopBtn.BackgroundColor3 = Color3.fromRGB(198, 40, 40)
        wait(0.1)
        stopBtn.BackgroundColor3 = Color3.fromRGB(244, 67, 54)
    end
end)

-- Hover effects
local function createHoverEffect(button, normalColor, hoverColor)
    button.MouseEnter:Connect(function()
        button.BackgroundColor3 = hoverColor
    end)
    
    button.MouseLeave:Connect(function()
        button.BackgroundColor3 = normalColor
    end)
end

createHoverEffect(playBtn, Color3.fromRGB(76, 175, 80), Color3.fromRGB(86, 185, 90))
createHoverEffect(stopBtn, Color3.fromRGB(244, 67, 54), Color3.fromRGB(254, 77, 64))

gui.Parent = player:WaitForChild("PlayerGui")
