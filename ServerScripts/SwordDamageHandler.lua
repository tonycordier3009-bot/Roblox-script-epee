--[[
    SwordDamageHandler.lua
    Script Server - Traite les événements de dégâts de l'épée
    À placer dans ServerScriptService
]]

local SWORD_DAMAGE = 50
local HITBOX_SIZE = 20
local COOLDOWN = 3

-- Table pour tracker les joueurs qui ont déjà été frappés dans cette attaque
local hitPlayers = {}

-- Événement reçu du client pour attaquer
local RemoteEvent = Instance.new("RemoteEvent")
RemoteEvent.Name = "SwordAttack"
RemoteEvent.Parent = game:GetService("ReplicatedStorage")

-- Quand le client envoie une attaque
RemoteEvent.OnServerEvent:Connect(function(player, swordPosition)
    local character = player.Character
    if not character then return end
    
    -- Vérifier que le joueur a une épée équipée
    local sword = character:FindFirstChild("Sword")
    if not sword then
        print(player.Name .. " a essayé d'attaquer sans épée!")
        return
    end
    
    print(player.Name .. " attaque avec l'épée!")
    
    -- Trouver tous les joueurs à proximité
    local Players = game:GetService("Players")
    local hitPlayers = {} -- Réinitialiser pour cette attaque
    
    for _, otherPlayer in pairs(Players:GetPlayers()) do
        if otherPlayer ~= player and otherPlayer.Character then
            local otherCharacter = otherPlayer.Character
            local otherHumanoidRootPart = otherCharacter:FindFirstChild("HumanoidRootPart")
            
            if otherHumanoidRootPart then
                -- Calculer la distance entre l'épée et le joueur
                local distance = (sword.Position - otherHumanoidRootPart.Position).Magnitude
                
                -- Si le joueur est dans le hitbox et pas encore frappé
                if distance <= HITBOX_SIZE and not hitPlayers[otherPlayer] then
                    hitPlayers[otherPlayer] = true
                    
                    -- Infliger les dégâts
                    _G.DamagePlayer(otherCharacter, SWORD_DAMAGE)
                    print(player.Name .. " a touché " .. otherPlayer.Name .. " pour " .. SWORD_DAMAGE .. " dégâts!")
                end
            end
        end
    end
end)

print("✅ Système de dégâts de l'épée chargé!")