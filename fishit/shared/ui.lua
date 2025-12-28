local Ui = {}

local WindUI = loadstring(game:HttpGet(
    "https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"
))()
Ui.WindUI = WindUI

function Ui:NotifySuccess(title, message, duration)
    self.WindUI:Notify({
        Title   = title,
        Content = message,
        Duration= duration or 3,
        Icon    = "circle-check"
    })
end

-- dst: NotifyError, NotifyInfo, NotifyWarning sama seperti sebelumnya

return Ui