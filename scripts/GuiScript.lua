-- ============================================
-- GUI SCRIPT - Die Oberläche (UI)
-- ============================================
-- Speicherort in Roblox: StarterGui
-- ============================================

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- ============================================
-- TEIL 1: HAUPTSCREEN ERSTELLEN
-- ============================================

-- Das ist der Hintergrund
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "SwimSimulatorGui"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

-- Hintergrund (dunkler Farbton)
local background = Instance.new("Frame")
background.Name = "Background"
background.Size = UDim2.new(1, 0, 1, 0)
background.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
background.BorderSizePixel = 0
background.Parent = screenGui

-- ============================================
-- TEIL 2: GELD ANZEIGE (oben links)
-- ============================================

local moneyLabel = Instance.new("TextLabel")
moneyLabel.Name = "MoneyLabel"
moneyLabel.Size = UDim2.new(0, 400, 0, 100)
moneyLabel.Position = UDim2.new(0.05, 0, 0.05, 0) -- Oben links
moneyLabel.BackgroundColor3 = Color3.fromRGB(0, 150, 0) -- Grün
moneyLabel.TextColor3 = Color3.fromRGB(255, 255, 255) -- Weiß
moneyLabel.TextSize = 48
moneyLabel.Font = Enum.Font.GothamBold
moneyLabel.Text = "$0"
moneyLabel.Parent = screenGui

-- ============================================
-- TEIL 3: SPEED ANZEIGE (oben rechts)
-- ============================================

local speedLabel = Instance.new("TextLabel")
speedLabel.Name = "SpeedLabel"
speedLabel.Size = UDim2.new(0, 400, 0, 100)
speedLabel.Position = UDim2.new(0.6, 0, 0.05, 0) -- Oben rechts
speedLabel.BackgroundColor3 = Color3.fromRGB(0, 100, 200) -- Blau
speedLabel.TextColor3 = Color3.fromRGB(255, 255, 255) -- Weiß
speedLabel.TextSize = 48
speedLabel.Font = Enum.Font.GothamBold
speedLabel.Text = "Speed: 1.0x"
speedLabel.Parent = screenGui

-- ============================================
-- TEIL 4: SHOP BEREICH (unten)
-- ============================================

local shopFrame = Instance.new("Frame")
shopFrame.Name = "ShopFrame"
shopFrame.Size = UDim2.new(1, 0, 0, 300)
shopFrame.Position = UDim2.new(0, 0, 0.85, 0) -- Unten
shopFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
shopFrame.BorderSizePixel = 0
shopFrame.Parent = screenGui

-- Shop Titel
local shopTitle = Instance.new("TextLabel")
shopTitle.Name = "ShopTitle"
shopTitle.Size = UDim2.new(1, 0, 0, 40)
shopTitle.BackgroundTransparency = 1
shopTitle.TextColor3 = Color3.fromRGB(255, 200, 0) -- Gold
shopTitle.TextSize = 32
shopTitle.Font = Enum.Font.GothamBold
shopTitle.Text = "🏊 SHOP - Schwimmanzüge"
shopTitle.Parent = shopFrame

-- ============================================
-- TEIL 5: SHOP BUTTONS ERSTELLEN
-- ============================================

-- Lade die Shop-Daten
local shopModule = require(ReplicatedStorage:WaitForChild("ShopScript"))
local allSuits = shopModule.getAllSuits()

local buttonSize = 150
local startX = 0.05
local spacing = 0.18

for index, suit in pairs(allSuits) do
	-- Button erstellen
	local button = Instance.new("TextButton")
	button.Name = "SuitButton_" .. suit.id
	button.Size = UDim2.new(0, buttonSize, 0, 120)
	button.Position = UDim2.new(startX + (index - 1) * spacing, 0, 0.35, 0)
	button.BackgroundColor3 = Color3.fromRGB(100, 100, 120)
	button.TextColor3 = Color3.fromRGB(255, 255, 255)
	button.TextSize = 16
	button.Font = Enum.Font.Gotham
	button.Text = suit.name .. "\n$" .. suit.price .. "\nx" .. suit.speedMultiplier
	button.Parent = shopFrame
	
	-- Was passiert wenn man klickt
	button.MouseButton1Click:Connect(function()
		print("Versuch zu kaufen: " .. suit.name)
		-- Hier kommt später die Kauf-Logik
	end)
end

-- ============================================
-- TEIL 6: DATEN AKTUALISIEREN
-- ============================================

-- Warte bis die Spieler-Daten geladen sind
local playerFolder = workspace:WaitForChild("PlayerData_" .. player.UserId)
local moneyValue = playerFolder:WaitForChild("Money")
local speedValue = playerFolder:WaitForChild("Speed")

-- UPDATE: Wenn Geld sich ändert
moneyValue.Changed:Connect(function(newMoney)
	moneyLabel.Text = "$" .. math.floor(newMoney)
end)

-- UPDATE: Wenn Speed sich ändert
speedValue.Changed:Connect(function(newSpeed)
	speedLabel.Text = "Speed: " .. string.format("%.1f", newSpeed) .. "x"
end)

-- Initial anzeigen
moneyLabel.Text = "$" .. math.floor(moneyValue.Value)
speedLabel.Text = "Speed: " .. string.format("%.1f", speedValue.Value) .. "x"

print("GUI erfolgreich erstellt!")
