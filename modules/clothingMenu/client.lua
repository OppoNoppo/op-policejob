local KleedKamerPoints = {}
local KleedKamerMenuOpen = false
local Config = ModuleConfig['clothingMenu']

local function convertOutfitToSkinchanger(outfit)
    local mapping = {
        hat         = { skinKey = "helmet", isProp = true },
        mask        = { skinKey = "mask" },
        jackets     = { skinKey = "torso" },
        shirt       = { skinKey = "tshirt" },
        hands       = { skinKey = "arms" },
        decal       = { skinKey = "decals" },
        legs        = { skinKey = "pants" },
        shoes       = { skinKey = "shoes" },
        accessories = { skinKey = "chain" },
        armor       = { skinKey = "bproof" },
        parachute   = { skinKey = "bags" },
        glasses     = { skinKey = "glasses", isProp = true },
    }

    local skinData = {}

    for key, part in pairs(outfit) do
        local map = mapping[key]
        if map then
            local base = map.skinKey
            skinData[base .. "_1"] = part.drawable or 0
            skinData[base .. "_2"] = part.texture or 0
        end
    end

    return skinData
end

local function loadOutfit(outfitKey, gender)
    local ped = PlayerPedId()
    local pedModel = GetEntityModel(ped)
    local outfitData = Client.Outfits[gender][outfitKey]
    if not pedModel == GetHashKey(outfitData.ped) then
        notify.error('Je kan deze outfit niet dragen')
        return
    end

    if ESX.PlayerData.job.grade < outfitData.minGradeLevel or
        ESX.PlayerData.job.grade > outfitData.maxGradeLevel then
        notify.error('Je hebt niet de juiste rang voor deze outfit')
        return
    end

    local outfitClothing = outfitData.outfit
    if outfitData.gradeDependent and type(outfitData.gradeAffect) == 'table' then
        local grade = ESX.PlayerData.job.grade
        if outfitData.gradeAffect[grade] then
            for k, v in pairs(outfitData.gradeAffect[grade]) do
                if v.texture then outfitClothing[k]['texture'] = v.texture end
                if v.drawable then outfitClothing[k]['drawable'] = v.drawable end
            end
        end
    end

    TriggerEvent('skinchanger:getSkin', function(skin)
        if outfitClothing then
            local skinData = convertOutfitToSkinchanger(outfitClothing)
            TriggerEvent('skinchanger:loadClothes', skin, skinData)
        else
            lib.notify({
                title = 'Outfits',
                description = 'Geen outfit gevonden',
                type = 'error'
            })
        end
    end)
end

local function populateOutfitMenu()
    local ped = PlayerPedId()
    local pedModel = GetEntityModel(ped)
    local gender = nil
    if pedModel == `mp_m_freemode_01` then
        gender = 'male'
    else
        gender = 'female'
    end
    local Outfits = Client.Outfits[gender] or {}

    local options = {
        {
            title = 'Burgerkleding',
            description = 'Ga terug naar je burgerkleding',
            icon = 'check',
            onSelect = function()
                ESX.TriggerServerCallback('esx_skin:getPlayerSkin', function(skin)
                    TriggerEvent('skinchanger:loadSkin', skin)
                end)
                KleedKamerMenuOpen = false
            end,
        }
    }

    for outfitKey, outfitData in pairs(Outfits) do
        if outfitData.minGradeLevel > ESX.PlayerData.job.grade or
            outfitData.maxGradeLevel < ESX.PlayerData.job.grade then
            print('test')
            goto continue
        end

        if outfitData.outfit and type(outfitData.outfit) == 'table' then
            table.insert(options, {
                title = outfitData.label,
                description = outfitData.description,
                icon = 'check',
                onSelect = function()
                    loadOutfit(outfitKey, gender)
                    KleedKamerMenuOpen = false
                end,
            })
        end

        ::continue::
    end
    return options
end

local function KleedKamerMenu()
    if KleedKamerMenuOpen then
        return
    end

    if not Client.Outfits or type(Client.Outfits) ~= 'table' then
        notify.error('Geen outfits gevonden')
        return
    end

    KleedKamerMenuOpen = true
    local options = populateOutfitMenu()

    lib.registerContext({
        id = 'pol_kleedkamer',
        title = 'Kleedkamer',
        options = options,
    })

    lib.showContext('pol_kleedkamer')
    return
end

function KleedKamer()
    for _, marker in ipairs(Config.markers) do
        local point = lib.points.new({
            id = 'pol_kleedkamer-' .. _,
            coords = vector3(marker.x, marker.y, marker.z),
            distance = 5,
        })

        function point:nearby()
            if KleedKamerMenuOpen then
                Wait(500)
                return
            end

            if ESX.PlayerData.job.name ~= 'police' then
                point:remove()
                return
            end

            if self.currentDistance <= 3.0 then
                DrawMarker(20, self.coords.x, self.coords.y, self.coords.z,
                    0.0, 0.0, 0.0,
                    0.0,
                    0.0, 0.0, 0.25, 0.25,
                    0.125, 0, 162, 255, 255, false, false, 2, true, nil, nil, false)
                if self.currentDistance < 0.5 then
                    drawText(self.coords.x, self.coords.y,
                        self.coords.z + 0.25,
                        'Druk op ~g~E~w~ om de kleedkamer te gebruiken')
                    if IsControlJustReleased(0, 38) then
                        pcall(KleedKamerMenu)
                    end
                end
            else
                Wait(500)
            end
        end

        KleedKamerPoints[#KleedKamerPoints + 1] = point
    end
end
