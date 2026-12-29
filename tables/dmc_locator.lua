-- EmberTrigger memory locator (read-only discovery)
-- Steam HD Collection: registers dmcGlobal. PCSX2: makes sure EEMem exists.
if dmcTimer then dmcTimer.destroy() end
if dmcForm then dmcForm.destroy() end

local KNOWN = {0x72B9C0, 0x5EAB88}  -- dmc1.exe builds already identified
local FIELDS = {"B4 1C 00 00", "80 1F 00 00", "74 24 00 00", "7B 20 00 00"}
local PCSX2 = {"pcsx2-qt.exe", "pcsx2-qtx64.exe", "pcsx2-qtx64-avx2.exe",
               "pcsx2x64-avx2.exe", "pcsx2x64.exe", "pcsx2.exe"}

dmcForm = createForm(false)
dmcForm.Caption = "EmberTrigger - memory locator"
dmcForm.Width, dmcForm.Height = 440, 100
local label = createLabel(dmcForm)
label.Left, label.Top = 10, 10
dmcForm.show()
local function status(text) label.Caption = text end

local scannedPid, candidates, readyPid

local function open(pid)
  if getOpenedProcessID() ~= pid then
    openProcess(pid)
    reinitializeSymbolhandler()
  end
end

-- returns HP, max HP and orbs when the pointer looks like the game data
local function check(global)
  local base = readPointer(global)
  if not base or base == 0 then return end
  local hp, max = readSmallInteger(base + 0x4572), readSmallInteger(base + 0x4998)
  if hp and max and max >= 100 and max <= 30000 and hp >= 0 and hp <= max then
    return hp, max, readInteger(base + 0x2474)
  end
end

-- unknown build: rank the globals loaded next to code that uses known fields
local function discover(start, stop)
  local votes = {}
  for _, field in ipairs(FIELDS) do
    local hits = AOBScan(field)
    if hits then
      for i = 0, hits.Count - 1 do
        local a = tonumber(hits[i], 16)
        if a > start + 64 and a < stop then
          local b = readBytes(a - 48, 48, true)
          if b then
            for j = 1, #b - 6 do
              if b[j] == 0x48 and b[j+1] == 0x8B and (b[j+2] & 0xC7) == 0x05 then
                local at = a - 48 + j - 1
                local d = readInteger(at + 3, true)
                local g = d and (at + 7 + d)
                if g and g > start and g < stop then votes[g] = (votes[g] or 0) + 1 end
              end
            end
          end
        end
      end
      hits.destroy()
    end
  end
  local list = {}
  for g, v in pairs(votes) do list[#list+1] = {g = g, v = v} end
  table.sort(list, function(x, y) return x.v > y.v end)
  return list
end

local function steam(pid)
  open(pid)
  local start = getAddressSafe("dmc1.exe")
  if not start then status("No access to dmc1.exe. Run Cheat Engine as administrator.") return end

  local function use(global, how)
    local hp, max, orbs = check(global)
    if not hp then return false end
    unregisterSymbol("dmcGlobal")
    registerSymbol("dmcGlobal", global, true)
    status(string.format("Steam ready (%s): dmc1.exe+%X\nHP %d / %d   Red Orbs %d\nCheck these against the game.",
      how, global - start, hp, max, orbs or -1))
    return true
  end

  for _, off in ipairs(KNOWN) do
    if use(start + off, "known build") then return end
  end
  if scannedPid ~= pid then
    status("Unknown build. Searching, please wait...")
    candidates = discover(start, start + getModuleSize("dmc1.exe"))
    scannedPid = pid
  end
  for i = 1, math.min(3, #candidates) do
    if use(candidates[i].g, "auto-discovered") then return end
  end
  status("Steam game found.\nEnter a mission to finish the setup.")
end

local function ps2(pid, name)
  open(pid)
  if readyPid ~= pid then
    if not getAddressSafe("EEMem") then
      -- PCSX2 1.6 and older keep PS2 RAM at a fixed address
      if (name == "pcsx2.exe" or name:find("pcsx2x64")) and readInteger(0x20000000) then
        local mem = allocateMemory(16)
        writePointer(mem, 0x20000000)
        registerSymbol("EEMem", mem, true)
      else
        status("PCSX2 found, but PS2 memory is not available.\nStart the game first.")
        return
      end
    end
    readyPid = pid
  end
  local base = readPointer("EEMem")
  if not base or base == 0 then status("PCSX2 found. Start the game.") return end
  status("PCSX2 ready.\nUse the table that matches your game serial.")
end

local function tick()
  local pid = getProcessIDFromProcessName("dmc1.exe")
  if pid then return steam(pid) end
  for _, name in ipairs(PCSX2) do
    local p = getProcessIDFromProcessName(name)
    if p then return ps2(p, name) end
  end
  status("Waiting for the game (dmc1.exe or PCSX2)...")
end

dmcTimer = createTimer(getMainForm())
dmcTimer.Interval = 1500
dmcTimer.OnTimer = function()
  local ok, err = pcall(tick)
  if not ok then status("Error: " .. tostring(err)) end
end
