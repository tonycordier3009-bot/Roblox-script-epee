# 📖 Guide d'Installation - Roblox Script Épée

Suivez ces étapes pour installer le système d'épée dans votre jeu Roblox.

## 🎮 Prérequis

- Roblox Studio installé
- Un jeu Roblox créé ou ouvert dans Roblox Studio
- Connaissance de base de Roblox Studio

---

## 📝 Étape 1 : Installer les Scripts Serveur

### 1.1 Ouvrez Roblox Studio
- Lancez votre jeu dans Roblox Studio
- Allez dans l'onglet **Explorer** (à droite)

### 1.2 Ajoutez les scripts serveur

1. **Faites un clic droit** sur `ServerScriptService` dans l'Explorer
2. Sélectionnez **"Insert Object"** → **"Script"**
3. Nommez-le `PlayerHealthSystem`
4. **Copiez-collez** le contenu du fichier `ServerScripts/PlayerHealthSystem.lua` dans ce script
5. **Répétez** pour `SwordDamageHandler` avec le contenu de `ServerScripts/SwordDamageHandler.lua`

---

## 📝 Étape 2 : Installer les Scripts Client (LocalScripts)

### 2.1 Créez un LocalScript pour chaque joueur

1. Allez dans **StarterPlayer** (dans l'Explorer)
2. Ouvrez **StarterCharacterScripts**
3. **Faites un clic droit** → **"Insert Object"** → **"LocalScript"**
4. Nommez-le `SwordEquip`
5. **Copiez-collez** le contenu du fichier `LocalScripts/SwordEquip.lua`

---

## ✅ Étape 3 : Testez le Système

### 3.1 Démarrage du test

1. Appuyez sur **"Play"** pour tester votre jeu
2. Vous devriez avoir l'épée automatiquement équipée

### 3.2 Contrôles

| Action | Contrôle |
|--------|----------|
| **Attaquer** | Click gauche (souris) ou toucher l'écran (mobile) |
| **Équiper/Déséquiper** | Appuyez sur **E** (optionnel) |
| **Voir la santé** | Regardez la console de débogage |

---

## 🎯 Paramètres Configurables

Si vous voulez modifier les paramètres (dégâts, cooldown, etc.) :

### Dans `ServerScripts/SwordDamageHandler.lua` :
```lua
local SWORD_DAMAGE = 50      -- Dégâts par coup
local HITBOX_SIZE = 20       -- Rayon de la hitbox
local COOLDOWN = 3           -- Secondes entre les coups
```

### Dans `ServerScripts/PlayerHealthSystem.lua` :
```lua
local INITIAL_HEALTH = 100   -- Santé initiale des joueurs
```

### Dans `LocalScripts/SwordEquip.lua` :
```lua
local SWORD_MODEL_SIZE = Vector3.new(1, 5, 0.5)  -- Taille de l'épée
```

---

## 🐛 Dépannage

### Le script ne fonctionne pas
- ✅ Vérifiez que les scripts sont dans les bons dossiers
- ✅ Vérifiez que vous n'avez pas de fautes de copie-collage
- ✅ Ouvrez la **Console de Débogage** (Ctrl + Shift + C) pour voir les erreurs

### L'épée n'apparaît pas
- ✅ Vérifiez que le LocalScript est dans `StarterCharacterScripts`
- ✅ Redémarrez le jeu

### Les dégâts ne s'appliquent pas
- ✅ Vérifiez que `SwordDamageHandler` est actif
- ✅ Regardez la console pour voir les messages

---

## 📚 Structure Finale

Votre jeu devrait ressembler à ceci :

```
ServerScriptService
├── PlayerHealthSystem (Script)
└── SwordDamageHandler (Script)

StarterPlayer
└── StarterCharacterScripts
    └── SwordEquip (LocalScript)
```

---

## 🚀 Prochaines Étapes

1. **Améliorez l'épée** : Ajoutez des animations
2. **Créez des ennemis** : Placez des NPCs
3. **Ajoutez des sons** : Sons d'attaque et d'impact
4. **Améliorez le UI** : Affichage de la santé des joueurs

---

## ❓ Questions ?

Si vous avez des questions, consultez la documentation de Roblox Lua :
- [Roblox Developer Hub](https://developer.roblox.com/)
- [Roblox Lua Documentation](https://developer.roblox.com/en-us/api-reference/)

Bon développement ! 🎮✨