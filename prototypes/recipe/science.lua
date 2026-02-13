data:extend({
    {
        type = "recipe",
        name = "light-green-science-pack",
        ingredients = {
            { type = "item", name = "electronic-circuit", amount = 1},
        },
        results = {
            { type = "item", name = "light-green-science-pack", amount = 1 },
        },
        energy_required = 6,
        enabled = false,
        allow_productivity = true,
    },
    {
        type = "recipe",
        name = "dark-green-science-pack",
        category = "green",
        ingredients = {
            -- TODO: Green rail signals spoil to yellow to red, back to green; only green/normal can be used here
            { type = "item", name = "rail-signal", amount = 1 },
            { type = "item", name = "logistic-science-pack", amount = 1},
            { type = "fluid", name = "distilled-green", amount = 1},
        },
        results = {
            { type = "item", name = "light-green-science-pack", amount = 1 },
        },
        energy_required = 6,
        enabled = false,
        allow_productivity = true,
    },
})