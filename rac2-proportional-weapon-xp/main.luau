-- Ratchet & Clank: Going Commando / Locked and Loaded.
-- Resident XP and level addresses, and each overlay's pair of registered
-- boss Moby pointers, read from the retail SetDeathBits functions of all
-- three releases. The Moby, hit ring and health record offsets are shared.
local layouts = {
    ntsc = {
        name = "USA v1.01",
        weaponXP = 0x139868, ratchetXP = 0x1A7A0C, currentLevel = 0x1A79F0,
        quickSelect = 0x1A73B8, itemRecords = 0x139568, owned = 0x1A7AF8,
        heroMode = 0x18C0D4, counts = 0x188610, nibbles = 0x19B4A8,
        scaleA = 0x1A89D8, scaleB = 0x1A89E0, arenaBase = 0x1A8A10, arenaCap = 0x1A89E8,
        arenaIndexShift = 0,
        bossSlots = {
            [0] = 0x1B2070, [1] = 0x1B2730, [2] = 0x1B3770,
            [3] = 0x1B2BF0, [4] = 0x1B26B0, [5] = 0x1B26F0,
            [6] = 0x1B29F0, [7] = 0x1B24B0, [8] = 0x1B2BB0,
            [9] = 0x1B2A30, [10] = 0x1B26F0, [11] = 0x1B3770,
            [12] = 0x1B3070, [13] = 0x1B2AF0, [14] = 0x1B2770,
            [15] = 0x1B27F0, [16] = 0x1B2CF0, [17] = 0x1B2DF0,
            [18] = 0x1B29F0, [19] = 0x1B2BF0, [20] = 0x1B3170,
            [22] = 0x1B22F0, [23] = 0x1B2970, [24] = 0x1B1970,
            [25] = 0x1B2270, [26] = 0x1B1DF0, [30] = 0x1B2EF0,
        },
        bossWeights = {
            [0] = 0x1FDF78, [1] = 0x1FE678, [2] = 0x1FF6B8,
            [3] = 0x1FEBF8, [4] = 0x1FE838, [5] = 0x1FE878,
            [6] = 0x1FE9F8, [7] = 0x1FE3B8, [8] = 0x1FECB8,
            [9] = 0x1FEBB8, [10] = 0x1FE838, [11] = 0x1FFA78,
            [12] = 0x1FEFB8, [13] = 0x1FEA78, [14] = 0x1FE6B8,
            [15] = 0x1FE978, [16] = 0x1FECB8, [17] = 0x1FED78,
            [18] = 0x1FE978, [19] = 0x1FEBF8, [20] = 0x1FF178,
            [22] = 0x1FEE38, [23] = 0x1FF7F8, [24] = 0x1FD878,
            [25] = 0x1FE3B8, [26] = 0x1FDD38, [30] = 0x1FEF78,
        },
    },
    ntsc2 = {
        name = "USA v2.00 (Greatest Hits)",
        weaponXP = 0x139868, ratchetXP = 0x1A7A14, currentLevel = 0x1A79F8,
        quickSelect = 0x1A73B8, itemRecords = 0x139568, owned = 0x1A7B00,
        heroMode = 0x18C0D4, counts = 0x188610, nibbles = 0x19B4A8,
        scaleA = 0x1A89D8, scaleB = 0x1A89E0, arenaBase = 0x1A8A10, arenaCap = 0x1A89E8,
        arenaIndexShift = 0,
        bossSlots = {
            [0] = 0x1B1FF0, [1] = 0x1B2730, [2] = 0x1B3770,
            [3] = 0x1B2BF0, [4] = 0x1B26B0, [5] = 0x1B2670,
            [6] = 0x1B29F0, [7] = 0x1B2430, [8] = 0x1B2BB0,
            [9] = 0x1B29B0, [10] = 0x1B2670, [11] = 0x1B37F0,
            [12] = 0x1B2FF0, [13] = 0x1B2A70, [14] = 0x1B26F0,
            [15] = 0x1B2770, [16] = 0x1B2C70, [17] = 0x1B2DF0,
            [18] = 0x1B2970, [19] = 0x1B2B70, [20] = 0x1B30F0,
            [22] = 0x1B2270, [23] = 0x1B28F0, [24] = 0x1B18F0,
            [25] = 0x1B21F0, [26] = 0x1B1D70, [30] = 0x1B2D70,
        },
        bossWeights = {
            [0] = 0x1FDEF8, [1] = 0x1FE678, [2] = 0x1FF6B8,
            [3] = 0x1FEBF8, [4] = 0x1FE878, [5] = 0x1FE7F8,
            [6] = 0x1FE9F8, [7] = 0x1FE338, [8] = 0x1FECB8,
            [9] = 0x1FEB38, [10] = 0x1FE7B8, [11] = 0x1FFAF8,
            [12] = 0x1FEF38, [13] = 0x1FE9F8, [14] = 0x1FE638,
            [15] = 0x1FE8F8, [16] = 0x1FEC38, [17] = 0x1FED78,
            [18] = 0x1FE8F8, [19] = 0x1FEB78, [20] = 0x1FF0F8,
            [22] = 0x1FEDB8, [23] = 0x1FF778, [24] = 0x1FD7F8,
            [25] = 0x1FE338, [26] = 0x1FDCB8, [30] = 0x1FEDF8,
        },
    },
    pal = {
        name = "Europe/Australia v1.00 (PAL)",
        weaponXP = 0x1398E8, ratchetXP = 0x1A7A94, currentLevel = 0x1A7A78,
        quickSelect = 0x1A7438, itemRecords = 0x1395E8, owned = 0x1A7B80,
        heroMode = 0x18C154, counts = 0x188690, nibbles = 0x19B528,
        scaleA = 0x1A8A58, scaleB = 0x1A8A60, arenaBase = 0x1A8A90, arenaCap = 0x1A8A68,
        arenaIndexShift = 0x40,
        bossSlots = {
            [0] = 0x1B2070, [1] = 0x1B2730, [2] = 0x1B37F0,
            [3] = 0x1B2BF0, [4] = 0x1B2730, [5] = 0x1B26F0,
            [6] = 0x1B2A70, [7] = 0x1B24B0, [8] = 0x1B2BB0,
            [9] = 0x1B2A30, [10] = 0x1B26F0, [11] = 0x1B3870,
            [12] = 0x1B3070, [13] = 0x1B2AF0, [14] = 0x1B26F0,
            [15] = 0x1B27F0, [16] = 0x1B2CF0, [17] = 0x1B2E70,
            [18] = 0x1B29F0, [19] = 0x1B2BF0, [20] = 0x1B3170,
            [22] = 0x1B22F0, [23] = 0x1B2970, [24] = 0x1B1970,
            [25] = 0x1B2270, [26] = 0x1B1DF0, [30] = 0x1B2EF0,
        },
        bossWeights = {
            [0] = 0x1FDFB8, [1] = 0x1FE6B8, [2] = 0x1FF778,
            [3] = 0x1FEC38, [4] = 0x1FE8F8, [5] = 0x1FE878,
            [6] = 0x1FEA78, [7] = 0x1FE3F8, [8] = 0x1FECF8,
            [9] = 0x1FEBF8, [10] = 0x1FE838, [11] = 0x1FFB78,
            [12] = 0x1FEFF8, [13] = 0x1FEA78, [14] = 0x1FE678,
            [15] = 0x1FE9B8, [16] = 0x1FECB8, [17] = 0x1FEDF8,
            [18] = 0x1FE9B8, [19] = 0x1FEC38, [20] = 0x1FF1B8,
            [22] = 0x1FEE78, [23] = 0x1FF838, [24] = 0x1FD878,
            [25] = 0x1FE3B8, [26] = 0x1FDD78, [30] = 0x1FEF78,
        },
    },
}

