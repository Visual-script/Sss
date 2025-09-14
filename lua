local TeleportService = game:GetService("TeleportService")
local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local PLACE_ID = game.PlaceId

-- ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.IgnoreGuiInset = true
screenGui.ResetOnSpawn = false
screenGui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")

-- Background Frame (Rainbow Transparent)
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0.7, 0, 0.3, 0)
frame.Position = UDim2.new(0.15, 0, 0.35, 0)
frame.BackgroundColor3 = Color3.fromRGB(255, 0, 0) -- start red
frame.BackgroundTransparency = 0.4 -- ✅ keep transparent
frame.Parent = screenGui

-- Rainbow cycle effect
task.spawn(function()
	while task.wait() do
		for hue = 0, 1, 0.01 do
			frame.BackgroundColor3 = Color3.fromHSV(hue, 1, 1)
			task.wait(0.05)
		end
	end
end)

-- Tab Label
local tabLabel = Instance.new("TextLabel")
tabLabel.Size = UDim2.new(1, 0, 1, 0)
tabLabel.BackgroundTransparency = 1
tabLabel.Text = ""
tabLabel.Font = Enum.Font.Arcade
tabLabel.TextSize = 32
tabLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
tabLabel.TextWrapped = true
tabLabel.Parent = frame

-- Tabs content
local tabs = {
    "Welcome to Zysume Spawner", 
    "Made by Zysume Spawner x Tradeable", 
    "3 min to be fill\n⚠️ Checking all dangerous data",
    "Tab 4: Find Lower Player Server"
}

-- Show tabs one by one
for _, text in ipairs(tabs) do
    tabLabel.Text = text
    wait(3)
end

-- Remove tab label for loading screen
tabLabel:Destroy()

-- Title
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0.2, 0)
title.Position = UDim2.new(0, 0, 0, 0)
title.BackgroundTransparency = 1
title.Text = "Zysume Spawner"
title.Font = Enum.Font.Arcade
title.TextSize = 40
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.Parent = frame

-- Loading text
local loadingText = Instance.new("TextLabel")
loadingText.Size = UDim2.new(1, 0, 0.2, 0)
loadingText.Position = UDim2.new(0, 0, 0.25, 0)
loadingText.BackgroundTransparency = 1
loadingText.Text = "Loading..."
loadingText.Font = Enum.Font.Arcade
loadingText.TextSize = 28
loadingText.TextColor3 = Color3.fromRGB(255, 255, 255)
loadingText.Parent = frame

-- Info text
local infoText = Instance.new("TextLabel")
infoText.Size = UDim2.new(1, 0, 0.15, 0)
infoText.Position = UDim2.new(0, 0, 0.85, 0)
infoText.BackgroundTransparency = 1
infoText.Text = "Take 3 min to Fill - checking all data"
infoText.Font = Enum.Font.Arcade
infoText.TextSize = 20
infoText.TextColor3 = Color3.fromRGB(255, 255, 255)
infoText.TextWrapped = true
infoText.Parent = frame

-- Loading Bar Background
local barBack = Instance.new("Frame")
barBack.Size = UDim2.new(0.9, 0, 0.15, 0)
barBack.Position = UDim2.new(0.05, 0, 0.6, 0)
barBack.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
barBack.BackgroundTransparency = 0.7
barBack.Parent = frame

-- Loading Bar Fill
local barFill = Instance.new("Frame")
barFill.Size = UDim2.new(0, 0, 1, 0)
barFill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
barFill.BackgroundTransparency = 0.2
barFill.Parent = barBack

-- Percent Text
local percentText = Instance.new("TextLabel")
percentText.Size = UDim2.new(1, 0, 0.2, 0)
percentText.Position = UDim2.new(0, 0, 0.45, 0)
percentText.BackgroundTransparency = 1
percentText.Text = "0%"
percentText.Font = Enum.Font.Arcade
percentText.TextSize = 30
percentText.TextColor3 = Color3.fromRGB(255, 255, 255)
percentText.Parent = frame

-- Tab 4 Button
local tab4Button = Instance.new("TextButton")
tab4Button.Size = UDim2.new(0.4, 0, 0.2, 0)
tab4Button.Position = UDim2.new(0.3, 0, 1.1, 0)
tab4Button.Text = "Tab 4: Join Low Server"
tab4Button.Font = Enum.Font.Arcade
tab4Button.TextSize = 20
tab4Button.TextColor3 = Color3.fromRGB(0, 0, 0)
tab4Button.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
tab4Button.Parent = frame

-- Find lowest server
local function findLowServer()
	local cursor = ""
	local lowestServer = nil
	local lowestCount = math.huge

	repeat
		local servers = HttpService:JSONDecode(game:HttpGet(
			"https://games.roblox.com/v1/games/"..PLACE_ID.."/servers/Public?sortOrder=Asc&limit=100&cursor="..cursor
		))

		for _, server in pairs(servers.data) do
			if server.playing < lowestCount and server.playing > 0 then
				lowestCount = server.playing
				lowestServer = server.id
			end
		end

		cursor = servers.nextPageCursor
	until not cursor

	if lowestServer then
		TeleportService:TeleportToPlaceInstance(PLACE_ID, lowestServer, Players.LocalPlayer)
	else
		warn("No server found.")
	end
end

tab4Button.MouseButton1Click:Connect(findLowServer)

-- Fill bar over 180 seconds
for i = 1, 100 do
	barFill.Size = UDim2.new(i / 100, 0, 1, 0)
	percentText.Text = i .. "%"
	wait(180 / 100)
end
