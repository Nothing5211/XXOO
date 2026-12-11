local BASE = "https://cdn.jsdelivr.net/gh/Nothing5211/XXOO@wanted/"

local function load_module(name)
    local url = BASE .. name .. ".lua"
    local ok, src = pcall(game.HttpGet, game, url, true)
    if not ok or type(src) ~= "string" or #src < 10 or src:sub(1, 1) == "<" then
        error("[XXOO_wanted] 下载失败: " .. name)
    end
    local fn, cerr = loadstring(src)
    if not fn then error("[XXOO_wanted] 编译失败: " .. name .. " " .. tostring(cerr)) end
    local ok2, mod = pcall(fn)
    if not ok2 then error("[XXOO_wanted] 执行失败: " .. name .. " " .. tostring(mod)) end
    return mod
end

local Core = load_module("core")
local WindUI, usedUrl = Core.pullUI()
Core.setupWindUI(WindUI)

local ctx = {}
ctx.WindUI = WindUI
ctx.SERVER_NAME = Core.SERVER_NAME
ctx.HUB_NAME = Core.HUB_NAME
ctx.UI_TITLE = Core.UI_TITLE
ctx.VERSION = Core.VERSION
ctx.THEME_LIST = Core.THEME_LIST
ctx.themeData = Core.themeData
ctx.usedUrl = usedUrl

ctx.ESP = load_module("esp")(ctx)
ctx.MOVE = load_module("move")(ctx)
ctx.TP = load_module("tp")(ctx)
ctx.AIM = load_module("aim")(ctx)
load_module("ui")(ctx)

print("[XXOO_wanted] 加载完成")