local layout = layouts[openrac.version]
if openrac.game ~= "rac2" or not layout then return end

local read = openrac.read
local write = openrac.write
local trace = openrac.setting("trace") == true
local noRevisit = openrac.setting("no_revisit_reward_change") == true
local noKillDecay = openrac.setting("no_kill_reward_degradation") == true
local noArenaDecay = openrac.setting("no_arena_reward_degradation") == true
local function percentSetting(name, minimum)
    local value = openrac.setting(name)
    return if type(value) == "number" then math.clamp(math.floor(value), minimum, 600) else 100
end
local nanoPercent = percentSetting("nanotech_xp_multiplier", 20)
local weaponPercent = percentSetting("weapon_xp_multiplier", 30)
local shareMode = openrac.setting("weapon_xp_share_recipients")
local shareSetting = openrac.setting("weapon_xp_share_percent")
local sharePercent = if type(shareSetting) == "number" then math.clamp(math.floor(shareSetting), 0, 100) else 0
local sharing = sharePercent > 0 and (shareMode == "quick_select" or shareMode == "inventory")
local levelLayouts = require("layouts")[openrac.version]
local WEAPON_XP = layout.weaponXP
local RATCHET_XP = layout.ratchetXP
local CURRENT_LEVEL = layout.currentLevel
local SLOT_COUNT = 56
local bossSlots = layout.bossSlots
-- The arena index's address is identical between the two NTSC releases;
-- PAL relocates it by 0x40. All 81 level copies were checked.
local arenaIndexes = {
    [0] = 0x1AA1B0, [1] = 0x1AA170, [2] = 0x1AA1B0,
    [3] = 0x1AA130, [4] = 0x1AA0F0, [5] = 0x1AA0F0,
    [6] = 0x1AA0F0, [7] = 0x1AA130, [8] = 0x1AA1B0,
    [9] = 0x1AA170, [10] = 0x1AA1F0, [11] = 0x1AA170,
    [12] = 0x1AA170, [13] = 0x1AA0F0, [14] = 0x1AA0F0,
    [15] = 0x1AA170, [16] = 0x1AA0F0, [17] = 0x1AA0F0,
    [18] = 0x1AA0F0, [19] = 0x1AA0F0, [20] = 0x1AA170,
    [22] = 0x1AA0F0, [23] = 0x1AA0F0, [24] = 0x1AA0F0,
    [25] = 0x1AA0F0, [26] = 0x1AA170, [30] = 0x1AA0F0,
}

