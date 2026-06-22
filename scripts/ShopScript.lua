-- ============================================
-- SHOP SCRIPT - Schwimmanzüge und Upgrades
-- ============================================
-- Speicherort in Roblox: ReplicatedStorage
-- ============================================

-- ALLE SCHWIMMANZÜGE mit ihren Stats
local SWIMMING_SUITS = {
	{
		id = 1,
		name = "Basic Swimsuit",
		description = "Der Standard Schwimmanzug",
		price = 0, -- Kostenlos, Start-Item
		speedMultiplier = 1.0
	},
	{
		id = 2,
		name = "Speed Swimmer",
		description = "Schneller schwimmen!",
		price = 100,
		speedMultiplier = 1.5
	},
	{
		id = 3,
		name = "Pro Suit",
		description = "Für Profis",
		price = 500,
		speedMultiplier = 2.0
	},
	{
		id = 4,
		name = "Legendary Suit",
		description = "Die beste Speed!",
		price = 2000,
		speedMultiplier = 3.5
	},
	{
		id = 5,
		name = "Gold Suit",
		description = "Goldener Traum",
		price = 5000,
		speedMultiplier = 5.0
	}
}

-- ============================================
-- FUNKTION: Prüfe ob Spieler sich Suit leisten kann
-- ============================================
local function canAfford(playerMoney, suitPrice)
	return playerMoney >= suitPrice
end

-- ============================================
-- FUNKTION: Kaufe einen Schwimmanzug
-- ============================================
local function buySuit(playerMoney, suitID)
	-- Finde den Anzug
	local suit = nil
	for _, s in pairs(SWIMMING_SUITS) do
		if s.id == suitID then
			suit = s
			break
		end
	end
	
	-- Wenn Anzug nicht existiert
	if not suit then
		return {
			success = false,
			message = "Anzug nicht gefunden!"
		}
	end
	
	-- Wenn nicht genug Geld
	if not canAfford(playerMoney, suit.price) then
		return {
			success = false,
			message = "Nicht genug Geld! Du brauchst $" .. suit.price
		}
	end
	
	-- KAUF ERFOLGREICH!
	return {
		success = true,
		message = "Du hast " .. suit.name .. " gekauft!",
		newMoney = playerMoney - suit.price,
		newSpeedMultiplier = suit.speedMultiplier
	}
end

-- ============================================
-- FUNKTION: Gebe alle Anzüge zurück
-- ============================================
local function getAllSuits()
	return SWIMMING_SUITS
end

-- ============================================
-- FUNKTION: Finde einen Anzug per ID
-- ============================================
local function getSuitByID(suitID)
	for _, suit in pairs(SWIMMING_SUITS) do
		if suit.id == suitID then
			return suit
		end
	end
	return nil
end

-- ============================================
-- EXPORTIERE FUNKTIONEN
-- ============================================
-- Das ist wichtig! So können andere Scripts diese Funktionen nutzen

local ShopModule = {}

ShopModule.getAllSuits = getAllSuits
ShopModule.getSuitByID = getSuitByID
ShopModule.buySuit = buySuit
ShopModule.canAfford = canAfford

return ShopModule