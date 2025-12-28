local function githubRequire(path)
    local GITHUB_USER   = "knowasryuko-oss"
    local GITHUB_REPO   = "fishit"
    local GITHUB_BRANCH = "main"
    local url = ("https://raw.githubusercontent.com/%s/%s/%s/src/%s")
        :format(GITHUB_USER, GITHUB_REPO, GITHUB_BRANCH, path)

    local src = game:HttpGet(url, true)
    local fn  = loadstring(src)
    local ok, result = pcall(fn)
    if not ok then error(result) end
    return result
end

local Ui          = githubRequire("shared/ui.lua")
local Utils       = githubRequire("shared/utils.lua")
local AutoFish    = githubRequire("/functions/auto_fish.lua")
local AutoFishTab = githubRequire("/tabs/auto_fish_tab.lua")

local WindUI = Ui.WindUI

Utils.BoostFPS()

local Window = WindUI:CreateWindow({
    Title   = "Neverm1nd | Enjoy !",
    Icon    = "fish",
    Author  = "Made With Heart",
    Folder  = "fishit",
    Size    = UDim2.fromOffset(500, 350),
    Theme   = "Indigo",
    KeySystem = false
})

Window:SetToggleKey(Enum.KeyCode.G)
WindUI:SetNotificationLower(true)

local AutoFishTabUI = Window:Tab({
    Title = "Blatant Tester",
    Icon  = "fish"
})

AutoFishTab.setup(AutoFishTabUI, AutoFish, Ui)

Ui:NotifyInfo("Neverm1nd", "Made With Heart", 4)