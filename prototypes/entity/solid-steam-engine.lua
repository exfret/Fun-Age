local steam_engine = table.deepcopy(data.raw.generator["steam-engine"])

data:extend({
    {
        type = "burner-generator",
        name = "solid-steam-engine",
        energy_source = {
            type = "electric",
            usage_priority = "secondary-output",
        },
        burner = {
            type = "burner",
            fuel_inventory_size = 1,
            smoke = steam_engine.smoke,
            fuel_categories = { "steam" },
        },
        animation = {
            north = {
                filename = "__fun-age__/graphics/entity/solid-steam-engine/vertical.png",
                height = 391,
                width = 225,
                line_length = 8,
                scale = 0.5,
                frame_count = 32
            },
            south = {
                filename = "__fun-age__/graphics/entity/solid-steam-engine/vertical.png",
                height = 391,
                width = 225,
                line_length = 8,
                scale = 0.5,
                frame_count = 32
            },
            west = {
                filename = "__fun-age__/graphics/entity/solid-steam-engine/horizontal.png",
                height = 257,
                width = 352,
                line_length = 8,
                scale = 0.5,
                frame_count = 32
            },
            east = {
                filename = "__fun-age__/graphics/entity/solid-steam-engine/horizontal.png",
                height = 257,
                width = 352,
                line_length = 8,
                scale = 0.5,
                frame_count = 32
            },
        },
        max_power_output = "3.6MW",
        max_health = 800,
        icon = "__fun-age__/graphics/icons/solid-steam-engine.png",
        icon_size = 64,
        collision_box = {
            { -1.25, -2.35 },
            { 1.25, 2.35 },
        },
        selection_box = {
            { -1.5, -2.5 },
            { 1.5, 2.5 },
        },
        flags = {
            "placeable-player",
            "player-creation"
        },
        minable = {
            mining_time = 0.3,
            result = "solid-steam-engine"
        },
        alert_icon_shift = steam_engine.alert_icon_shift,
        corpse = "steam-engine-remnants",
        dying_explosion = "steam-engine-explosion",
        damaged_trigger_effect = steam_engine.damaged_trigger_effect,
        resistances = steam_engine.resistances,
        working_sound = steam_engine.working_sound,
    },
})