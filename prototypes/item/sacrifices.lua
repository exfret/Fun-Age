local fish2 = table.deepcopy(data.raw.capsule["raw-fish"])
fish2.name = "fish-2"
local fish3 = table.deepcopy(data.raw.capsule["raw-fish"])
fish3.name = "fish-3"
local fish4 = table.deepcopy(data.raw.capsule["raw-fish"])
fish4.name = "fish-4"
local fish5 = table.deepcopy(data.raw.capsule["raw-fish"])
fish5.name = "fish-5"
local fish6 = table.deepcopy(data.raw.capsule["raw-fish"])
fish6.name = "fish-6"
local fish7 = table.deepcopy(data.raw.capsule["raw-fish"])
fish7.name = "fish-7"
local fish8 = table.deepcopy(data.raw.capsule["raw-fish"])
fish8.name = "fish-8"

data:extend({
    {
        type = "item",
        name = "research-productivity",
        subgroup = "other",
        icon = "__fun-age__/graphics/icons/research-productivity.png",
        icon_size = 64,
        stack_size = 100,
        hidden = true,
    },
    {
        type = "item",
        name = "character-corpse",
        subgroup = "raw-resource",
        -- TODO: Order
        icon = "__fun-age__/graphics/icons/character-corpse.png",
        icon_size = 64,
        stack_size = 10,
    },
    {
        type = "item",
        name = "fish-glue",
        subgroup = "fish-merging",
        -- TODO: order (should come first)
        icon = "__fun-age__/graphics/icons/fish-glue.png",
        icon_size = 64,
        stack_size = 50,
    },
    fish2,
    fish3,
    fish4,
    fish5,
    fish6,
    fish7,
    fish8,
})