# 🧪 old_combineItem  

A lightweight script that allows players to **combine two items directly inside their inventory**.  
Perfect for crafting small immersive features such as rolling cigarettes, mixing ingredients, or assembling tools.  

---

## 🎥 Preview  

[![Watch the preview](https://files.catbox.moe/ij8k32.png)](https://files.catbox.moe/uitdkk.mp4)   
 

---

## ⚙️ Features  

- Drag an item onto another to combine them.  
- Fully configurable recipes in `shared/config.lua`.  
- Progress bar with animation (using `ox_lib`).  
- Automatic consumption of ingredients & item reward.  
- Clean server-client separation (safe checks included).  

---

## 📂 Configuration  

Recipes are defined in `shared/config.lua`.  
You can add as many as you want:  

```lua
Config.Combinations = {
    ["tobacco"] = {
        needs = "paper",
        result = {
            { name = "cigarette", amount = 1 },
        },
        parameters = {
            message = "Rolling a cigarette...",
            duration = 6000, -- milliseconds
        }
    },

    ["water"] = {
        needs = "flour",
        result = {
            { name = "dough", amount = 1 },
        },
        parameters = {
            message = "Preparing dough...",
            duration = 8000,
        }
    },
}
```

---

## 📦 Dependencies  

This resource requires:  
- [ox_inventory](https://overextended.dev/ox_inventory)  
- [ox_lib](https://overextended.dev/ox_lib)  

Both must be installed and started **before** `old_combineItem`.  

---

## 🔧 Installation  

1. Download or clone this repository into your `resources` folder.  
2. Ensure `ox_inventory` and `ox_lib` are installed correctly.  
3. Add the following to your `server.cfg`:  

```
ensure ox_lib
ensure ox_inventory
ensure old_combineItem
```

4. Configure your custom recipes in `shared/config.lua`.  

---

## 🎭 Example RP  

💨 Rolling a cigarette:  
- A player drags **tobacco** onto **paper**.  
- The animation plays with a progress bar.  
- After completion, the player receives a **cigarette** in their inventory.  
