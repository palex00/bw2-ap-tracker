local BOOL = {[false] = 0, [true] = 1}

SLOT_CODES = {
    version = {code = "opt_version", mapping = {black2 = 0, white2 = 1}},
    shuffle_badges = {code = "opt_shuffle_badges", mapping = BOOL},
    hidden_items = {code = "opt_hidden_items", mapping = BOOL},
    habitat_list_checks = {code = "opt_habitat_list", mapping = BOOL},
    exclude_postgame_checks = {code = "opt_postgame", mapping = {[false] = 1, [true] = 0}},
    flash_logic = {code = "opt_flash_logic", mapping = BOOL},
    dowsing_machine_logic = {code = "opt_dowsing"},
}

COUNT_CODES = {
    top_trainers_required = "opt_top_trainers_required",
    legendary_hunt_required = "opt_legendary_hunt_required",
}

LIST_CODES = {
    goal = {
        values = {
            ["champion"]        = "opt_goal_champion",
            ["top_trainers"]    = "opt_goal_top_trainers",
            ["legendary_hunt"]  = "opt_goal_legendary_hunt",
        }
    },
    top_trainers_allowed = {
        values = {
            ["ghetsis"]             = "opt_top_trainers_ghetsis",
            ["cynthia"]             = "opt_top_trainers_cynthia",
            ["hugh"]                = "opt_top_trainers_hugh",
            ["alder"]               = "opt_top_trainers_alder",
            ["gamefreak_morimoto"]  = "opt_top_trainers_gamefreak_morimoto",
            ["gamefreak_nishino"]   = "opt_top_trainers_gamefreak_nishino",
            ["n"]                   = "opt_top_trainers_n",
            ["colress"]             = "opt_top_trainers_colress",
            ["league_rematch"]      = "opt_top_trainers_league_rematch",
            ["benga"]               = "opt_top_trainers_benga",
        }
    },
    legendary_hunt_allowed = {
        values = {
            ["volcarona"]           = "opt_legendary_hunt_volcarona",
            ["haxorus"]             = "opt_legendary_hunt_haxorus",
            ["cobalion"]            = "opt_legendary_hunt_cobalion",
            ["virizion"]            = "opt_legendary_hunt_virizion",
            ["terrakion"]           = "opt_legendary_hunt_terrakion",
            ["kyurem"]              = "opt_legendary_hunt_kyurem",
            ["zekrom_reshiram"]     = "opt_legendary_hunt_zekrom_reshiram",
            ["mesprit"]             = "opt_legendary_hunt_mesprit",
            ["azelf"]               = "opt_legendary_hunt_azelf",
            ["uxie"]                = "opt_legendary_hunt_uxie",
            ["heatran"]             = "opt_legendary_hunt_heatran",
            ["cresselia"]           = "opt_legendary_hunt_cresselia",
            ["regirock"]            = "opt_legendary_hunt_regirock",
            ["registeel_regice"]    = "opt_legendary_hunt_registeel_regice",
            ["latios_latias"]       = "opt_legendary_hunt_latios_latias",
        }
    },
}
