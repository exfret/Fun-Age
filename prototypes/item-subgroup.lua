data:extend({
    -- Intermediate products
    {
        type = "item-subgroup",
        name = "unboiling",
        group = "intermediate-products",
        -- TODO: order
    },
    {
        type = "item-subgroup",
        name = "widgets",
        -- TODO: order (should be somewhere around ga)
        group = "intermediate-products",
    },
    -- Green
    {
        type = "item-subgroup",
        name = "green-production",
        group = "green",
        order = "a[buildings]-a[production]",
    },
    {
        type = "item-subgroup",
        name = "light-green",
        group = "green",
        order = "b[intermediates]-a[light]",
    },
    {
        type = "item-subgroup",
        name = "medium-green",
        group = "green",
        order = "b[intermediates]-b[medium]",
    },
    {
        type = "item-subgroup",
        name = "dark-green",
        group = "green",
        order = "d[intermediates]-c[dark]",
    },
    {
        type = "item-subgroup",
        name = "radioactive-green",
        group = "green",
        order = "c[radioactive]",
    },
    -- Sacrifices
    {
        type = "item-subgroup",
        name = "friend-sacrifices",
        group = "sacrifices",
        -- TODO: Order
    },
    {
        type = "item-subgroup",
        name = "normal-sacrifices",
        group = "sacrifices",
        -- TODO: Order
    },
    {
        type = "item-subgroup",
        name = "fish-merging",
        group = "sacrifices",
        -- TODO: Order
    },
})