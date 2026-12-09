local variant = Tracker.ActiveVariantUID

-- Items
Tracker:AddItems("items/events.jsonc")
Tracker:AddItems("items/events_hosted.json")
Tracker:AddItems("items/items.json")
Tracker:AddItems("items/items_hosted.json")
Tracker:AddItems("items/settings.json")
Tracker:AddItems("items/tools.json")
Tracker:AddItems("items/trainers.jsonc")
--Tracker:AddItems("items/pokemon.json")
--Tracker:AddItems("items/dexsanity_visibility.json")
--Tracker:AddItems("items/dexsanity_sent.json")

-- Logic
ScriptHost:LoadScript("scripts/logic/utils.lua")
--ScriptHost:LoadScript("scripts/logic/utils_pokemon.lua")
ScriptHost:LoadScript("scripts/logic/logic.lua")
--ScriptHost:LoadScript("scripts/logic/logic_pokemon.lua")
--ScriptHost:LoadScript("scripts/logic/evolution_data.lua")
ScriptHost:LoadScript("scripts/hide_cleared.lua")
ScriptHost:LoadScript("scripts/custom_items.lua")

-- Maps
Tracker:AddMaps("maps/errors.json")
Tracker:AddMaps("maps/maps.json")
--Tracker:AddMaps("maps/pokedex.json")

-- Layout
Tracker:AddLayouts("layouts/settings_popup.json")
Tracker:AddLayouts("layouts/items/items.json")
Tracker:AddLayouts("layouts/items/hm_row_no_tms.json")
Tracker:AddLayouts("layouts/items/story_row_no_propcase.json")
Tracker:AddLayouts("layouts/events.json")
Tracker:AddLayouts("layouts/events/story.json")
Tracker:AddLayouts("layouts/events/top_trainers_off.json")
Tracker:AddLayouts("layouts/events/legendary_hunt_off.json")
Tracker:AddLayouts("layouts/submaps.json")
--Tracker:AddLayouts("layouts/inlogic/inlogic_new.json")
--Tracker:AddLayouts("layouts/pokedex.json")
Tracker:AddLayouts("layouts/tabs_single.jsonc")
Tracker:AddLayouts("layouts/tracker.jsonc")
Tracker:AddLayouts("layouts/broadcast.json")
Tracker:AddLayouts("layouts/quick_settings.jsonc")
--Tracker:AddLayouts("layouts/dexsearch.json")

-- Locations
Tracker:AddLocations("locations/access.jsonc")
Tracker:AddLocations("locations/overworldmap.jsonc")
--Tracker:AddLocations("locations/pokedex.json")
--Tracker:AddLocations("locations/dexsanity.json")

-- AutoTracking for Poptracker
require("scripts/autotracking/archipelago")
require("scripts/toggles")
require("scripts/watches")
