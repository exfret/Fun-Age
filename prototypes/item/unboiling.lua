local boiler_sound = data.raw.item.boiler.pick_sound
local steam = data.raw.fluid.steam

data:extend({
    {
        type = "item",
        name = "unboiler",
        subgroup = "energy",
        -- TODO: order
        icon = "__fun-age__/graphics/icons/unboiler.png",
        icon_size = 64,
        stack_size = 50,
        pick_sound = boiler_sound,
        drop_sound = boiler_sound,
    },
    {
        type = "item",
        name = "solid-steam",
        subgroup = "unboiling",
        order = "a[solid-steam]",
        icon = steam.icon,
        icon_size = steam.icon_size,
        stack_size = 200,
    },
})