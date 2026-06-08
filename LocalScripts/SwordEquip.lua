--[[
    SwordEquip.lua
    Script Local (Client) - Gère l'équipement de l'épée
    À placer dans StarterPlayer > StarterCharacterScripts
]]

local character = script.Parent
local player = game.Players:GetPlayerFromCharacter(character)
local humanoid = character:WaitForChild("Humanoid")
local humanoidRootPart = character:WaitForChild("HumanoidRootPart")

local SWORD_MODEL_SIZE = Vector3.new(1, 5, 0.5) -- Taille de l'épée
local SWORD_DAMAGE = 50
local COOLDOWN = 3
local HITBOX_SIZE = 20

-- Variables pour tracker l'état
local isEquipped = false
local lastAttackTime = 0
local sword = nil

-- Créer l'épée
local function createSword()
    if sword then return sword end
    
    -- Créer une épée simple (un Part)
    sword = Instance.new("Part")
    sword.Name = "Sword"
    sword.Shape = Enum.PartType.Block
    sword.Material = Enum.Material.Metal
    sword.Color = Color3.fromRGB(192, 192, 192) -- Couleur gris métallique
    sword.Size = SWORD_MODEL_SIZE
    sword.CanCollide = false
    sword.CFrame = humanoidRootPart.CFrame + humanoidRootPart.CFrame.LookVector * 5
    
    -- Créer une poignée (handle)
    local handle = Instance.new("Part")
    handle.Name = "Handle"
    handle.Shape = Enum.PartType.Cylinder
    handle.Material = Enum.Material.Wood
    handle.Color = Color3.fromRGB(139, 69, 19) -- Couleur marron
    handle.Size = Vector3.new(0.5, 0.5, 0.5)
    handle.Parent = sword
    handle.CFrame = sword.CFrame + sword.CFrame.UpVector * -2.5
    
    -- Ajouter une hitbox (détection de collision)
    local hitbox = Instance.new("Part")
    hitbox.Name = "Hitbox"
    hitbox.Shape = Enum.PartType.Ball
    hitbox.Size = Vector3.new(HITBOX_SIZE, HITBOX_SIZE, HITBOX_SIZE)
    hitbox.CanCollide = false
    hitbox.Transparency = 1 -- Invisible
    hitbox.Parent = sword
    
    sword.Parent = character
    
    print("✅ Épée créée!")
    return sword
end

-- Équiper l'épée
local function equipSword()
    if isEquipped then return end
    
    sword = createSword()
    isEquipped = true
    
    -- Créer une soudure pour attacher l'épée à la main
    local weld = Instance.new("WeldConstraint")
    weld.Part0 = humanoidRootPart
    weld.Part1 = sword
    weld.Parent = sword
    
    sword.Position = humanoidRootPart.Position + humanoidRootPart.CFrame.LookVector * 5
    
    print("⚔️ " .. player.Name .. " a équipé l'épée!")
end

-- Déséquiper l'épée
local function unequipSword()
    if not isEquipped then return end
    
    if sword then
        sword:Destroy()
        sword = nil
    end
    
    isEquipped = false
    print("📦 " .. player.Name .. " a déséquipé l'épée!")
end

-- Attaquer avec l'épée
local function attackWithSword()
    if not isEquipped then return end
    
    -- Vérifier le cooldown
    local currentTime = tick()
    if currentTime - lastAttackTime < COOLDOWN then
        return
    end
    
    lastAttackTime = currentTime
    
    -- Envoyer l'événement au serveur
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local swordAttackEvent = ReplicatedStorage:WaitForChild("SwordAttack")
    swordAttackEvent:FireServer(sword.Position)
    
    print("⚡ Attaque lancée!")
end

-- Gestion des clics (souris et mobile)
local UserInputService = game:GetService("UserInputService")
local mouse = player:GetMouse()

-- Click gauche souris
mouse.Button1Down:Connect(function()
    if isEquipped then
        attackWithSword()
    end
end)

-- Touch mobile (écran tactile)
UserInputService.TouchBegan:Connect(function(input, gameProcessed)
    if not gameProcessed then
        if isEquipped then
            attackWithSword()
        end
    end
end)

-- Raccourcis clavier pour équiper/déséquiper (optionnel)
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    
    if input.KeyCode == Enum.KeyCode.E then
        if isEquipped then
            unequipSword()
        else
            equipSword()
        end
    end
end)

-- Équiper l'épée au spawn
equipSword()

-- Nettoyer quand le personnage meurt
humanoid.Died:Connect(function()
    unequipSword()
end)

print("✅ Script d'équipement de l'épée chargé!")