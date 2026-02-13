-- TODO: order/subgropu

data:extend({
    {
        type = "recipe",
        name = "widget-1",
        category = "advanced-crafting",
        ingredients = {
            { type = "item", name = "iron-stick", amount = 2 },
            { type = "item", name = "iron-gear-wheel", amount = 2 },
            { type = "item", name = "steel-plate", amount = 1 },
        },
        results = {
            { type = "item", name = "widget-1", amount = 1 },
        },
        energy_required = 5,
        enabled = false,
        allow_productivity = true,
    },
    {
        type = "recipe",
        name = "widget-2",
        category = "advanced-crafting",
        ingredients = {
            { type = "item", name = "battery", amount = 1 },
            { type = "item", name = "copper-cable", amount = 2 },
        },
        results = {
            { type = "item", name = "widget-2", amount = 1 },
        },
        energy_required = 5,
        enabled = false,
        allow_productivity = true,
    },
    -- TODO: Other widgets
})