local records = {}
local pending = {}
local deathSerial = 0
local progression
local placementXP
local shareFraction = 0
local shareCursor = 0

-- The base award remains with its source. Split one bonus pool across
-- distinct owned weapon IDs. The active item record distinguishes weapons
-- from gadgets, including for upgraded variants.
local function shareWeaponXP(level, award, sources)
    local tables = levelLayouts[level]
    if not tables or award <= 0 then return end
    local recipients, seen = {}, {}
    local limit = if shareMode == "quick_select" then 8 else SLOT_COUNT
    for index = 0, limit - 1 do
        local id = if shareMode == "quick_select" then read("i32", layout.quickSelect + index * 4) else index
        if id > 0 and id < SLOT_COUNT and not sources[id] and not seen[id]
            and read("u8", layout.owned + id) ~= 0 then
            seen[id] = true
            local record = read("u8", layout.itemRecords + id)
            if read("i32", tables[1] + record * 0xE0) == 1 then
                table.insert(recipients, id)
            end
        end
    end
    local count = #recipients
    if count == 0 then return end
    local scaled = award * sharePercent + shareFraction
    local pool = math.floor(scaled / 100)
    shareFraction = scaled % 100
    local each, extra = math.floor(pool / count), pool % count
    for index, id in ipairs(recipients) do
        local bonus = each + (if (index - 1 - shareCursor) % count < extra then 1 else 0)
        if bonus > 0 then
            local address = WEAPON_XP + id * 4
            write("i32", address, math.min(2147483647, read("i32", address) + bonus))
        end
    end
    shareCursor = (shareCursor + extra) % count
end

local function restoreProgression(level)
    if progression and progression.level == level then
        for _, change in ipairs(progression.changes) do
            if read(change.kind, change.address) == change.scaled then
                write(change.kind, change.address, change.original)
            end
        end
    end
    progression = nil
end

local function applyProgression(level, tables)
    if nanoPercent == 100 and weaponPercent == 100 then return end
    local changes = {}
    progression = { level = level, changes = changes }
    local function adjust(kind, address, original, percent, cap)
        local scaled = math.clamp(math.floor(original * 100 / percent), 1, cap)
        if scaled ~= original then
            write(kind, address, scaled)
            table.insert(changes, { kind = kind, address = address, original = original, scaled = scaled })
        end
    end
    if weaponPercent ~= 100 then
        for slot = 0, 118 do
            local record = tables[1] + slot * 0xE0
            local nextRecord = read("i16", record + 0x4A)
            if read("i32", record) == 1 and nextRecord > 0 and nextRecord < 119 then
                local threshold = read("i32", record + 0x6C)
                if threshold > 0 then adjust("i32", record + 0x6C, threshold, weaponPercent, 65535) end
            end
        end
    end
    if nanoPercent ~= 100 then
        for step = 0, 76 do
            local address = tables[2] + step * 4
            local threshold = read("i16", address)
            if threshold < 0 then break end
            if threshold > 0 then adjust("i16", address, threshold, nanoPercent, 32767) end
        end
    end
end

local function validPointer(address, size)
    return address >= 0x10000 and address + size <= 0x2000000
        and address % 4 == 0
end

