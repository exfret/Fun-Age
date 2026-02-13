data:extend({
    {
        type = "recipe",
        name = "greenhouse",
        subgroup = "medium-green",
        -- TODO: order
        ingredients = {
            { type = "item", name = "electronic-circuit", amount = 25 },
            { type = "item", name = "wood", amount = 10 },
        },
        results = {
            { type = "item", name = "greenhouse", amount = 1 },
        },
        enabled = false,
    },
    {
        type = "recipe",
        name = "color-separation-green",
        -- Other color separations will go in their own subgroup, but this goes in green
        subgroup = "medium-green",
        -- TODO: order
        category = "green",
        ingredients = {
            { type = "item", name = "solid-steam", amount = 1 },
        },
        results = {
            { type = "fluid", name = "distilled-green", amount = 20 },
        },
        energy_required = 2,
        enabled = false,
        allow_productivity = true,
    },
})