-- TODO: order/subgroup

data:extend({
    {
        type = "recipe",
        name = "unboiler",
        category = "crafting",
        ingredients = {
            { type = "item", name = "boiler", amount = 1 },
            { type = "item", name = "copper-plate", amount = 20 },
        },
        results = {
            { type = "item", name = "unboiler", amount = 1 },
        },
        enabled = false,
    },
    {
        type = "recipe",
        name = "solid-steam",
        category = "unboiling",
        ingredients = {
            { type = "fluid", name = "steam", amount = 60 },
        },
        results = {
            { type = "item", name = "solid-steam", amount = 1 },
        },
        energy_required = 4,
        enabled = false,
    },
})