local function finite(value)
    return value == value and math.abs(value) < math.huge
end

local function healthRecord(moby, allowDead, boss)
    if not validPointer(moby, 0xB8) then return nil end
    local state = read("u8", moby + 0x20)
    if not allowDead and (state == 0xFD or state == 0xFE) then return nil end
    local class = read("u32", moby + 0x24)
    -- The kill-count routine uses Moby class kind 5 for enemies.
    if not validPointer(class, 0x48) or (not boss and read("i16", class + 0x46) ~= 5) then
        return nil
    end
    if bit32.band(read("u16", moby + 0x34), 0x20) == 0 then return nil end
    local pvars = read("u32", moby + 0x68)
    if not validPointer(pvars, 4) then return nil end
    local health = read("u32", pvars)
    if not validPointer(health, 0x1C) then return nil end
    return health
end

local function sameIdentity(moby, record)
    return validPointer(moby, 0xB8) and read("i16", moby + 0xB2) == record.uid
        and read("u8", moby + 0x7F) == record.kills
        and read("u16", moby + 0xAA) == record.classId
end

local function sameEnemy(moby, record, health)
    return health == record.health and sameIdentity(moby, record)
end

local function discard(moby)
    records[moby] = nil
    pending[moby] = nil
end

local function bossRegistration(moby, level)
    local slots = bossSlots[level]
    if not slots or moby == 0 then return nil end
    -- The game searches slot 1 first, then slot 0.
    if read("u32", slots + 4) == moby then return 1 end
    if read("u32", slots) == moby then return 0 end
    return nil
end

local PLACEMENT_SIZE = 0x88
local arenaReferenceClasses = { [2] = 2501, [11] = 3317 }
local float32 = if noRevisit then buffer.create(4) else nil

local function loadPlacementXP(level, tables)
    placementXP = nil
    if not (noRevisit or noArenaDecay) then return end
    local header = read("u32", tables[3])
    if not validPointer(header, 0x50) then return end
    local offset = read("u32", header + 0x4C)
    local section = header + offset
    if offset < 0x50 or not validPointer(section, 16) then return end
    local count = read("u32", section)
    local first = section + 16
    if count < 1 or count > 4096 or not validPointer(first, count * PLACEMENT_SIZE)
        or read("u32", first) ~= PLACEMENT_SIZE
        or read("u32", first + (count - 1) * PLACEMENT_SIZE) ~= PLACEMENT_SIZE then return end
    -- The level loader reuses the gameplay buffer before play starts.
    local rewards = {}
    local arenaClass = if noArenaDecay then arenaReferenceClasses[level] else nil
    local arenaXP
    for p = first, first + (count - 1) * PLACEMENT_SIZE, PLACEMENT_SIZE do
        local xp = read("i16", p + 0x1C)
        if xp > 0 then
            local class = read("i32", p + 0x28)
            if class == arenaClass and not arenaXP then arenaXP = xp end
            if noRevisit and bit32.band(read("u32", p + 0xC), 3) == 3 then
                local uid = read("i32", p + 0x10)
                local alternate = read("i16", p + 0x20)
                if uid >= 0 and uid < 0x800 and alternate >= 0 then
                    local key = class * 2048 + uid
                    if not rewards[key] then rewards[key] = { xp, alternate } end
                end
            end
        end
    end
    placementXP = { level = level, rewards = rewards, arenaXP = arenaXP,
        factor = if tables[4] ~= 0 then read("f32", tables[4]) else 1 }
end

local function scaleChallengeXP(xp, class, factor)
    if class == 0x1F4 or class == 0x1F6 or class == 0x1F9 or class == 0x200 then return xp end
    if not finite(factor) or factor <= 0 then return xp end
    buffer.writef32(float32, 0, xp * factor)
    local value = math.floor(buffer.readf32(float32, 0)) % 65536
    return if value >= 32768 then 32767 else value
end

local function firstVisitXP(moby, level, uid, current)
    local placements = placementXP
    if not placements or placements.level ~= level then return current end
    local class = read("u16", moby + 0xAA)
    local row = placements.rewards[class * 2048 + uid]
    if not row then return current end
    local first, revisit = row[1], row[2]
    if read("u8", RATCHET_XP - 2) ~= 0 then
        first = scaleChallengeXP(first, class, placements.factor)
        revisit = scaleChallengeXP(revisit, class, placements.factor)
    end
    if current == revisit then return first end
    return current
end

