function toggle_splitmap()
    if has("splitmap_off") then
        Tracker:AddLayouts("layouts/tabs_single.jsonc")
    elseif has("splitmap_on") then
        Tracker:AddLayouts("layouts/tabs_split.jsonc")
    elseif has("splitmap_reverse") then
        Tracker:AddLayouts("layouts/tabs_reverse.jsonc")
    end
end

function toggle_postgame()
    if has("opt_postgame_on") then
        Tracker:AddLayouts("layouts/events/story.json")
    else
        Tracker:AddLayouts("layouts/events/story_no_postgame.json")
    end
end

function toggle_top_trainers_goal()
    if has("opt_goal_top_trainers_on") then
        Tracker:AddLayouts("layouts/events/top_trainers.json")
    else
        Tracker:AddLayouts("layouts/events/top_trainers_off.json")
    end
end

function toggle_legendary_hunt_goal()
    if has("opt_goal_legendary_hunt_on") then
        Tracker:AddLayouts("layouts/events/legendary_hunt.json")
    else
        Tracker:AddLayouts("layouts/events/legendary_hunt_off.json")
    end
end

--function toggle_inlogic()
--    if inlogic_split() then
--        Tracker:AddLayouts("layouts/inlogic/inlogic_split.json")
--    else
--        Tracker:AddLayouts("layouts/inlogic/inlogic_new.json")
--    end
--end

HUNT_COUNTERS = {
    top_trainers_hunt = {list = "top_trainers_allowed", event = "event_defeat_", required = "opt_top_trainers_required"},
    legendary_hunt = {list = "legendary_hunt_allowed", event = "event_catch_", required = "opt_legendary_hunt_required"},
}

function updateHuntCounter(code)
    local hunt = HUNT_COUNTERS[code]
    local needed = Tracker:FindObjectForCode(hunt.required).AcquiredCount
    local count = 0
    for name, option in pairs(LIST_CODES[hunt.list].values) do
        if has(hunt.event .. name) and has(option .. "_on") then
            count = count + 1
        end
    end
    count = math.min(count, needed)

    local obj = Tracker:FindObjectForCode(code)
    obj.IgnoreUserInput = true
    obj:SetOverlayBackground("#000000")
    obj:SetOverlay(count .. "/" .. needed)
    obj.Active = count == needed
end

function syncHostedFromBase(code)
    Tracker:FindObjectForCode(code.."_hosted").Active = Tracker:FindObjectForCode(code).Active
end

function syncBaseFromHosted(code)
    local base = code:gsub("_hosted", "")
    Tracker:FindObjectForCode(base).Active = Tracker:FindObjectForCode(code).Active
end
