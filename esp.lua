
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local localPlayer = Players.LocalPlayer

local function createESP(player)
	if player == localPlayer then return end

	local function onCharacterAdded(character)
		local head = character:WaitForChild("Head", 5)
		local hrp = character:WaitForChild("HumanoidRootPart", 5)
		if not head or not hrp then return end

		local billboard = Instance.new("BillboardGui")
		billboard.Name = "ESP"
		billboard.Adornee = head
		billboard.Size = UDim2.fromScale(4, 1)
		billboard.StudsOffset = Vector3.new(0, 2.5, 0)
		billboard.AlwaysOnTop = true

		local label = Instance.new("TextLabel")
		label.Size = UDim2.fromScale(12, 12)
		label.BackgroundTransparency = 1
		label.TextScaled = true
		label.Font = Enum.Font.SourceSansBold
		label.TextColor3 = Color3.new(1, 1, 1)
		label.TextStrokeTransparency = 0
		label.Parent = billboard

		billboard.Parent = head

		
		local connection
		connection = RunService.RenderStepped:Connect(function()
			if not localPlayer.Character
				or not localPlayer.Character:FindFirstChild("HumanoidRootPart")
				or not hrp.Parent then
				if connection then connection:Disconnect() end
				return
			end

			local distance = (localPlayer.Character.HumanoidRootPart.Position - hrp.Position).Magnitude
			label.Text = string.format("%s\n%.0f studs", player.Name, distance)
		end)
	end

	if player.Character then
		task.spawn(onCharacterAdded, player.Character)
	end

	player.CharacterAdded:Connect(onCharacterAdded)
end

-- existing players
for _, player in ipairs(Players:GetPlayers()) do
	createESP(player)
end

-- new players which is genius
Players.PlayerAdded:Connect(createESP)
