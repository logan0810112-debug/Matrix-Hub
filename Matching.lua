local player = game.Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Create ScreenGui and Frame
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "Matrix"
screenGui.Parent = playerGui

local function createCategory(title, position)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0, 300, 0, 400)
    frame.Position = position
    frame.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    frame.Parent = screenGui

    local titleLabel = Instance.new("TextLabel")
    titleLabel.Size = UDim2.new(1, 0, 0, 50)
    titleLabel.Text = title
    titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    titleLabel.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
    titleLabel.Parent = frame

    return frame
end

local function createButton(frame, text, position)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(0, 280, 0, 50)
    button.Position = position
    button.Text = text
    button.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
    button.TextColor3 = Color3.fromRGB(255, 255, 255)
    button.Parent = frame
    return button
end

local function createSlider(frame, text, position, minValue, maxValue)
    local sliderFrame = Instance.new("Frame")
    sliderFrame.Size = UDim2.new(0, 280, 0, 50)
    sliderFrame.Position = position
    sliderFrame.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
    sliderFrame.Parent = frame

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0, 200, 0, 50)
    label.Text = text .. ": " .. minValue
    label.BackgroundTransparency = 1
    label.Parent = sliderFrame

    local slideButton = Instance.new("TextButton")
    slideButton.Size = UDim2.new(1, 0, 0, 10)
    slideButton.Position = UDim2.new(0, 0, 0, 20)
    slideButton.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
    slideButton.Parent = sliderFrame

    return label, slideButton
end

-- Create Catching Category
local catchingFrame = createCategory("Catching", UDim2.new(0, 50, 0, 50))

-- Magnet Power Slider
local magnetPowerLabel, magnetPowerSlider = createSlider(catchingFrame, "Magnet Power", UDim2.new(0, 10, 0, 60), 5, 100)

-- Visualize Magnet Button
local visualizeMagnetButton = createButton(catchingFrame, "Visualize Magnet", UDim2.new(0, 10, 0, 120))

-- Create Player Category
local playerFrame = createCategory("Player", UDim2.new(0, 400, 0, 50))

-- Speed Slider
local speedLabel, speedSlider = createSlider(playerFrame, "Player Speed", UDim2.new(0, 10, 0, 60), 16, 100)

-- Attach functionalities to Speed Slider
speedSlider.MouseButton1Up:Connect(function()
    local humanoid = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
    if humanoid then
        -- Retrieve the speed from the label text and set it
        local speedValue = tonumber(speedLabel.Text:match("%d+")) or 16
        humanoid.WalkSpeed = speedValue
    end
end)

-- Attach functionality to Visualize Magnet Button
visualizeMagnetButton.MouseButton1Click:Connect(function()
    local powerValue = tonumber(magnetPowerLabel.Text:match("%d+")) or 5
    print("Visualizing Magnet with Power: " .. powerValue)
    -- Place the logic here to visualize the magnet effect within the game
    -- E.g. Create a visual representation of a magnet in the game world
end)

print("Matrix GUI Created!")
