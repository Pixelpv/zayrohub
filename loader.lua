--[[
    Zayro Hub - Public Loader
    Repo: https://github.com/Pixelpv/zayrohub (branch: main)

    Usage (Delta / any Roblox executor):
        loadstring(game:HttpGet("https://raw.githubusercontent.com/Pixelpv/zayrohub/refs/heads/main/loader.lua?t=" .. os.time()))()

    This loader downloads the bundled distribution from dist/zayro.lua.
    The modular source code is kept private and is not published here.
--]]

local BUNDLE_URL = "https://raw.githubusercontent.com/Pixelpv/zayrohub/refs/heads/main/dist/zayro.lua?t=" .. tostring(os.time())

-- Robust HTTP GET (works with executors that only expose HttpGet or HttpGetAsync).
local function httpGet(url)
    local lastErr = nil

    local ok, result = pcall(function()
        return game:HttpGet(url)
    end)
    if ok and type(result) == "string" and #result > 0 then
        return result
    end
    if not ok then
        lastErr = result
    end

    ok, result = pcall(function()
        return game:HttpGetAsync(url)
    end)
    if ok and type(result) == "string" and #result > 0 then
        return result
    end
    if not ok then
        lastErr = result
    end

    error(string.format("[ZayroHub] HTTP request failed: %s (%s)", tostring(url), tostring(lastErr)), 0)
end

local source = httpGet(BUNDLE_URL)
local chunk, err = loadstring(source, "@ZayroHub/dist/zayro.lua")
if not chunk then
    error(string.format("[ZayroHub] Failed to compile bundle: %s", tostring(err)), 0)
end

return chunk()
