data:extend({
    {
        type = "item",
        name = "oil-patch",
        subgroup = "raw-resource",
        -- TODO: Order
        icon = "__base__/graphics/icons/crude-oil-resource.png",
        icon_size = 64,
        stack_size = 1,
        place_result = "crude-oil",
        flags = {
            "not-stackable"
        },
        fuel_category = "chemical",
        fuel_value = "250MJ",
        fuel_acceleration_multiplier = 0.5,
        fuel_top_speed_multiplier = 2,
    },
})