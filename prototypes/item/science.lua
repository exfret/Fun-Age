-- TODO: Modify other science pack's orderings and try to get light/medium/dark green in the right spot of the lab

-- This is deepcopied below, so no need for a deepcopy here
local automation_pack = data.raw.tool["automation-science-pack"]

data:extend({
    {
        type = "tool",
        name = "light-green-science-pack",
        subgroup = "light-green",
        order = "b[science]-b[light-green]",
        icon = "__fun-age__/graphics/icons/light-green-science-pack.png",
        icon_size = 64,
        stack_size = 200,
        durability = 1,
        pick_sound = table.deepcopy(automation_pack.pick_sound),
        drop_sound = table.deepcopy(automation_pack.drop_sound),
        custom_tooltip_fields = {
            {
                name = { "fun-mode-funtoids.greenosity" },
                value = { "fun-mode-funtoids.98.9%" },
            },
        },
    },
    {
        type = "tool",
        name = "dark-green-science-pack",
        subgroup = "dark-green",
        order = "b[science]-d[dark-green]",
        icon = "__fun-age__/graphics/icons/dark-green-science-pack.png",
        icon_size = 64,
        stack_size = 200,
        durability = 1,
        pick_sound = table.deepcopy(automation_pack.pick_sound),
        drop_sound = table.deepcopy(automation_pack.drop_sound),
        custom_tooltip_fields = {
            {
                name = { "fun-mode-funtoids.greenosity" },
                value = { "fun-mode-funtoids.100.9%" },
            },
        },
    },
})