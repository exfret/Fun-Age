data:extend({
    {
        type = "technology",
        name = "sacrifices",
        icon = "__fun-age__/graphics/technology/sacrifices.png",
        icon_size = 64,
        unit = {
            count = 50,
            time = 30,
            ingredients = {
                { "automation-science-pack", 1 },
                { "logistic-science-pack", 1 },
            },
        },
        prerequisites = {
            "mercy",
            "logistic-science-pack",
        },
        -- TODO: Populate in data-updates with any recipes of subgroup friend-sacrifices, normal-sacrifices, or fish-sacrifices
        -- TODO: Fish glue etc., and fish combining
        effects = {},
    },
    {
        type = "technology",
        name = "green",
        icon = "__fun-age__/graphics/technology/green.png",
        icon_size = 64,
        unit = {
            count = 200,
            time = 30,
            ingredients = {
                { "logistic-science-pack", 1 },
            },
        },
        prerequisites = {
            "logistic-science-pack",
        },
        effects = {},
    },
    {
        type = "technology",
        name = "dark-green-science-pack",
        icon = "__fun-age__/graphics/technology/dark-green-science-pack.png",
        icon_size = 64,
        unit = {
            count = 125,
            time = 5,
            ingredients = {
                { "automation-science-pack", 1 },
                { "logistic-science-pack", 1 },
            },
        },
        prerequisites = {
            "green",
            "logistic-science-pack",
        },
        effects = {
            { type = "unlock-recipe", recipe = "dark-green-science-pack" },
        },
        essential = true,
    },
})