local function fixedArenaXP(level, index, baseAddress)
    local placements = placementXP
    if placements and placements.level == level and placements.arenaXP then
        local rate = if level == 2 then 1
            elseif index < 10 then 0.37 -- Reduced rate for Joba's first two reward slots.
            elseif index == 14 or index >= 17 then 4 / 9 -- Timed swarm rate.
            else 1
        return math.max(1, math.floor(placements.arenaXP * rate + 0.5))
    end
    return math.max(1, read("i16", baseAddress))
end

-- SetDeathBits' ordinary XP calculation, using the live tables and counters.
-- Pending XP is reserved for the normal death routine, where it is consumed.
local function baseReward(moby, level, boss)
    local indexAddress = arenaIndexes[level]
    if not indexAddress then return nil end
    local uid = read("i16", moby + 0xB2)
    if uid < 0 or bit32.band(read("u8", moby + 0xB1), 0x80) ~= 0 then return nil end
    local mode = read("u8", layout.heroMode)
    if mode == 1 or mode == 2 then return nil end

    local index = read("i32", indexAddress + layout.arenaIndexShift)
    if index >= 0 and index < 19 and not boss then
        local baseAddress = layout.arenaBase + index * 2
        local countAddress = layout.counts + index * 4
        if noArenaDecay then
            local reward = fixedArenaXP(level, index, baseAddress)
            return reward, baseAddress, reward, countAddress, 0, true
        end
        local base = read("i16", baseAddress)
        local cap = read("i16", layout.arenaCap + index * 2)
        local count = read("i32", countAddress)
        if base < 0 or cap < 0 or count < 0 then return nil end
        if count * 2 > cap then base = math.floor(base * cap / (count * 2)) end
        return math.max(1, base)
    end
    if index < -1 or index >= 19 or uid >= 0x800 then return nil end
    local baseAddress = moby + 0xB6
    local originalBase = read("i16", baseAddress)
    local base = originalBase
    local packed = read("u8", layout.nibbles + level * 0x400 + math.floor(uid / 2))
    local nibble = bit32.band(bit32.rshift(packed, (uid % 2) * 4), 0xF)
    local revisit = bit32.band(nibble, 8) ~= 0
    if noRevisit and revisit then
        base = firstVisitXP(moby, level, uid, originalBase)
    end
    if base < 0 or (base == 0 and index == -1) then return nil end
    local counter = bit32.band(nibble, 7)
    local scaleAddress = (if revisit then layout.scaleB else layout.scaleA) + counter
    local stockPercent = read("u8", scaleAddress)
    local percent = if noKillDecay then 100
        elseif noRevisit and revisit then read("u8", layout.scaleA + counter) else stockPercent
    return math.floor(base * percent / 100),
        if base ~= originalBase then baseAddress else nil, base,
        if percent ~= stockPercent then scaleAddress else nil, percent, false
end

-- Let the stock death routine see the same XP inputs as the hit path. Restore
-- the temporary fields after the call. The arena counter keeps its real
-- previous total plus the increment performed by the game.
local function withRewardOptions(original, moby, level, boss)
    if not (noRevisit or noKillDecay or noArenaDecay) or not validPointer(moby, 0xB8) then
        return original
    end
    local _, baseAt, base, scaleAt, scale, arena = baseReward(moby, level, boss)
    if not baseAt and not scaleAt then return original end
    return function(target, flags, arg)
        local scaleType = if arena then "i32" else "u8"
        local oldBase = if baseAt then read("i16", baseAt) else 0
        local oldScale = if scaleAt then read(scaleType, scaleAt) else 0
        local uid = read("i16", moby + 0xB2)
        local class = read("u16", moby + 0xAA)
        if baseAt then write("i16", baseAt, base) end
        if scaleAt then write(scaleType, scaleAt, scale) end
        local ok, err = pcall(original, target, flags, arg)
        if read("i32", CURRENT_LEVEL) == level then
            if scaleAt then
                local value = if arena then oldScale + read("i32", scaleAt) else oldScale
                write(scaleType, scaleAt, value)
            end
            if baseAt and (arena or (read("i16", moby + 0xB2) == uid
                and read("u16", moby + 0xAA) == class)) and read("i16", baseAt) == base then
                write("i16", baseAt, oldBase)
            end
        end
        if not ok then error(err, 0) end
    end
end

