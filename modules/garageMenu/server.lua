if not ESX then ESX = exports['es_extended']:getSharedObject() end
RegisterNetEvent('police:spawnVehicle', function(vehModel, x, y, z, h)
    print('Spawn vehicle: ' .. vehModel .. ' at ' .. x .. ', ' .. y .. ', ' .. z)
    local xPlayer = ESX.GetPlayerFromId(source)
    if not xPlayer or not xPlayer.job?.name or not xPlayer.job.name == "police" then
        return
    end

    ESX.OneSync.SpawnVehicle(vehModel, vector3(x, y, z), h, {}, function() end)
end)
