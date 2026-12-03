function toggle_splitmap()
    if has("splitmap_off") then
        Tracker:AddLayouts("layouts/tabs_single.jsonc")
    elseif has("splitmap_on") then
        Tracker:AddLayouts("layouts/tabs_split.jsonc")
    elseif has("splitmap_reverse") then
        Tracker:AddLayouts("layouts/tabs_reverse.jsonc")
    end
end

--function toggle_inlogic()
--    if inlogic_split() then
--        Tracker:AddLayouts("layouts/inlogic/inlogic_split.json")
--    else
--        Tracker:AddLayouts("layouts/inlogic/inlogic_new.json")
--    end
--end

function syncHostedFromBase(code)
    Tracker:FindObjectForCode(code.."_hosted").Active = Tracker:FindObjectForCode(code).Active
end

function syncBaseFromHosted(code)
    local base = code:gsub("_hosted", "")
    Tracker:FindObjectForCode(base).Active = Tracker:FindObjectForCode(code).Active
end
