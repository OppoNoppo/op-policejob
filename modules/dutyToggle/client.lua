local Config = ModuleConfig['dutyToggle']
local DutyZones = {}

function Duty()
    if not Config.boxCoords or not Config.boxSize or not Config.boxRotation then
        return
    end



    local zone = exports.ox_target:addBoxZone({
        name = "police_duty",
        coords = Config.boxCoords,
        size = Config.boxSize,
        rotation = Config.boxRotation,
        drawSprite = false,
        options = {
            {
                name = 'op-pol:duty',
                icon = 'fa-solid fa-user',
                label = 'Dienst beheren',
                groups = { ['police'] = 0, ['offpolice'] = 0 },
                onSelect = function(data)
                    TriggerServerEvent('op-pol:duty')
                end,
            }
        }
    })

    if zone then
        table.insert(DutyZones, zone)
    end
end

function Duty_Remove()
    for _, zone in ipairs(DutyZones) do
        if zone then
            exports.ox_target:removeBoxZone(zone)
        end
    end

    DutyZones = {}
end
