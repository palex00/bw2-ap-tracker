BADGES = {"basicbadge", "toxicbadge", "insectbadge", "boltbadge", "quakebadge", "jetbadge", "legendbadge", "wavebadge"}
HMS = {"hm01cut", "hm02fly", "hm03surf", "hm04strength", "hm05waterfall", "hm06dive"}

function badges(count)
    local found = 0
    for _, badge in ipairs(BADGES) do
        found = found + Tracker:ProviderCountForCode(badge)
    end
    return found >= tonumber(count)
end

function flash()
    if has("opt_flash_logic_off") or has("tm70flash") then
        return AccessibilityLevel.Normal
    end
    return AccessibilityLevel.SequenceBreak
end

function hidden()
    if has("opt_dowsing_off") or has("dowsingmachine") then
        return AccessibilityLevel.Normal
    elseif has("opt_dowsing_logical") then
        return AccessibilityLevel.SequenceBreak
    end
    return AccessibilityLevel.None
end

function tmhm_hunt()
    local found = Tracker:ProviderCountForCode("tms")
    for _, hm in ipairs(HMS) do
        found = found + Tracker:ProviderCountForCode(hm)
    end
    return found >= Tracker:ProviderCountForCode("opt_tmhm_hunt")
end

function partial_trainersanity()
    if TRAINERS:getType() == "partial" then
        return true
    else
        return false
    end
end
