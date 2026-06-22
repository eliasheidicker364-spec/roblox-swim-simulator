-- ============================================
-- MAIN SCRIPT - Das Herzstück des Simulators
-- ============================================
-- Speicherort in Roblox: ServerScriptService
-- ============================================

local DataStoreService = game:GetService("DataStoreService")
local Players = game:GetService("Players")

-- Erstelle einen DataStore (für Speichern/Laden)
local moneyStore = DataStoreService:GetDataStore("PlayerMoney")
local speedStore = DataStoreService:GetDataStore("PlayerSpeed")

-- ============================================
-- FUNKTION: Spieler Daten laden
-- ============================================
local function loadPlayerData(player)
	-- Versuche Geld zu laden, standard = 0
	local success, money = pcall(function()
		return moneyStore:GetAsync(player.UserId) or 0
	end)
	
	-- Versuche Speed zu laden, standard = 1
	local successSpeed, speed = pcall(function()
		return speedStore:GetAsync(player.UserId) or 1
	end)
	
	if success and successSpeed then
		print(player.Name .. " hat geladen: $" .. money .. " und Speed: " .. speed)
		return money, speed
	else
		print("Fehler beim Laden von " .. player.Name)
		return 0, 1
	end
end

-- ============================================
-- FUNKTION: Spieler Daten speichern
-- ============================================
local function savePlayerData(player, money, speed)
	local success = pcall(function()
		moneyStore:SetAsync(player.UserId, money)
		speedStore:SetAsync(player.UserId, speed)
	end)
	
	if success then
		print(player.Name .. " hat gespeichert!")
	else
		print("Fehler beim Speichern von " .. player.Name)
	end
end

-- ============================================
-- FUNKTION: Geld pro Sekunde verdienen
-- ============================================
local function moneyPerSecond(player, currentMoney, currentSpeed)
	-- Pro Sekunde: $1 × Speed Multiplikator
	local moneyEarned = 1 * currentSpeed
	return currentMoney + moneyEarned
end

-- ============================================
-- WENN SPIELER JOINNT
-- ============================================
Players.PlayerAdded:Connect(function(player)
	print(player.Name .. " hat das Spiel betreten!")
	
	-- Erstelle Folder für diesen Spieler
	local playerFolder = Instance.new("Folder")
	playerFolder.Name = "PlayerData_" .. player.UserId
	playerFolder.Parent = workspace
	
	-- Lade Daten
	local money, speed = loadPlayerData(player)
	
	-- Speichere in Folder (zum anzeigen in GUI)
	local moneyValue = Instance.new("IntValue")
	moneyValue.Name = "Money"
	moneyValue.Value = money
	moneyValue.Parent = playerFolder
	
	local speedValue = Instance.new("NumberValue")
	speedValue.Name = "Speed"
	speedValue.Value = speed
	speedValue.Parent = playerFolder
	
	-- ============================================
	-- LOOP: Jede Sekunde Geld verdienen
	-- ============================================
	while player.Parent do
		wait(1) -- Warte 1 Sekunde
		
		-- Verdiene Geld
		moneyValue.Value = moneyPerSecond(player, moneyValue.Value, speedValue.Value)
		
		-- Speichere alle 5 Sekunden
		if math.random(1, 5) == 1 then
			savePlayerData(player, moneyValue.Value, speedValue.Value)
		end
	end
end)

-- ============================================
-- WENN SPIELER DAS SPIEL VERLÄSST
-- ============================================
Players.PlayerRemoving:Connect(function(player)
	print(player.Name .. " verlässt das Spiel!")
	
	-- Finde und speichere seine Daten
	local playerFolder = workspace:FindFirstChild("PlayerData_" .. player.UserId)
	if playerFolder then
		local money = playerFolder:FindFirstChild("Money").Value
		local speed = playerFolder:FindFirstChild("Speed").Value
		savePlayerData(player, money, speed)
		playerFolder:Destroy() -- Lösche Folder
	end
end)