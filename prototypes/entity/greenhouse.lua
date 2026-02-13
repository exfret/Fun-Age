local pipe_picture = {
    north = util.empty_sprite(),
    east = util.empty_sprite(),
    south = {
        filename = "__Krastorio2Assets__/buildings/pipe-patch/pipe-patch.png",
        priority = "high",
        width = 55,
        height = 50,
        scale = 0.5,
        shift = { 0.01, -0.58 },
    },
    west = util.empty_sprite(),
}

data:extend({
    {
        type = "assembling-machine",
        name = "greenhouse",
        circuit_wire_max_distance = 9,
        energy_usage = "144kW",
        crafting_speed = 1,
        crafting_categories = { "green" },
        minable = {
            mining_time = 0.7,
            result = "greenhouse",
        },
        icon = "__Krastorio2Assets__/icons/entities/greenhouse.png",
        icon_size = 64,
        max_health = 500,
        module_slots = 3,
        allowed_effects = { "speed", "consumption", "pollution", "productivity", "quality" },
        energy_source = {
            type = "electric",
            usage_priority = "secondary-input",
            emission_per_minut = {
                ["pollution"] = -5,
            },
        },
        collision_box = {
            { -3.25, -3.25 },
            { 3.25, 3.25 },
        },
        selection_box = {
            { -3.5, -3.5 },
            { 3.5, 3.5 },
        },
        corpse = "random-pipes-remnant",
        dying_explosion = "big-explosion",
        fast_replaceable_group = "greenhouse",
        flags = { "placeable-neutral", "placeable-player", "player-creation" },
        fluid_boxes = {
            {
                production_type = "output",
                pipe_picture = pipe_picture,
                volume = 1000,
                pipe_connections = {
                    { flow_direction = "output", position = { 0, -3 }, direction = defines.direction.north },
                },
            },
            {
                production_type = "input",
                pipe_picture = pipe_picture,
                volume = 1000,
                pipe_connections = {
                    { flow_direction = "input", position = { 3, 0 }, direction = defines.direction.east },
                },
            },
            {
                production_type = "input",
                pipe_picture = pipe_picture,
                volume = 1000,
                pipe_connections = {
                    { flow_direction = "input", position = { 0, 3 }, direction = defines.direction.south },
                },
            },
            {
                production_type = "output",
                pipe_picture = pipe_picture,
                volume = 1000,
                pipe_connections = {
                    { flow_direction = "output", position = { -3, 0 }, direction = defines.direction.west },
                },
            },
        },
        graphics_set = {
            animation = {
                layers = {
                    {
                        filename = "__Krastorio2Assets__/buildings/greenhouse/greenhouse.png",
                        priority = "high",
                        scale = scale,
                        width = 512,
                        height = 512,
                        frame_count = 1,
                    },
                    {
                        filename = "__Krastorio2Assets__/buildings/greenhouse/greenhouse-sh.png",
                        priority = "high",
                        scale = scale,
                        width = 512,
                        height = 512,
                        shift = { 0.32, 0 },
                        frame_count = 1,
                        draw_as_shadow = true,
                    },
                },
            },
            working_visualisations = {
                {
                    draw_as_light = true,
                    animation = {
                        filename = "__Krastorio2Assets__/buildings/greenhouse/greenhouse-light.png",
                        scale = scale,
                        width = 512,
                        height = 512,
                        frame_count = 1,
                        repeat_count = 10,
                        animation_speed = 0.35,
                    },
                },
                {
                    animation = {
                        filename = "__Krastorio2Assets__/buildings/greenhouse/greenhouse-working.png",
                        scale = scale,
                        width = 512,
                        height = 512,
                        frame_count = 10,
                        line_length = 5,
                        animation_speed = 0.35,
                    },
                },
            },
        },
        icons_positioning = {
            {
                inventory_index = defines.inventory.furnace_modules,
                shift = { 0, 1 },
            },
        },
        working_sound = {
            filename = "__Krastorio2Assets__/sounds/buildings/greenhouse.ogg",
            volume = 0.75,
            idle_sound = { filename = "__base__/sound/idle1.ogg" },
            aggregation = {
                max_count = 3,
                remove = false,
                count_already_playing = true,
            },
        },
        vehicle_impact_sound = { filename = "__base__/sound/car-metal-impact.ogg", volume = 0.65 },
        custom_tooltip_fields = {
            {
                name = { "fun-mode-funtoids.greenosity" },
                value = { "fun-mode-funtoids.99%" },
            },
        },
    },
    {
        type = "corpse",
        name = "random-pipes-remnant",
        icon = "__Krastorio2Assets__/icons/entities/remnants-icon.png",
        icon_size = 64,
        flags = { "placeable-neutral", "building-direction-8-way", "not-on-map" },
        selection_box = {
            { -4, -4 },
            { 4, 4 },
        },
        tile_width = 3,
        tile_height = 3,
        selectable_in_game = false,
        subgroup = "remnants",
        order = "z[remnants]-a[generic]-b[big]",
        final_render_layer = "remnants",
        remove_on_tile_placement = false,
    },
})