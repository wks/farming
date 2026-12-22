-- This file contains Asuna-specific changes.
-- This file is loaded late, after all other lua files are evaluated.

print("[farming] Begin Asuna-specific late changes...")

function farming.asuna.register_decoration(crop, steps, alt_source)
    local biomes = asuna.features.crops[crop]
    if not biomes then
        return
    end

    local decor
    if alt_source then
        decor = alt_source
    else
        decor = {}
        for i = 0, (steps > 4 and 2 or 0) do
            decor[i + 1] = "farming:" .. crop .. "_" .. (steps - i)
        end
    end

    local chars = { crop:byte() }
    local seed = 11111
    for _, c in ipairs(chars) do
        seed = seed + c
    end
    seed = seed + #crop

    core.register_decoration(biomes.inject_decoration({
        name = "farming:" .. crop,
        deco_type = "simple",
        place_on = "group:soil",
        sidelen = 8,
        noise_params = {
            offset = -0.4125,
            scale = 0.3575,
            spread = { x = 14, y = 14, z = 14 },
            seed = seed,
            octaves = 2,
            persist = 0.62,
            lacunarity = 0.675,
        },
        y_max = 31000,
        y_min = 1,
        decoration = decor,
    }))
end

farming.asuna.register_decoration("artichoke", 5)
farming.asuna.register_decoration("asparagus", 5)
farming.asuna.register_decoration("beans", 5, "farming:beanbush")
farming.asuna.register_decoration("beetroot", 5)
farming.asuna.register_decoration("blackberry", 4)
farming.asuna.register_decoration("blueberry", 4)
farming.asuna.register_decoration("cabbage", 6)
farming.asuna.register_decoration("carrot", 8)
farming.asuna.register_decoration("chili", 8)
-- farming.asuna.register_decoration("coffee", 5)
-- farming.asuna.register_decoration("corn", 8)
farming.asuna.register_decoration("cotton", 8)
farming.asuna.register_decoration("cucumber", 4)
farming.asuna.register_decoration("eggplant", 4)
farming.asuna.register_decoration("garlic", 5)
farming.asuna.register_decoration("ginger", 5)
farming.asuna.register_decoration("grapes", 8, "farming:grapebush")
farming.asuna.register_decoration("hemp", 7)
-- No farming:kiwi_tree
farming.asuna.register_decoration("lettuce", 5)
farming.asuna.register_decoration("melon", 8)
farming.asuna.register_decoration("mint", 4)
farming.asuna.register_decoration("onion", 5)
farming.asuna.register_decoration("parsley", 5)
farming.asuna.register_decoration("pea", 5)
farming.asuna.register_decoration("pepper", 7)
farming.asuna.register_decoration("pineapple", 8)
farming.asuna.register_decoration("potato", 3)
farming.asuna.register_decoration("pumpkin", 8)
farming.asuna.register_decoration("raspberry", 4)
farming.asuna.register_decoration("rhubarb", 3)
farming.asuna.register_decoration("rice", 8)
farming.asuna.register_decoration("soy", 7)
farming.asuna.register_decoration("spinach", 4)
farming.asuna.register_decoration("strawberry", 7)
farming.asuna.register_decoration("sunflower", 8)
farming.asuna.register_decoration("tomato", 8)
farming.asuna.register_decoration("vanilla", 8)
farming.asuna.register_decoration("wheat", 8)

print("[farming] End Asuna-specific late changes.")
