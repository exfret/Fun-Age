data:extend({
    {
        type = "technology",
        name = "unboiling",
        icon = "__fun-age__/graphics/technology/unboiling.png",
        icon_size = 64,
        unit = {
            count = 50,
            time = 15,
            ingredients = {
                { "automation-science-pack", 1 },
                { "light-green-science-pack", 1 },
            },
        },
        prerequisites = {
            "light-green-science-pack",
        },
        effects = {
            { type = "unlock-recipe", recipe = "unboiler" },
            { type = "unlock-recipe", recipe = "solid-steam" },
        },
    },
    {
        type = "technology",
        name = "widget-1",
        icon = "__fun-age__/graphics/technology/widget-1.png",
        icon_size = 64,
        unit = {
            count = 50,
            time = 15,
            ingredients = {
                { "automation-science-pack", 1 },
                { "light-green-science-pack", 1 },
            },
        },
        prerequisites = {
            "light-green-science-pack",
        },
        effects = {
            { type = "unlock-recipe", recipe = "widget-1" },
        },
    },
})