local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local function hasKnife(player)
	-- Revisar Backpack
	if player:FindFirstChild("Backpack") and player.Backpack:FindFirstChild("Gun") then
		return true
	end
	
	-- Revisar Character
	if player.Character and player.Character:FindFirstChild("Gun") then
		return true
	end
	
	return false
end

local function teleportToKnifePlayer()
	local myCharacter = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
	local myRoot = myCharacter:WaitForChild("HumanoidRootPart")
	
	for _, player in pairs(Players:GetPlayers()) do
		if player ~= LocalPlayer and hasKnife(player) then
			
			if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
				
				local targetRoot = player.Character.HumanoidRootPart
				
				-- Teleport 3 studs detrás del jugador
				myRoot.CFrame = targetRoot.CFrame * CFrame.new(0, 1, 0)
				
				print("Teleportado a:", player.Name)
				return
			end
		end
	end
	
	warn("Nadie es Sheriff")
end

teleportToKnifePlayer()
