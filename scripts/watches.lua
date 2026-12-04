-- Standard Handlers
Archipelago:AddClearHandler("clear handler", onClear)
Archipelago:AddItemHandler("item handler", onItem)
Archipelago:AddLocationHandler("location handler", onLocation)
Archipelago:AddSetReplyHandler("notify handler", onNotify)
Archipelago:AddRetrievedHandler("notify launch handler", onNotify)
Archipelago:AddBouncedHandler("map handler", onMap)

-- Layout Watches
ScriptHost:AddWatchForCode("splitmap", "splitmap", toggle_splitmap)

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

-- Debug
--ScriptHost:AddWatchForCode("debug", "*", debug)
--ScriptHost:AddOnLocationSectionChangedHandler("debug", debug)