-- A hit-ring read may be only a query, a blocked hit or a cooldown check.
-- Record damage only after the enemy's health actually decreases, and use
-- the weapon slot assigned by the game's damage-source routine.
local function finishHit(moby, allowDead)
    local hit = pending[moby]
    if not hit then return end
    pending[moby] = nil
    local record = records[moby]
    if not record then return end

    local level = read("i32", CURRENT_LEVEL)
    local boss = bossRegistration(moby, level) ~= nil
    local health = healthRecord(moby, allowDead, boss)
    if not health or not sameEnemy(moby, record, health) then
        -- A scripted death may already have removed the private health data.
        -- Keep earlier confirmed hits if the dying Moby's identity matches.
        if allowDead and not health and sameIdentity(moby, record) then return end
        discard(moby)
        return
    end
    local remaining = read("f32", health)
    if not finite(remaining) then return end
    -- Clamp overkill to remaining health. Healing does not reset the earned
    -- damage budget for a live instance.
    local damage = hit.before - math.max(remaining, 0)
    if damage <= 0 then return end

    local slot = read("u8", health + 0x17)
    local source = read("u32", health + 0x18)
    if hit.source == 0 or source ~= hit.source or slot >= SLOT_COUNT then return end
    -- If a controller registered this boss between the query and the
    -- confirmed hit, use its own reward instead of the arena's ordinary one.
    local base = hit.base
    if boss ~= hit.boss then
        base = baseReward(moby, level, boss)
        if base == nil then return end
    end
    -- Boss damage weights use 32 fixed-point units per damage point.
    local weight = math.min(math.floor(damage * 32), record.maxWeight - record.total)
    if weight <= 0 then return end

    -- Save fractional raw XP so several small hits from a weapon can add up.
    -- Calculate the reward against the enemy's maximum health, not overkill.
    local numerator = (record.remainders[slot] or 0) + base * weight
    local award = math.floor(numerator / record.maxWeight)
    -- Ratchet has one shared XP meter. Carry its remainder across weapons so
    -- independent weapon rounding does not reduce his Nanotech experience.
    local nanoNumerator = record.nanoRemainder + base * weight
    local nanoAward = math.floor(nanoNumerator / record.maxWeight)
    local nanoAfter = read("i32", RATCHET_XP) + nanoAward
    if nanoAfter > 2147483647 then return end
    if award > 0 then
        local address = WEAPON_XP + slot * 4
        local new = read("i32", address) + award
        if new > 2147483647 then return end
        write("i32", address, new)
    end
    if nanoAward > 0 then write("i32", RATCHET_XP, nanoAfter) end
    if trace and (award > 0 or nanoAward > 0) then
        openrac.log(string.format("Hit enemy %04X, slot %d: +%d weapon XP, +%d Nanotech XP (%.2f damage, %d base XP)",
            record.classId, slot, award, nanoAward, weight / 32, base))
    end
    record.nanoRemainder = nanoNumerator % record.maxWeight
    record.remainders[slot] = numerator % record.maxWeight
    record.weights[slot] = (record.weights[slot] or 0) + weight
    record.total += weight
    if sharing and award > 0 then shareWeaponXP(level, award, { [slot] = true }) end
end

openrac.hook("rac2.combat.get_hit", function(original, moby, mask, keep)
    -- Resolve the previous hit before a new query can change attribution.
    if pending[moby] then finishHit(moby) end
    local hit = original(moby, mask, keep)
    if not hit or hit == 0 or not validPointer(hit, 0x40) then return hit end

    local level = read("i32", CURRENT_LEVEL)
    local boss = bossRegistration(moby, level) ~= nil
    local health = healthRecord(moby, false, boss)
    if not health then return hit end
    local hp = read("f32", health)
    local damage = read("f32", hit + 0x2C)
    -- The source is the hit-ring pointer at +0x20; +0x38 is the victim.
    local source = read("u32", hit + 0x20)
    if not finite(hp) or hp <= 0 or not finite(damage) or damage <= 0 then
        return hit
    end
    local base = baseReward(moby, level, boss)
    if base == nil then return hit end

    local record = records[moby]
    if record and (not sameEnemy(moby, record, health)
        or (record.arenaBossIdle and hp * 32 >= record.maxWeight)) then
        discard(moby)
        record = nil
    end
    if not record then
        local maxHealth = read("i16", health + 4)
        if maxHealth <= 0 then return hit end
        record = {
            health = health,
            uid = read("i16", moby + 0xB2),
            kills = read("u8", moby + 0x7F),
            classId = read("u16", moby + 0xAA),
            maxWeight = math.floor(math.max(hp, maxHealth) * 32),
            weights = {},
            remainders = {},
            nanoRemainder = 0,
            total = 0,
        }
        if record.maxWeight <= 0 then return hit end
        records[moby] = record
    end
    pending[moby] = { before = hp, source = source, base = base, boss = boss }
    return hit
end)

