local path = "__drilltiers__"

if mods["dredgeworks"] then
    if data.raw["recipe"]["seafloor-drill"] then
    data.raw["recipe"]["seafloor-drill"].icon = path.."/graphics/icon/dredgeworks/electric-mining-drill1.png"

    if settings.startup["DTmodified-seafloor"].value then
        data.raw["recipe"]["seafloor-drill"].ingredients ={
            {type = "item", name = "plastic-bar", amount = 6},
            {type = "item", name = "electric-mining-drill", amount = 1},
            {type = "item", name = "pipe", amount = 5},
            {type = "item", name = "pump", amount = 1}
        }
    end
end

    if data.raw["item"]["seafloor-drill"] then
        data.raw["item"]["seafloor-drill"].icon = path.."/graphics/icon/dredgeworks/electric-mining-drill1.png"
    end

    if mods["recycler"] and data.raw["recipe"]["seafloor-drill"] then
        local recycling = require("__recycler__.recycling")
        recycling.generate_recycling_recipe(data.raw["recipe"]["seafloor-drill"])
    end
end
