-- TODO:
--  * Special corpse graphics?
--  * Frozen patch?

local boiler = table.deepcopy(data.raw.boiler.boiler)
local unboiler_fluid_boxes = { boiler.fluid_box }
unboiler_fluid_boxes[1].production_type = "input"
unboiler_fluid_boxes[1].pipe_connections[1].flow_direction = "input"
unboiler_fluid_boxes[1].filter = nil
local unboiler_anim = {}
for _, dir in pairs({"north", "east", "south", "west"}) do
    unboiler_anim[dir] = boiler.pictures[dir].structure
    unboiler_anim[dir].layers[1].filename = "__fun-age__/graphics/entity/unboiler/" .. dir .. ".png"
end

data:extend({
    {
        type = "assembling-machine",
        name = "unboiler",
        circuit_wire_max_distance = 9,
        energy_usage = "450kW",
        crafting_speed = 1,
        crafting_categories = { "unboiling" },
        minable = {
            mining_time = 0.2,
            result = "unboiler",
        },
        icon = "__fun-age__/graphics/icons/unboiler.png",
        icon_size = 64,
        max_health = 500,
        module_slots = 4,
        allowed_effects = { "speed", "consumption", "pollution", "quality" },
        energy_source = {
            type = "burner",
            fuel_inventory_size = 1,
            burnt_inventory_size = 3,
            emissions_per_minute = {
                ["pollution"] = 5,
            },
            light_flicker = boiler.energy_source.light_flicker,
            smoke = boiler.energy_source.smoke,
        },
        fluid_boxes = unboiler_fluid_boxes,
        graphics_set = {
            animation = unboiler_anim,
        },
        collision_box = boiler.collision_box,
        selection_box = boiler.selection_box,
        corpse = "boiler-remnants",
        dying_explosion = "boiler-explosion",
        damaged_trigger_effect = {
            type = "create-entity",
            entity_name = "spark-explosion",
            damage_type_filters = "fire",
            offsets = {
                {
                    0,
                    1,
                },
            },
            offset_deviation = {
                {
                    -0.5,
                    -0.5,
                },
                {
                    0.5,
                    0.5,
                },
            },
        },
        flags = {
            "placeable-player",
            "player-creation",
        },
        open_sound = {
            filename = "__base__/sound/open-close/steam-open.ogg",
            volume = 0.57,
        },
        resistances = {
            {
                type = "fire",
                percent = -90,
            },
            {
                type = "explosion",
                percent = 30,
            },
            {
                type = "impact",
                percent = 30,
            },
        },
        water_reflection = {
            orientation_to_variation = true,
            pictures = {
                filename = "__base__/graphics/entity/boiler/boiler-reflection.png",
                variation_count = 4,
                height = 32,
                width = 28,
                scale = 5,
                shift = {
                    0.15625,
                    0.9375
                },
                priority = "extra-high",
            }
        },
    },
})