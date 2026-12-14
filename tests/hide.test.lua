-- The Hyprland half against a stand-in `hl`: which real windows are hidden
-- while the overview is up. The overview is see-through around its copies, so
-- every window of a monitor whose overview is up must be hidden, not only the
-- ones in view: a desktop sliding in, a window re-tiled or moved over from the
-- other monitor would otherwise show through. Run: lua tests/hide.test.lua
local dir = (arg and arg[0] or ""):match("^(.*)/[^/]*$") or "."
local FILE = dir .. "/../hypr/mac-mission-control.lua"
local TAG = "mac-mission-control-hidden"

local failed = 0
local function check(name, ok)
  print((ok and "ok    " or "FAIL  ") .. name)
  if not ok then failed = failed + 1 end
end

local function stub()
  return setmetatable({}, {
    __index = function(t, k) local v = stub(); rawset(t, k, v); return v end,
    __call = function() return nil end,
  })
end

local DP1, DP2 = { name = "DP-1" }, { name = "DP-2" }
local windows

local function window(address, ws, monitor, visible, special)
  return { address = address, mapped = true, tags = {}, monitor = monitor,
           workspace = { id = ws, monitor = monitor, visible = visible, special = special == true },
           at = { x = 0, y = 0 }, size = { x = 100, y = 100 } }
end

local function find(address)
  for _, w in ipairs(windows) do if "address:" .. w.address == address then return w end end
end

local function hidden(address)
  for _, t in ipairs(find("address:" .. address).tags) do if t == TAG then return true end end
  return false
end

local function fresh()
  mac_mission_control, mac_mission_control_hooks, mac_mission_control_call = nil, nil, nil
  windows = {
    window("a", 1, DP1, true),         -- DP-1, in view
    window("b", 2, DP1, false),        -- DP-1, another desktop
    window("c", -98, DP1, false, true),-- DP-1, a special workspace (scratchpad, minimized)
    window("d", 11, DP2, true),        -- DP-2
  }
  hl = stub()
  hl.dsp.event = function(data) return { event = data } end
  hl.dsp.window.tag = function(t) return { tag = t } end
  hl.dispatch = function(d)
    if type(d) ~= "table" or not d.tag then return end
    local w = find(d.tag.window)
    if not w then return end
    local name = d.tag.tag:sub(2)
    local list = {}
    for _, t in ipairs(w.tags) do if t ~= name then table.insert(list, t) end end
    if d.tag.tag:sub(1, 1) == "+" then table.insert(list, name) end
    w.tags = list
  end
  hl.get_windows = function() return windows end
  hl.get_window = function(selector) return find(selector) end
  hl.get_monitors = function() return { DP1, DP2 } end
  hl.get_workspaces = function() return {} end
  hl.get_current_submap = function() return "" end
  dofile(FILE)
end

fresh()
mac_mission_control_call("layer_opened", { namespace = "mac-mission-control", monitor = DP1 })
check("open on DP-1: its window in view is hidden", hidden("a"))
check("open on DP-1: its other desktops' windows too", hidden("b"))
check("open on DP-1: its special workspace's windows too", hidden("c"))
check("open on DP-1: DP-2's windows are not (its overview is not up)", not hidden("d"))

mac_mission_control_call("layer_opened", { namespace = "mac-mission-control", monitor = DP2 })
check("open on DP-2 as well: its windows are hidden", hidden("d"))

table.insert(windows, window("e", 1, DP1, true))
mac_mission_control_call("window_open", { address = "e" })
check("a window opening while the overview is up is hidden at once", hidden("e"))

mac_mission_control_call("layer_closed", { namespace = "mac-mission-control", monitor = DP1 })
check("DP-1's overview closes: its windows show", not hidden("a") and not hidden("b") and not hidden("c") and not hidden("e"))
check("... and DP-2's stay hidden while its overview is up", hidden("d"))
mac_mission_control_call("layer_closed", { namespace = "mac-mission-control", monitor = DP2 })
check("every overview closed: no window is hidden", not hidden("d"))

if failed > 0 then os.exit(1) end
