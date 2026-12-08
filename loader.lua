local SOURCES = {
    "https://cdn.jsdelivr.net/gh/Nothing5211/XXOO_Hub@main/criminality/",
    "https://cdn.gh-proxy.org/https://raw.githubusercontent.com/Nothing5211/XXOO_Hub/main/criminality/",
    "https://raw.githubusercontent.com/Nothing5211/XXOO_Hub/main/criminality/",
}

local function pull(name)
    local errs = {}
    for i, base in ipairs(SOURCES) do
        local url = base .. name .. ".lua"
        local ok, src = pcall(game.HttpGet, game, url, true)
        if ok and type(src) == "string" and #src > 100 then
            local fn, lerr = loadstring(src)
            if fn then
                local ok2, mod = pcall(fn)
                if ok2 and mod then return mod end
                table.insert(errs, "[" .. i .. "] 执行失败: " .. tostring(mod))
            else
                table.insert(errs, "[" .. i .. "] 编译失败: " .. tostring(lerr))
            end
        else
            table.insert(errs, "[" .. i .. "] 拉取失败")
        end
        task.wait(0.1)
    end
    error("[XXOO] 模块加载失败: " .. name .. "\n" .. table.concat(errs, "\n"))
end

local Core = pull("core")
local ESP = pull("esp")(Core)
local AIM = pull("aim")(Core)

local Confirmed = false

Core.WindUI:Popup({
    Title = Core.UI_TITLE,
    IconThemed = true,
    Icon = "crown",
    Content = "欢迎使用 XXOO_Hub\n你的支持是我们更新的动力",
    Buttons = {
        { Title = "取消", Callback = function() end, Variant = "Secondary" },
        { Title = "执行", Icon = "arrow-right",
          Callback = function()
              if Confirmed then return end
              Confirmed = true
              local uiFn = pull("ui")
              local ctx = {
                  WindUI = Core.WindUI,
                  ESP = ESP,
                  AIM = AIM,
                  SERVER_NAME = Core.SERVER_NAME,
                  HUB_NAME = Core.HUB_NAME,
                  UI_TITLE = Core.UI_TITLE,
                  VERSION = Core.VERSION,
                  BG_IMG = Core.BG_IMG,
                  THEME_LIST = Core.THEME_LIST,
                  themeData = Core.themeData,
                  GRADIENT = Core.GRADIENT,
                  applyGradient = Core.applyGradient,
                  usedUrl = Core.usedUrl,
              }
              local ok, err = pcall(uiFn, ctx)
              if not ok then
                  warn("[XXOO] UI 创建失败: " .. tostring(err))
              end
          end, Variant = "Primary" },
    },
})

print("[XXOO_" .. Core.SERVER_NAME .. "] 模块已加载，等待确认")
