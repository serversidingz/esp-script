local function onCharacterAdded(character)
    local head = character:WaitForChild("Head", 5)
    local hrp = character:WaitForChild("HumanoidRootPart", 5)
    if not head or not hrp then return end

    -- create esp if it only exists which is legit GENIUS. (thought i would add it here lol)
    if head:FindFirstChild("ESP") then return end

    local billboard = Instance.new("BillboardGui")
    billboard.Name = "ESP"
    billboard.Adornee = head
    billboard.Size = UDim2.new(0, 100, 0, 50)
    billboard.StudsOffset = Vector3.new(0, 2.5, 0)
    billboard.AlwaysOnTop = true

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.TextScaled = true
    label.Font = Enum.Font.SourceSansBold
    label.TextColor3 = Color3.fromRGB(255, 255, 0)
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


--made by greedy (imsogre3dy)
