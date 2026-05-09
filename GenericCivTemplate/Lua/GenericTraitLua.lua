print("GenericTraitLua loaded")

-- Toggle this to true while testing, then false for release.
local bDebug = true

local iCiv = GameInfoTypes.CIVILIZATION_GENERIC
local iDummyBuilding = GameInfoTypes.BUILDING_DUMMY_GENERIC_TRAIT

local function DebugPrint(...)
	if bDebug then
		print("GenericTraitLua:", ...)
	end
end

local function IsGenericPlayer(playerID)
	local pPlayer = Players[playerID]
	return pPlayer
		and pPlayer:IsAlive()
		and pPlayer:GetCivilizationType() == iCiv
end

-- Example trait hook: gives/removes 1 invisible dummy building in every city.
-- Replace this logic with your real Lua mechanic.
local function UpdateGenericTrait(playerID)
	if not IsGenericPlayer(playerID) then
		return
	end

	local pPlayer = Players[playerID]
	for pCity in pPlayer:Cities() do
		if iDummyBuilding then
			pCity:SetNumRealBuilding(iDummyBuilding, 1)
			DebugPrint("Applied dummy building to", pCity:GetName())
		end
	end
end

GameEvents.PlayerDoTurn.Add(function(playerID)
	UpdateGenericTrait(playerID)
end)

GameEvents.CityCaptureComplete.Add(function(oldPlayerID, bCapital, iX, iY, newPlayerID)
	UpdateGenericTrait(newPlayerID)
end)
