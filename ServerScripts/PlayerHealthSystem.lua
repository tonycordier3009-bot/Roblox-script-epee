--[[
    PlayerHealthSystem.lua
    Script Server - Gère la santé de tous les joueurs
    À placer dans ServerScriptService
]]

local INITIAL_HEALTH = 100

-- Fonction pour donner la santé à un joueur
local function setupPlayerHealth(player, character)
    -- Créer un dossier "Stats" dans le personnage pour stocker les données
    local stats = Instance.new("Folder")
    stats.Name = "Stats"
    stats.Parent = character
    
    -- Créer la valeur de santé
    local health = Instance.new("IntValue")
    health.Name = "Health"
    health.Value = INITIAL_HEALTH
    health.Parent = stats
    
    print(player.Name .. " a reçu " .. INITIAL_HEALTH .. " points de santé")
end

-- Quand un joueur rejoint le jeu
local Players = game:GetService("Players")

Players.PlayerAdded:Connect(function(player)
    player.CharacterAdded:Connect(function(character)
        setupPlayerHealth(player, character)
    end)
    
    -- Gérer le respawn (si le joueur meurt et respawn)
    if player.Character then
        setupPlayerHealth(player, player.Character)
    end
end)

-- Fonction pour infliger des dégâts à un joueur
function DamagePlayer(character, damageAmount)
    if not character then return end
    
    local stats = character:FindFirstChild("Stats")
    if not stats then return end
    
    local health = stats:FindFirstChild("Health")
    if not health then return end
    
    health.Value = math.max(0, health.Value - damageAmount)
    print(character.Name .. " a perdu " .. damageAmount .. " HP. Santé actuelle : " .. health.Value)
    
    -- Si la santé atteint 0, le personnage meurt
    if health.Value <= 0 then
        print(character.Name .. " est mort!")
        character:FindFirstChild("Humanoid").Health = 0
    end
end

-- Rendre la fonction accessible depuis d'autres scripts
_G.DamagePlayer = DamagePlayer