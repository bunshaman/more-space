data:extend{
    {   -- Global Scale
        name = 'global-scale',
        localised_name = {"", "[color=red]", "Global Scale", "[/color]", {"mod-setting-name.global-scale"}},
        setting_type = 'startup',
        type = 'double-setting',
        order = 'a',
        default_value = 10,
        minimum_value = 0.00001,
        maximum_value = 4294967295
    }, 
    
    { -- Individual Routes. If you are adding mod compatibility, you need to add a setting for each route.
        name = 'nauvis-vulcanus',
        setting_type = 'startup',
        type = 'int-setting',
        order = 'aa',
        default_value = 15000,
        minimum_value = 1,
        maximum_value = 4294967295
    }, {
        name = 'nauvis-gleba',
        setting_type = 'startup',
        type = 'int-setting',
        order = 'ab',
        default_value = 15000,
        minimum_value = 1,
        maximum_value = 4294967295
    }, {
        name = 'nauvis-fulgora',
        setting_type = 'startup',
        type = 'int-setting',
        order = 'ac',
        default_value = 15000,
        minimum_value = 1,
        maximum_value = 4294967295
    }, {
        name = 'vulcanus-gleba',
        setting_type = 'startup',
        type = 'int-setting',
        order = 'ad',
        default_value = 15000,
        minimum_value = 1,
        maximum_value = 4294967295
    }, {
        name = 'gleba-fulgora',
        setting_type = 'startup',
        type = 'int-setting',
        order = 'ae',
        default_value = 15000,
        minimum_value = 1,
        maximum_value = 4294967295
    }, {
        name = 'gleba-aquilo',
        setting_type = 'startup',
        type = 'int-setting',
        order = 'af',
        default_value = 30000,
        minimum_value = 1,
        maximum_value = 4294967295
    }, {
        name = 'fulgora-aquilo',
        setting_type = 'startup',
        type = 'int-setting',
        order = 'ag',
        default_value = 30000,
        minimum_value = 1,
        maximum_value = 4294967295
    }, {
        name = 'aquilo-solar-system-edge',
        setting_type = 'startup',
        type = 'int-setting',
        order = 'ah',
        default_value = 100000,
        minimum_value = 1,
        maximum_value = 4294967295
    }, {
        name = 'solar-system-edge-shattered-planet',
        setting_type = 'startup',
        type = 'int-setting',
        order = 'ai',
        default_value = 4000000,
        minimum_value = 1,
        maximum_value = 4294967295
    }
}


--[[ Modded Planets... SCRAPPING THIS, WOULD BE A LOTTTT OF WORK TO MAINTAIN FOR ALL POSSIBLE PLANET MODS IN THE FUTURE, SORRY Y'ALL
local space_connections = {}

if mods["maraxsis"] then
    table.insert(space_connections, {name="vulcanus-maraxsis", from="vulcanus", to="maraxsis", length=20000, order = "baa"})
    table.insert(space_connections, {name="fulgora-maraxsis", from="fulgora", to="maraxsis", length=20000, order = "bab"})
end

for _, route in pairs(space_connections) do
    data:extend{
        { -- Individual Paths
        name = route.name,
        setting_type = 'startup',
        type = 'int-setting',
        order = route.order,
        default_value = route.length,
        minimum_value = 1,
        maximum_value = 4294967295
    }
}
end

]]--