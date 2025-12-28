-- src/main.lua

-- KONFIGURASI REPO GITHUB
local GITHUB_USER   = "knowasryuko-oss"           -- ganti dengan username kamu
local GITHUB_REPO   = "fishit"    -- ganti dengan nama repo kamu
local GITHUB_BRANCH = "main"               -- ganti kalau pakai branch lain

local function githubRequire(path)
    -- path contoh: "game1/init.lua" atau "shared/ui.lua"
    local url = ("https://raw.githubusercontent.com/%s/%s/%s/src/%s")
        :format(GITHUB_USER, GITHUB_REPO, GITHUB_BRANCH, path)

    local src, err = game:HttpGet(url, true)
    if not src or src == "" then
        error("Failed to load: " .. path .. " | " .. tostring(err))
    end

    local fn, loadErr = loadstring(src)
    if not fn then
        error("Loadstring error in " .. path .. ": " .. tostring(loadErr))
    end

    local ok, result = pcall(fn)
    if not ok then
        error("Runtime error in " .. path .. ": " .. tostring(result))
    end

    return result
end

-- Panggil entry point game1 (Fish It) lewat GitHub
githubRequire("init.lua")