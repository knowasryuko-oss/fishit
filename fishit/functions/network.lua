local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Network = {}

function Network.GetEvents()
    local net = ReplicatedStorage
        :WaitForChild("Packages")
        :WaitForChild("_Index")
        :WaitForChild("sleitnick_net@0.2.0")
        :WaitForChild("net")

    return {
        fishing  = net:WaitForChild("RE/FishingCompleted"),
        sell     = net:WaitForChild("RF/SellAllItems"),
        charge   = net:WaitForChild("RF/ChargeFishingRod"),
        minigame = net:WaitForChild("RF/RequestFishingMinigameStarted"),
        cancel   = net:WaitForChild("RF/CancelFishingInputs"),
        equip    = net:WaitForChild("RE/EquipToolFromHotbar"),
        unequip  = net:WaitForChild("RE/UnequipToolFromHotbar"),
        favorite = net:WaitForChild("RE/FavoriteItem"),
    }
end

return Network