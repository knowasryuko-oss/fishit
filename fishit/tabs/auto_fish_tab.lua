local AutoFishTabModule = {}

function AutoFishTabModule.setup(tab, AutoFish, Ui)
    local AutoFishSection = tab:Section({
        Title = "Fishing Automation",
        Icon = "fish"
    })

    AutoFishSection:Toggle({
        Title = "Blatant Auto Fish",
        Content = "Sangat cepat, sangat beresiko",
        Callback = function(value)
            AutoFish.Config.BlatantMode = value
            if value then
                AutoFish.StartBlatant()
                Ui:NotifySuccess("Blatant", "Blatant Auto Fish ON")
            else
                AutoFish.StopBlatant()
                Ui:NotifyWarning("Blatant", "Blatant Auto Fish OFF")
            end
        end
    })

    -- Tambah toggle / input lain: AutoFishV2, Perfect Cast, Auto Sell, Auto Favorite, dst.
end

return AutoFishTabModule