openrac.on_frame(function()
    -- An enemy may have no further hit until much later in the level.
    for moby in pairs(pending) do finishHit(moby) end
    -- The Maktar bosses can be returned to idle and reclaimed for a new
    -- challenge without a level load. A subsequent full-health fight is a
    -- new damage budget, even if the arena reuses the same Moby and pvars.
    if read("i32", CURRENT_LEVEL) == 2 then
        local slots = bossSlots[2]
        for offset = 0, 4, 4 do
            local moby = read("u32", slots + offset)
            local record = records[moby]
            if record and validPointer(moby, 0xB8) and read("u8", moby + 0x20) == 1
                and (record.classId == 0x9F8 or record.classId == 0xA44) then
                record.arenaBossIdle = true
            end
        end
    end
end)

openrac.hook("rac2.level.load", function(original, load, resume)
    records = {}
    pending = {}
    deathSerial += 1
    restoreProgression(read("i32", CURRENT_LEVEL))
    placementXP = nil
    local result = original(load, resume)
    local level = read("i32", CURRENT_LEVEL)
    local tables = levelLayouts[level]
    if tables then
        loadPlacementXP(level, tables)
        applyProgression(level, tables)
    end
    return result
end)

-- The original death reward has already been applied when this runs. Keep
-- its pending reserve and any unobserved health fraction, including Ratchet's
-- carried fractional XP. Return the original pool for weapon reconciliation.
local function settleNanotechDeath(record, before, reserveBefore)
    local reward = read("i32", RATCHET_XP) - before
    if reward <= 0 then return 0, 0, 0 end
    local bonus = math.clamp(math.floor((reserveBefore + 49) / 50), 0, reward)
    local base = reward - bonus
    local unobserved = record.maxWeight - record.total
    local remainder = math.floor((base * unobserved + record.nanoRemainder) / record.maxWeight)
    local award = bonus + remainder
    if award ~= reward then write("i32", RATCHET_XP, before + award) end
    if trace then
        openrac.log(string.format("Enemy %04X death: +%d remaining Nanotech XP (%d reserve bonus)",
            record.classId, award, bonus))
    end
    return reward, base, bonus
end

-- SetDeathBits splits a registered boss's reward over all 56 slots. Observe
-- that complete original grant, then replace it with only the unpaid base
-- fraction and pending bonus. This also handles a stock boss weight being
-- assigned to a different weapon than the actual confirmed damage.
local function settleBossDeath(original, moby, flags, arg, record, level, slot, serial)
    local weightAddress = layout.bossWeights[level] + slot * SLOT_COUNT * 4
    local before = {}
    local residualWeights = {}
    local residualTotal = 0
    local nanoBefore = read("i32", RATCHET_XP)
    local reserveBefore = read("i32", RATCHET_XP + 4)
    for weapon = 0, SLOT_COUNT - 1 do
        before[weapon] = read("i32", WEAPON_XP + weapon * 4)
        local weight = read("i32", weightAddress + weapon * 4)
        local residual = math.max(0, weight - (record.weights[weapon] or 0))
        residualWeights[weapon] = residual
        residualTotal += residual
    end

    original(moby, flags, arg)
    if deathSerial ~= serial or read("i32", CURRENT_LEVEL) ~= level then return end
    local reward, base, bonus = settleNanotechDeath(record, nanoBefore, reserveBefore)
    if reward <= 0 then return end

    local stock = {}
    local stockTotal = 0
    for weapon = 0, SLOT_COUNT - 1 do
        local delta = read("i32", WEAPON_XP + weapon * 4) - before[weapon]
        if delta < 0 then return end
        stock[weapon] = delta
        stockTotal += delta
    end
    if stockTotal == 0 or stockTotal > reward then return end

    local unobserved = record.maxWeight - record.total
    local remaining = math.floor(base * unobserved / record.maxWeight)
        + math.floor(bonus * unobserved / record.maxWeight)
    -- Some bosses' internal weights include blocked/overkill hits. If their
    -- residual data is empty, use the observed original payout as weights
    -- for any unconfirmed HP fraction.
    if residualTotal == 0 then
        residualWeights = stock
        residualTotal = stockTotal
    end
    local changes = {}
    for weapon = 0, SLOT_COUNT - 1 do
        local share = math.floor(bonus * (record.weights[weapon] or 0) / record.maxWeight)
            + math.floor(remaining * residualWeights[weapon] / residualTotal)
        local new = before[weapon] + share
        if new < -2147483648 or new > 2147483647 then return end
        if share ~= stock[weapon] then changes[WEAPON_XP + weapon * 4] = new end
    end
    for address, value in pairs(changes) do write("i32", address, value) end
    if trace then
        openrac.log(string.format("Boss %04X death, original %d raw XP, %.2f%% health already credited",
            record.classId, reward, 100 * record.total / record.maxWeight))
    end
