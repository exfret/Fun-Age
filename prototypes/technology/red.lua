data:extend({
    {
        type = "technology",
        name = "mercy",
        icon = "__fun-age__/graphics/technology/mercy.png",
        icon_size = 600,
        unit = {
            count = 5,
            time = 10,
            ingredients = {
                { "automation-science-pack", 1 },
            },
        },
        prerequisites = {
            "automation-science-pack",
        },
        effects = {
            { type = "laboratory-productivity", modifier = 0.01 },
        },
    },
    {
        type = "technology",
        name = "light-green-science-pack",
        icon = "__fun-age__/graphics/technology/light-green-science-pack.png",
        icon_size = 64,
        unit = {
            count = 75,
            time = 5,
            ingredients = {
                { "automation-science-pack", 1 },
            },
        },
        prerequisites = {
            "automation-science-pack",
        },
        effects = {
            { type = "unlock-recipe", recipe = "light-green-science-pack" },
        },
        essential = true,
    },
})