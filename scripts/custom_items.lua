-- palex00 here. I am out of my depth.
-- I am cannibalising FRLG's custom lua items with Vyneras' permission.

ScriptHost:LoadScript("scripts/custom_items/class.lua")
ScriptHost:LoadScript("scripts/custom_items/custom_item.lua")
ScriptHost:LoadScript("scripts/custom_items/trainersanity.lua")
ScriptHost:LoadScript("scripts/custom_items/tmhm_hunt.lua")
ScriptHost:LoadScript("scripts/custom_items/hunt_event.lua")
--ScriptHost:LoadScript("scripts/custom_items/inlogic.lua")

TRAINERS = TrainersanityNumber()
TMHM_HUNT = TmhmHunt()

HUNT_EVENTS = {}
for _, target in ipairs({
    {"event_defeat_ghetsis", "opt_top_trainers_ghetsis", "Defeat Ghetsis"},
    {"event_defeat_cynthia", "opt_top_trainers_cynthia", "Defeat Cynthia"},
    {"event_defeat_hugh", "opt_top_trainers_hugh", "Defeat Hugh"},
    {"event_defeat_alder", "opt_top_trainers_alder", "Defeat Alder"},
    {"event_defeat_gamefreak_morimoto", "opt_top_trainers_gamefreak_morimoto", "Defeat GAME FREAK Morimoto"},
    {"event_defeat_gamefreak_nishino", "opt_top_trainers_gamefreak_nishino", "Defeat GAME FREAK Nishino"},
    {"event_defeat_n", "opt_top_trainers_n", "Defeat N"},
    {"event_defeat_colress", "opt_top_trainers_colress", "Defeat Colress"},
    {"event_defeat_league_rematch", "opt_top_trainers_league_rematch", "Defeat the League Rematch"},
    {"event_defeat_benga", "opt_top_trainers_benga", "Defeat Benga"},
    {"event_catch_volcarona", "opt_legendary_hunt_volcarona", "Defeat or Catch Volcarona"},
    {"event_catch_haxorus", "opt_legendary_hunt_haxorus", "Defeat or Catch Haxorus"},
    {"event_catch_cobalion", "opt_legendary_hunt_cobalion", "Defeat or Catch Cobalion"},
    {"event_catch_virizion", "opt_legendary_hunt_virizion", "Defeat or Catch Virizion"},
    {"event_catch_terrakion", "opt_legendary_hunt_terrakion", "Defeat or Catch Terrakion"},
    {"event_catch_kyurem", "opt_legendary_hunt_kyurem", "Defeat or Catch Kyurem"},
    {"event_catch_zekrom_reshiram", "opt_legendary_hunt_zekrom_reshiram", "Defeat or Catch Zekrom/Reshiram"},
    {"event_catch_mesprit", "opt_legendary_hunt_mesprit", "Defeat or Catch Mesprit"},
    {"event_catch_azelf", "opt_legendary_hunt_azelf", "Defeat or Catch Azelf"},
    {"event_catch_uxie", "opt_legendary_hunt_uxie", "Defeat or Catch Uxie"},
    {"event_catch_heatran", "opt_legendary_hunt_heatran", "Defeat or Catch Heatran"},
    {"event_catch_cresselia", "opt_legendary_hunt_cresselia", "Defeat or Catch Cresselia"},
    {"event_catch_regirock", "opt_legendary_hunt_regirock", "Defeat or Catch Regirock"},
    {"event_catch_registeel_regice", "opt_legendary_hunt_registeel_regice", "Defeat or Catch Registeel/Regice"},
    {"event_catch_latios_latias", "opt_legendary_hunt_latios_latias", "Defeat or Catch Latios/Latias"},
}) do
    HUNT_EVENTS[target[1]] = HuntEvent(target[1], target[2], target[3])
end