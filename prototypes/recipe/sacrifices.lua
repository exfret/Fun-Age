local constants = require("cfg/constants")

data:extend({
    -- Friend sacrifices
    {
        type = "recipe",
        name = "sacrifice-peperos",
        subgroup = "friend-sacrifices",
        -- TODO: Order
        icon = "__fun-age__/graphics/icons/sacrifices/peperos.png",
        icon_size = 64,
        category = "crafting-by-hand",
        ingredients = {},
        results = {
            { type = "item", name = "research-productivity", amount = constants.sacrifices_bonus_peperos },
        },
        energy_required = 20,
        enabled = false,
    },
    -- TODO: Sacrifice exfret
    -- Normal sacrifices
    {
        type = "recipe",
        name = "sacrifice-steel-plate",
        subgroup = "normal-sacrifices",
        -- TODO: Order
        -- TODO: New icon that's green
        category = "crafting-by-hand",
        ingredients = {
            { type = "item", name = "steel-plate", amount = 1000 },
        },
        results = {
            { type = "item", name = "research-productivity", amount = constants.sacrifices_bonus_steel_plate },
        },
        energy_required = 5,
        enabled = false,
    },
    {
        type = "recipe",
        name = "sacrifice-oil-patch",
        subgroup = "normal-sacrifices",
        -- TODO: Order
        icon = "__fun-age__/graphics/icons/sacrifices/crude-oil.png",
        icon_size = 64,
        category = "crafting-by-hand",
        ingredients = {
            { type = "item", name = "oil-patch", amount = 10 },
        },
        results = {
            { type = "item", name = "research-productivity", amount = constants.sacrifices_bonus_crude_oil },
        },
        energy_required = 5,
        enabled = false,
    },
    {
        type = "recipe",
        name = "sacrifice-explosives",
        subgroup = "normal-sacrifices",
        -- TODO: Order
        icon = "__fun-age__/graphics/icons/sacrifices/explosives.png",
        icon_size = 64,
        category = "crafting-by-hand",
        ingredients = {
            { type = "item", name = "explosives", amount = 100 },
        },
        results = {
            { type = "item", name = "research-productivity", amount = constants.sacrifices_bonus_explosives },
        },
        energy_required = 0.1,
        enabled = false,
    },
    {
        type = "recipe",
        name = "sacrifice-logistic-robot",
        subgroup = "normal-sacrifices",
        -- TODO: Order
        icon = "__fun-age__/graphics/icons/sacrifices/logistic-robot.png",
        icon_size = 64,
        category = "crafting-by-hand",
        ingredients = {
            { type = "item", name = "logistic-robot", amount = 1000 },
        },
        results = {
            { type = "item", name = "research-productivity", amount = constants.sacrifices_bonus_logistic_robot },
        },
        energy_required = 5,
        enabled = false,
    },
    -- TODO: More advanced sacrifices
    -- Fish combining
    {
        type = "recipe",
        name = "fish-glue",
        subgroup = "fish-merging",
        -- TODO: order
        ingredients = {
            { type = "item", name = "seahorse", amount = 1 },
        },
        results = {
            { type = "item", name = "fish-glue", amount = 2},
        },
        energy_required = 1,
        enabled = false,
        allow_decomposition = false,
        allow_productivity = true,
    },
    {
        type = "recipe",
        name = "fish-2",
        subgroup = "fish-merging",
        -- TODO: Order
        ingredients = {
            { type = "item", name = "raw-fish", amount = 2 },
        },
        results = {
            { type = "item", name = "fish-2", amount = 1 },
        },
        energy_required = 1,
        enabled = false,
    },
    {
        type = "recipe",
        name = "fish-2",
        subgroup = "fish-merging",
        -- TODO: Order
        ingredients = {
            { type = "item", name = "raw-fish", amount = 2 },
        },
        results = {
            { type = "item", name = "fish-2", amount = 1 },
        },
        energy_required = 1,
        enabled = false,
    },
    {
        type = "recipe",
        name = "fish-3",
        subgroup = "fish-merging",
        -- TODO: Order
        ingredients = {
            { type = "item", name = "fish-2", amount = 2 },
            { type = "item", name = "copper-cable", amount = 1 },
        },
        results = {
            { type = "item", name = "fish-3", amount = 1 },
        },
        energy_required = 1,
        enabled = false,
    },
    {
        type = "recipe",
        name = "fish-4",
        subgroup = "fish-merging",
        -- TODO: Order
        ingredients = {
            { type = "item", name = "fish-3", amount = 2 },
            { type = "item", name = "stone", amount = 1 },
        },
        results = {
            { type = "item", name = "fish-4", amount = 1 },
        },
        energy_required = 1,
        enabled = false,
    },
    {
        type = "recipe",
        name = "fish-5",
        subgroup = "fish-merging",
        -- TODO: Order
        category = "crafting-with-fluid",
        ingredients = {
            { type = "item", name = "fish-4", amount = 2 },
            { type = "fluid", name = "distilled-green", amount = 25 },
        },
        results = {
            { type = "item", name = "fish-5", amount = 1 },
        },
        energy_required = 1,
        enabled = false,
    },
    {
        type = "recipe",
        name = "fish-6",
        subgroup = "fish-merging",
        -- TODO: Order
        ingredients = {
            { type = "item", name = "fish-5", amount = 2 },
            { type = "item", name = "fish-glue", amount = 1 },
        },
        results = {
            { type = "item", name = "fish-6", amount = 1 },
        },
        energy_required = 1,
        enabled = false,
    },
    -- TODO: More creative fish tiers past 6
    -- TODO/Idea: A fish tier that requires launching one tier into space and then combining
    -- TODO: Auto-create fish sacrifices in data-updates based on items in fish subgroup
    -- TODO: Put raw-fish into fish subgroup
})