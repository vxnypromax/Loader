local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Remove existing copy if script re-runs
local oldGui = playerGui:FindFirstChild("DraggableButtonGui")
if oldGui then
	oldGui:Destroy()
end

-- 1. Create ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "DraggableButtonGui"
screenGui.ResetOnSpawn = false
screenGui.IgnoreGuiInset = false
screenGui.DisplayOrder = 10
screenGui.Parent = playerGui

-- 2. Create TextButton
local button = Instance.new("TextButton")
button.Name = "ActionButton"
button.Size = UDim2.fromOffset(140, 56)
button.Position = UDim2.fromScale(0.5, 0.5)
button.AnchorPoint = Vector2.new(0.5, 0.5)
button.BackgroundColor3 = Color3.fromRGB(35, 39, 46)
button.TextColor3 = Color3.fromRGB(255, 255, 255)
button.Font = Enum.Font.GothamBold
button.TextSize = 18
button.Text = "Click Me"
button.Active = true
button.AutoButtonColor = true
button.Parent = screenGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = button

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(70, 78, 92)
stroke.Thickness = 1.5
stroke.Parent = button

-- 3. Add UIDragDetector for PC + Mobile dragging
local dragDetector = Instance.new("UIDragDetector")
dragDetector.DragStyle = Enum.UIDragDetectorDragStyle.TranslatePlane
dragDetector.ResponseStyle = Enum.UIDragDetectorResponseStyle.Offset
dragDetector.Parent = button

-- 4. Reliable Click vs. Drag Detection
local CLICK_MAX_DISTANCE = 12 -- Pixels of movement allowed to still count as a click/tap
local downPosition: Vector2?

button.InputBegan:Connect(function(input: InputObject)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		downPosition = Vector2.new(input.Position.X, input.Position.Y)
	end
end)

UserInputService.InputEnded:Connect(function(input: InputObject)
	if not downPosition then
		return
	end

	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		local endPosition = Vector2.new(input.Position.X, input.Position.Y)
		local distance = (endPosition - downPosition).Magnitude
		downPosition = nil

		if distance <= CLICK_MAX_DISTANCE then
			local StarterGui = game:GetService("StarterGui")

StarterGui:SetCore("SendNotification", {
	Title = "Notification",
	Text = "Hello from your Roblox script!",
	Duration = 5, -- Seconds before it disappears
})
		end
	end
end)
