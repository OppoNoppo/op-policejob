local Config = ModuleConfig['wapenKamer']
local WapenKamerZones = {}

function Armoury()
    if not Config.boxCoords or not Config.boxSize or not Config.boxRotation then
        return
    end

    local zone = exports.ox_target:addBoxZone({
        name = "police_armory",
        coords = Config.boxCoords,
        size = Config.boxSize,
        rotation = Config.boxRotation,
        drawSprite = false,
        options = {
            {
                name = 'op-pol:armoury',
                icon = 'fa-solid fa-user',
                label = 'Wapen kluis',
                groups = { ['police'] = 0 },
                onSelect = function(data)
                    exports.ox_inventory:openInventory('shop', { type = 'PoliceArmoury', id = 1 })
                end,
            }
        }
    })

    if zone then
        table.insert(WapenKamerZones, zone)
    end
end

function Armoury_Remove()
    for _, zone in ipairs(WapenKamerZones) do
        if zone then
            exports.ox_target:removeBoxZone(zone)
        end
    end

    WapenKamerZones = {}
end
