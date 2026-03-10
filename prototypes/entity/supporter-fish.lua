local supporters = require("cfg.supporters")

for _, supporter in pairs(supporters.names) do
    local fish = table.deepcopy(data.raw.fish.fish)
    fish.name = supporters.to_id(supporter)
    -- localised_name is appropriate here since the names are not language-dependent and dynamically generated
    fish.localised_name = supporter
    fish.pictures[1] = {
        filename = "__fun-age__/graphics/entity/supporter-fish/supporter-fish.png",
        height = 32,
        width = 32,
        scale = 10,
        priority = "extra-high",
    }
    fish.pictures[2] = nil
    for x = 1, 2 do
        for y = 1, 2 do
            fish.collision_box[x][y] = fish.collision_box[x][y] * 5
            fish.selection_box[x][y] = fish.selection_box[x][y] * 10
        end
    end
    fish.collision_mask = {
        layers = {
            player = true,
        },
    }
    fish.minable = nil
    fish.max_health = 100000
    fish.autoplace = nil
    fish.loot = {
        {
            item = "character-corpse",
        },
        {
            item = "raw-fish",
            count_min = 123,
            count_max = 987,
        },
        {
            item = "fish-2",
            count_min = 66,
            count_max = 126,
        },
        {
            item = "fish-3",
            count_min = 24,
            count_max = 52,
        },
        {
            item = "fish-4",
            count_min = 3,
            count_max = 30,
        },
        {
            item = "fish-5",
            count_min = 2,
            count_max = 12,
        },
        {
            item = "fish-6",
            count_min = 1,
            count_max = 3,
        },
        {
            item = "fish-7",
            probability = 0.5,
            count_min = 1,
            count_max = 2,
        },
        {
            item = "fish-8",
            probability = 0.2,
        },
    }
    data:extend({
        fish
    })
end