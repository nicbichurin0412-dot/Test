local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

local gui = Instance.new("ScreenGui")
gui.Name = "RushIndicator"
gui.ResetOnSpawn = false
gui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 120, 0, 40)
frame.Position = UDim2.new(0.5, -60, 0.8, 0)
frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
frame.BorderSizePixel = 0
frame.Parent = gui

local label = Instance.new("TextLabel")
label.Size = UDim1.new(1, 0, 1, 0)
label.BackgroundTransparency = 1
label.TextColor3 = Color3.fromRGB(255, 255, 255)
label.Font = Enum.Font.SourceSansBold
label.TextSize = 18
label.Text = "РАШ: -- м"
label.Parent = frame

local function getNearestEnemyDistance()
	local char = LocalPlayer.Character
	if not char then return nil end
	local root = char:FindFirstChild("HumanoidRootPart")
	if not root then return nil end

	local minDist = math.huge
	for _, player in ipairs(Players:GetPlayers()) do
		if player == LocalPlayer then continue end
		local pChar = player.Character
		if not pChar then continue end
		local pRoot = pChar:FindFirstChild("HumanoidRootPart")
		if not pRoot then continue end
		local dist = (root.Position - pRoot.Position).Magnitude
		if dist < minDist then
			minDist = dist
		end
	end
	return minDist < math.huge and minDist or nil
end

RunService.Heartbeat:Connect(function()
	local dist = getNearestEnemyDistance()
	if dist then
		label.Text = string.format("РАШ: %.1f м", dist)
		-- Логика цветов: чем ближе — тем «горячее» сигнал
		if dist <= 15 then
			frame.BackgroundColor3
