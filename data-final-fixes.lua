local path = "__drilltiers__"

--Schall Stuff--
if mods["SchallAlienTech"] and data.raw["technology"]["DTuranium-cladding"] then
    data.raw["technology"]["DTuranium-cladding"].hidden = true
end

if mods["SchallAlienTech"] and data.raw["recipe"]["Schall-uranium-mining-drill"] then

local schall = data.raw["technology"]["Schall-uranium-mining-drill"]
local cladding = data.raw["technology"]["DTuranium-cladding"]
local replace_schall = mods["SchallAlienTech"] and schall and cladding and #cladding.effects > 0

if replace_schall then
    for _, effect in pairs(cladding.effects) do
        table.insert(schall.effects, table.deepcopy(effect))
    end
    cladding.hidden = true
    end
end

--Hide Schall Drill--

if mods["SchallAlienTech"] and data.raw["mining-drill"]["Schall-uranium-mining-drill"] then
    data.raw["mining-drill"]["Schall-uranium-mining-drill"].hidden = true
    data.raw["mining-drill"]["Schall-uranium-mining-drill"].next_upgrade = nil
end

if mods["SchallAlienTech"] and data.raw["mining-drill"]["electric-mining-drill"] then
    data.raw["mining-drill"]["electric-mining-drill"].next_upgrade = "DTheavy-drill"
end

if mods["SchallAlienTech"] and data.raw["item"]["Schall-uranium-mining-drill"] then
    data.raw["item"]["Schall-uranium-mining-drill"].hidden = true
end

if mods["SchallAlienTech"] and data.raw["recipe"]["Schall-uranium-mining-drill"] then
    data.raw["recipe"]["Schall-uranium-mining-drill"].hidden = true
end

if data.raw["item"]["electric-mining-drill"] then
    data.raw["item"]["electric-mining-drill"].icon = path.."/graphics/icon/electric-mining-drill1.png"
end

if data.raw["recipe"]["electric-mining-drill"] then
    data.raw["recipe"]["electric-mining-drill"].icon = path.."/graphics/icon/electric-mining-drill1.png"
end

if data.raw["technology"]["electric-mining-drill"] then
    data.raw["technology"]["electric-mining-drill"].icon = path.."/graphics/technology/mining-productivity.png"
    data.raw["technology"]["electric-mining-drill"].icon_size = 128
end

if data.raw["furnace"]["electric-furnace"] then
    data.raw["furnace"]["electric-furnace"].crafting_speed = 2.5
end