end

local function processDeath(original, moby, flags, arg, record, level, serial)
    local bossSlot = bossRegistration(moby, level)
    original = withRewardOptions(original, moby, level, bossSlot ~= nil)
    if not record or record.total <= 0 then
        return original(moby, flags, arg)
    end
    local health = healthRecord(moby, true, bossSlot ~= nil)
    if not sameIdentity(moby, record) or (health and health ~= record.health) then
        return original(moby, flags, arg)
    end
    if bossSlot ~= nil then
        return settleBossDeath(original, moby, flags, arg, record, level, bossSlot, serial)
    end
    local credited = if health then read("u8", health + 0x17) else 255

    -- Let the game handle the kill, bolts, the saved kill counter and the
    -- reserve. Ratchet's XP is reconciled even when the game has no credited
    -- weapon at the time of death.
    local address = if credited < SLOT_COUNT then WEAPON_XP + credited * 4 else nil
    local before = if address then read("i32", address) else 0
    local nanoBefore = read("i32", RATCHET_XP)
    local reserveBefore = read("i32", RATCHET_XP + 4)
    original(moby, flags, arg)
    if deathSerial ~= serial or read("i32", CURRENT_LEVEL) ~= level then return end

    local reward, base, bonus = settleNanotechDeath(record, nanoBefore, reserveBefore)
    if not address or reward <= 0 then return end
    local after = read("i32", address)
    if after - before ~= reward then return end

    -- The hit awards already paid for the observed fraction of maximum HP.
    -- Pay the unobserved fraction at death, preserving scripted kills and
    -- custom damage paths. The pending reserve belongs to the kill, so split
    -- that bonus by verified damage, with any unobserved share going to the
    -- game's credited weapon.
    local unobserved = record.maxWeight - record.total
    local shares = { [credited] = math.floor(base * unobserved / record.maxWeight)
        + math.floor(bonus * unobserved / record.maxWeight) }
    for slot, weight in pairs(record.weights) do
        shares[slot] = (shares[slot] or 0) + math.floor(bonus * weight / record.maxWeight)
    end
    local changes = {}
    for slot, share in pairs(shares) do
        local xpAddress = WEAPON_XP + slot * 4
        local old = if slot == credited then before else read("i32", xpAddress)
        local new = old + share
        if new < -2147483648 or new > 2147483647 then return end
        changes[xpAddress] = new
    end
    for xpAddress, new in pairs(changes) do write("i32", xpAddress, new) end

    if trace then
        local parts = {}
        for slot = 0, SLOT_COUNT - 1 do
            if shares[slot] then
                table.insert(parts, string.format("slot %d: %d XP", slot, shares[slot]))
            end
        end
        openrac.log(string.format("Enemy %04X death, original %d raw XP: %s",
            record.classId, reward, table.concat(parts, ", ")))
    end
end

openrac.hook("rac2.moby.record_death", function(original, moby, flags, arg)
    deathSerial += 1
    local serial = deathSerial
    finishHit(moby, true)
    local record = records[moby]
    discard(moby)
    local level = read("i32", CURRENT_LEVEL)
    if not sharing then return processDeath(original, moby, flags, arg, record, level, serial) end

    -- The lethal hit has already paid and shared its XP. Capture only the
    -- net weapon payout left by the death routine and its reconciliation.
    local before = {}
    for id = 0, SLOT_COUNT - 1 do before[id] = read("i32", WEAPON_XP + id * 4) end
    local result = processDeath(original, moby, flags, arg, record, level, serial)
    if deathSerial == serial and read("i32", CURRENT_LEVEL) == level then
        local award, sources = 0, {}
        for id = 0, SLOT_COUNT - 1 do
            local delta = read("i32", WEAPON_XP + id * 4) - before[id]
            if delta > 0 then
                award += delta
                sources[id] = true
            end
        end
        shareWeaponXP(level, award, sources)
    end
    return result
end)

openrac.log("RAC2 XP Mod enabled for Going Commando (" .. layout.name .. ")")
