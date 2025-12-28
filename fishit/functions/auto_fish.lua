local AutoFish = {}

-- pakai raw GitHub require sederhana untuk modul di folder yang sama
local function githubRequireLocal(path)
    local GITHUB_USER   = "ziaandev"
    local GITHUB_REPO   = "ZiaanHub-FishIt"
    local GITHUB_BRANCH = "main"
    local url = ("https://raw.githubusercontent.com/%s/%s/%s/src/%s")
        :format(GITHUB_USER, GITHUB_REPO, GITHUB_BRANCH, path)

    local src = game:HttpGet(url, true)
    local fn  = loadstring(src)
    local ok, result = pcall(fn)
    if not ok then error(result) end
    return result
end

local Network = githubRequireLocal("game1/functions/network.lua")
local Events = Network.GetEvents()

AutoFish.Config = {
    BlatantMode = false,
    FishDelay   = 1.5,
    CatchDelay  = 0.5,
}

local fishingActive = false
local isFishing = false

local function blatantFishingLoop()
    while fishingActive && AutoFish.Config.BlatantMode do
        if not isFishing then
            isFishing = true

            pcall(function()
                Events.equip:FireServer(1)
                task.wait(0.01)

                task.spawn(function()
                    local t = workspace:GetServerTimeNow()
                    Events.charge:InvokeServer(t)
                    task.wait(0.01)
                    local x = 1.2854545 + (math.random(-200, 200) / 1e6)
                    local y = 1 + (math.random(-200, 200) / 1e6)
                    Events.minigame:InvokeServer(x, y)
                end)

                task.wait(0.03)

                task.spawn(function()
                    local t = workspace:GetServerTimeNow()
                    Events.charge:InvokeServer(t)
                    task.wait(0.01)
                    local x = 1.2854545 + (math.random(-200, 200) / 1e6)
                    local y = 1 + (math.random(-200, 200) / 1e6)
                    Events.minigame:InvokeServer(x, y)
                end)
            end)

            task.wait(AutoFish.Config.FishDelay)

            task.spawn(function()
                for i = 1, 8 do
                    pcall(function()
                        Events.fishing:FireServer()
                    end)
                    task.wait(0.01)
                end
            end)

            task.wait(AutoFish.Config.CatchDelay)
            isFishing = false
        else
            task.wait(0.005)
        end
    end
end

function AutoFish.StartBlatant()
    if fishingActive then return end
    fishingActive = true
    task.spawn(blatantFishingLoop)
end

function AutoFish.StopBlatant()
    fishingActive = false
end

return AutoFish