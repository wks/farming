-- This file contains Asuna-specific changes.
-- This file is loaded late, after all other lua files are evaluated.

print("[farming] Begin Asuna-specific late changes...")

-- Decorate with the value instead of key_1, key_2, ...
local alt_sources = {
    beans = "beanbush",
    grapes = "grapebush",
}

local function get_alt_source(crop)
    local alt_source = alt_sources[crop]
    if alt_source then
        return "farming:" .. alt_source
    else
        return nil
    end
end

-- "farming:key" is the key in `farming.registered_plants`
local reg_keys = {
    blueberry = "blueberries",
    chili = "chili_pepper",
    cocoa = "cocoa_beans",
    peas = "pea_pod",
    raspberry = "raspberries",
    soy = "soy_pod",
}

local function get_reg_key(crop)
    local reg_key = reg_keys[crop] or crop
    return "farming:" .. reg_key
end

function farming.asuna.register_decoration(crop)
    local biomes = asuna.features.crops[crop]
    if not biomes then
        return
    end

    local alt_source = get_alt_source(crop)

    local decor
    if alt_source then
        decor = alt_source
    else
        decor = {}
        local reg_key = get_reg_key(crop)
        local steps = farming.registered_plants[reg_key].steps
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

print("[farming] End Asuna-specific late changes.")
