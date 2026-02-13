data:extend({
    {
        type = "technology",
        name = "solid-steam-power",
        icon = "__fun-age__/graphics/technology/solid-steam-power.png",
        icon_size = 64,
        unit = {
            count = 200,
            time = 30,
            ingredients = {
                { "automation-science-pack", 1 },
                { "dark-green-science-pack", 1 },
            },
        },
        prerequisites = {
            "dark-green-science-pack",
        },
        effects = {
            { type = "unlock-recipe", recipe = "solid-steam-engine" },
        },
    },
    {
        type = "technology",
        name = "widget-2",
        icon = "__fun-age__/graphics/technology/widget-2.png",
        icon_size = 64,
        unit = {
            count = 50,
            time = 30,
            ingredients = {
                { "automation-science-pack", 1 },
                { "dark-green-science-pack", 1 },
            },
        },
        prerequisites = {
            "dark-green-science-pack",
            "widget-1",
        },
        effects = {
            { type = "unlock-recipe", recipe = "widget-1" },
        },
    },
})