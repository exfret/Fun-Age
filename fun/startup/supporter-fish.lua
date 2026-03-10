local constants = require("cfg.constants")
local supporters = require("cfg.supporters")

local supporter_fish = {}

supporter_fish.spawn = function()
    storage.supporter_fish = {}

    for _, supporter in pairs(supporters.names) do
        local name = supporters.to_id(supporter)
        local min_dist = constants.supporter_fish_min_dist
        local max_dist = constants.supporter_fish_max_dist

        -- Find place to spawn fish until success
        while true do
            local random_chunk = {x = math.random(-max_dist, max_dist), y = math.random(-max_dist, max_dist)}
            -- Only spawn fish sufficiently far away
            if not (math.abs(random_chunk.x) < min_dist and math.abs(random_chunk.y) < min_dist) then
                storage.supporter_fish[name] = game.surfaces.nauvis.create_entity({
                    name = name,
                    position = {
                        x = 32 * random_chunk.x + 16,
                        y = 32 * random_chunk.y + 16,
                    },
                })
                rendering.draw_text({
                    text = supporter,
                    surface = "nauvis",
                    target = storage.supporter_fish[name],
                    color = { 1, 1, 1 }, -- White
                    scale = 3,
                    alignment = "center",
                })
                break
            end
        end
    end
end

return supporter_fish