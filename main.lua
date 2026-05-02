-- Services
local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")

-- Variables
local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local rootPart = character:WaitForChild("HumanoidRootPart")

-- Settings
local FLING_FORCE = 450 -- Launches you ~500 studs high
local ACTIVATION_KEY = Enum.KeyCode.P
local COOLDOWN_TIME = 2

local db = false

-- Create the UI
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "FlingGui"
screenGui.ResetOnSpawn = false
screenGui.Parent = player:WaitForChild("PlayerGui")

local flingButton = Instance.new("TextButton")
flingButton.Name = "FlingButton"
flingButton.Size = UDim2.new(0, 100, 0, 100)
flingButton.Position = UDim2.new(0.8, 0, 0.5, 0) -- Right side of screen
flingButton.BackgroundColor3 = Color3.fromRGB(255, 85, 0)
flingButton.Text = "FLING!"
flingButton.TextColor3 = Color3.fromRGB(255, 255, 255)
flingButton.Font = Enum.Font.LuckiestGuy
flingButton.TextSize = 25
flingButton.Parent = screenGui

-- Make the button round
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0.5, 0)
corner.Parent = flingButton

-- The Fling Function
local function doFling()
	if db or not rootPart then return end
	db = true
	
	-- Visual feedback
	flingButton.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
	flingButton.Text = "..."
	
	-- Physics Launch
	rootPart.AssemblyLinearVelocity = Vector3.new(
		rootPart.AssemblyLinearVelocity.X,
		FLING_FORCE,
		rootPart.AssemblyLinearVelocity.Z
	)
	
	task.wait(COOLDOWN_TIME)
	
	-- Reset feedback
	flingButton.BackgroundColor3 = Color3.fromRGB(255, 85, 0)
	flingButton.Text = "FLING!"
	db = false
end

-- PC Input (Key: P)
UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if not gameProcessed and input.KeyCode == ACTIVATION_KEY then
		doFling()
	end
end)

-- Mobile Input (Button Tap)
flingButton.MouseButton1Click:Connect(doFling)
