local GaragePoints = {}
local GarageVehicleSpotPoints = {}
local GarageMenuOpen = false
local Config = ModuleConfig['garageMenu']

local function spawnVehicle(vehicleKey)
    local vehicleData = Config.vehicles[vehicleKey]
    if not vehicleData then
        notify.error('Voertuig niet gevonden')
        return
    end

    local playerPed = PlayerPedId()
    local vehModel = vehicleKey

    for i, _ in ipairs(Config.vehicleSpawnPoints) do
        if ESX.Game.IsSpawnPointClear(vector3(Config.vehicleSpawnPoints[i].x, Config.vehicleSpawnPoints[i].y, Config.vehicleSpawnPoints[i].z), 1.0) then
            TriggerServerEvent('police:spawnVehicle', vehModel, Config.vehicleSpawnPoints[i].x,
                Config.vehicleSpawnPoints[i].y, Config.vehicleSpawnPoints[i].z, Config.vehicleSpawnPoints[i].w)
            return
        end
        if i == #Config.vehicleSpawnPoints then notify.info('Geen lege plekken over') end
    end
end

local function populateGarageMenu()
    local options = {}

    local vehicles = Config.vehicles
    if not vehicles or type(vehicles) ~= 'table' then
        notify.error('Geen voertuigen gevonden')
        return
    end

    for vehicleKey, vehicleData in pairs(vehicles) do
        if vehicleData.minGrade >= (ESX.PlayerData.job?.grade or 0) or
            vehicleData.maxGrade <= (ESX.PlayerData.job?.grade or 0) then
            goto continue
        end

        if vehicleData.label and type(vehicleData) == 'table' then
            table.insert(options, {
                title = vehicleData.label,
                icon = 'car',
                onSelect = function()
                    ---@ TODO: Spawn vehicle
                    spawnVehicle(vehicleKey)
                    GarageMenuOpen = false
                end
            })
        end

        ::continue::
    end

    return options
end

local function GarageMenu()
    if GarageMenuOpen then
        return
    end

    if not Config.vehicles or type(Config.vehicles) ~= 'table' then
        notify.error('Geen Autos gevonden')
        return
    end

    GarageMenuOpen = true
    local s, options = pcall(populateGarageMenu)
    print('GarageMenu', s, options)


    lib.registerContext({
        id = 'pol_garage',
        title = 'Garage',
        options = options,
    })

    lib.showContext('pol_garage')
    return
end

function Garage()
    for _, marker in ipairs(Config.markers) do
        local point = lib.points.new({
            id = 'pol_garage-' .. _,
            coords = vector3(marker.x, marker.y, marker.z),
            distance = 5,
        })

        function point:nearby()
            if GarageMenuOpen then
                Wait(500)
                return
            end

            if not ESX.PlayerData.job.name == 'police' then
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
                        'Druk op ~g~E~w~ om de garage te gebruiken')
                    if IsControlJustReleased(0, 38) then
                        pcall(GarageMenu)
                    end
                end
            else
                Wait(500)
            end
        end

        GaragePoints[#GaragePoints + 1] = point
    end

    for _, vehicleSpot in ipairs(Config.vehicleSpawnPoints) do
        local point = lib.points.new({
            id = 'pol_garage_vehicle-' .. _,
            coords = vector3(vehicleSpot.x, vehicleSpot.y, vehicleSpot.z),
            distance = 5,
        })

        function point:nearby()
            local IsPedInAnyVehicle = IsPedInAnyVehicle(PlayerPedId(), false)
            if GarageMenuOpen then
                Wait(500)
                return
            end

            if not ESX.PlayerData.job.name == 'police' then
                point:remove()
                return
            end

            if not IsPedInAnyVehicle then
                Wait(500)
                return
            end

            if self.currentDistance <= 5.0 then
                DrawMarker(20, self.coords.x, self.coords.y, self.coords.z,
                    0.0, 0.0, 0.0,
                    0.0,
                    0.0, 0.0, 0.25, 0.25,
                    235, 35, 143, 255, false, false, 2, true, nil, nil, false)
                if self.currentDistance < 3.0 then
                    drawText(self.coords.x, self.coords.y,
                        self.coords.z + 0.25,
                        'Druk op ~g~E~w~ om het voertuig te verwijderen')
                    if IsControlJustReleased(0, 38) then
                        local vehicle = GetVehiclePedIsIn(PlayerPedId(), false)
                        if vehicle and vehicle ~= 0 then
                            TaskLeaveVehicle(PlayerPedId(), vehicle, 0)
                            Wait(2000)
                            DeleteVehicle(vehicle)
                        else
                            notify.error('Geen voertuig gevonden')
                        end
                    end
                end
            else
                Wait(500)
            end
        end

        GarageVehicleSpotPoints[#GarageVehicleSpotPoints + 1] = point
    end
end

--- 73 178 181
--- 235 35 143
