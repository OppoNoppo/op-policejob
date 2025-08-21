local Config = ModuleConfig['personalLocker']
local LockerZones = {}

function PersonalLocker_Init()
    if not Config.boxCoords or not Config.boxSize or not Config.boxRotation then
        return
    end

    local zone = exports.ox_target:addBoxZone({
        name = "police_personal-locker",
        coords = Config.boxCoords,
        size = Config.boxSize,
        rotation = Config.boxRotation,
        options = {
            {
                name = 'op-pol:personal-locker',
                icon = 'fa-solid fa-user',
                label = 'Persoonlijke Kluis',
                groups = { ['police'] = 0 },
                onSelect = function(data)
                    exports.ox_inventory:openInventory('stash', 'police_personal-locker')
                end,
            }
        }
    })

    if zone then
        table.insert(LockerZones, zone)
    end
end

function PersonalLocker_Remove()
    for _, zone in ipairs(LockerZones) do
        if zone then
            exports.ox_target:removeBoxZone(zone)
        end
    end

    LockerZones = {}
end
