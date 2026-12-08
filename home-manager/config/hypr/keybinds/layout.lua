-- Layout/session binds.
local vars = require("variables")
local mod  = vars.mod

-- Exit hyprland. hyprshutdown closes apps gracefully instead.
-- Falls back to a hard exit if unavailable.
hl.bind(mod .. " + SHIFT + E",
    hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))

-- Dwindle has no manual split direction (it splits automatically based on
-- window geometry). pseudo/togglesplit are the closest tools:
hl.bind(mod .. " + B", hl.dsp.window.pseudo())
hl.bind(mod .. " + V", hl.dsp.layout("togglesplit")) -- dwindle only

-- Window groups (tabbed containers). Cycle grouped windows with
-- hl.dsp.group.next()/prev().
hl.bind(mod .. " + W", hl.dsp.group.toggle())

-- Monocle layout (stacking approximation).
-- NOTE: general:layout is global, not per-workspace.
local monocle = false
hl.bind(mod .. " + S", function()
    monocle = not monocle
    hl.exec_cmd("hyprctl keyword general:layout " .. (monocle and "monocle" or "dwindle"))
end)

hl.bind(mod .. " + E", hl.dsp.layout("togglesplit")) -- dwindle only

-- Make the current focus fullscreen — except PoE and the Awakened PoE Trade
-- overlay: the suppress_event rules in windowrules.lua only block
-- client-requested fullscreen; this dispatcher bypasses them, so filter by
-- class here. A window already in fullscreen is still allowed to exit it
-- (defensive — the rules should prevent ever getting there).
local no_fullscreen_classes =
    "^(pathofexilesteam%.exe|steam_app_238960|steam_app_2694490|awakened%-poe%-trade|Awakened%-poe%-trade)$"
hl.bind(mod .. " + F", function()
    local win = hl.get_active_window()
    if win and win.fullscreen == 0 and win.class:match(no_fullscreen_classes) then
        return
    end
    hl.dispatch(hl.dsp.window.fullscreen())
end)

-- Toggle the current focus between tiling and floating mode
hl.bind(mod .. " + SHIFT + space", hl.dsp.window.float({ action = "toggle" }))

-- No tiled/floating focus mode toggle equivalent. Closest is cycling
-- floating windows:
-- hl.bind(mod .. " + space", hl.dsp.window.cycle_next({ floating = true }))

-- Move the currently focused window to the scratchpad (unnamed special workspace)
hl.bind(mod .. " + SHIFT + minus", hl.dsp.window.move({ workspace = "special" }))

-- Show the scratchpad / hide it again
hl.bind(mod .. " + minus", hl.dsp.workspace.toggle_special(""))
