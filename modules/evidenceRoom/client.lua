local Config = ModuleConfig['evidenceRoom']
local EvidenceZones = {}

function Evidence()
    if not Config.boxCoords or not Config.boxSize or not Config.boxRotation then
        return
    end

    local zone = exports.ox_target:addBoxZone({
        name = "police_evidence",
        coords = Config.boxCoords,
        size = Config.boxSize,
        rotation = Config.boxRotation,
        drawSprite = false,
        options = {
            {
                name = 'op-pol:evidence',
                icon = 'fa-solid fa-user',
                label = 'Persoonlijke Kluis',
                groups = { ['police'] = 0 },
                onSelect = function(data)
                    exports.ox_inventory:openInventory('policeevidence')
                end,
            }
        }
    })

    if zone then
        table.insert(EvidenceZones, zone)
    end
end

function Evidence_Remove()
    for _, zone in ipairs(EvidenceZones) do
        if zone then
            exports.ox_target:removeBoxZone(zone)
        end
    end

    EvidenceZones = {}
end
