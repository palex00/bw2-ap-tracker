-- Standard Handlers
Archipelago:AddClearHandler("clear handler", onClear)
Archipelago:AddItemHandler("item handler", onItem)
Archipelago:AddLocationHandler("location handler", onLocation)
Archipelago:AddSetReplyHandler("notify handler", onNotify)
Archipelago:AddRetrievedHandler("notify launch handler", onNotify)
Archipelago:AddBouncedHandler("map handler", onMap)

-- Layout Watches
ScriptHost:AddWatchForCode("splitmap", "splitmap", toggle_splitmap)
ScriptHost:AddWatchForCode("opt_postgame", "opt_postgame", toggle_postgame)
ScriptHost:AddWatchForCode("opt_goal_top_trainers", "opt_goal_top_trainers", toggle_top_trainers_goal)
ScriptHost:AddWatchForCode("opt_goal_legendary_hunt", "opt_goal_legendary_hunt", toggle_legendary_hunt_goal)
ScriptHost:AddWatchForCode("opt_goal_tmhm_hunt", "opt_goal_tmhm_hunt", toggle_hm_row)
ScriptHost:AddWatchForCode("opt_trainer_full", "opt_trainer_full", toggle_story_row)
ScriptHost:AddWatchForCode("opt_trainer_810256", "opt_trainer_810256", toggle_story_row)

-- Pokemon Related
--ScriptHost:AddWatchForCode("encounter_tracking", "encounter_tracking", updatePokemon)
--ScriptHost:AddWatchForCode("search_active", "search_active", searchMon)
--ScriptHost:AddWatchForCode("search_reset_complete", "search_reset_complete", searchReset)
--ScriptHost:AddWatchForCode("opt_dexsanity", "opt_dexsanity", toggle_inlogic)

-- In Logic Tab
--ScriptHost:AddWatchForCode("inlogic_dirty", "*", function(code)
--    if code:sub(1, 8) ~= "inlogic_" then
--        INLOGIC_DIRTY = true
--    end
--end)
--
--ScriptHost:AddOnFrameHandler("inlogic_flush", function()
--    if INLOGIC_DIRTY then
--        INLOGIC_DIRTY = false
--        syncInLogic()
--    end
--end)

-- Other
ScriptHost:AddWatchForCode("hint_tracking", "hint_tracking", toggleHints)

-- Event Location Syncs
for _, code in ipairs(HOSTED_EVENT_CODES) do
    ScriptHost:AddWatchForCode(code, code, syncHostedFromBase)
    ScriptHost:AddWatchForCode(code.."_hosted", code.."_hosted", syncBaseFromHosted)
end

-- Vanilla Item Location Syncs
for _, code in ipairs(HOSTED_VANILLA_CODES) do
    ScriptHost:AddWatchForCode(code, code, syncHostedFromBase)
    ScriptHost:AddWatchForCode(code.."_hosted", code.."_hosted", syncBaseFromHosted)
end

-- Goal Counters
for code, hunt in pairs(HUNT_COUNTERS) do
    local function update()
        updateHuntCounter(code)
    end
    for name, option in pairs(LIST_CODES[hunt.list].values) do
        ScriptHost:AddWatchForCode(code .. "_" .. name, hunt.event .. name, update)
        ScriptHost:AddWatchForCode(code .. "_" .. option, option, update)
    end
    ScriptHost:AddWatchForCode(code .. "_required", hunt.required, update)
    update()
end

-- Hunt Event Icons
for event, item in pairs(HUNT_EVENTS) do
    local function update()
        item:updateIcon()
    end
    ScriptHost:AddWatchForCode(item.code, event, update)
    ScriptHost:AddWatchForCode(item.code .. "_option", item.option, update)
end

-- Debug
--ScriptHost:AddWatchForCode("debug", "*", debug)
--ScriptHost:AddOnLocationSectionChangedHandler("debug", debug)
