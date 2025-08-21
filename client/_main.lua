ESX = exports['es_extended']:getSharedObject()
Client = {}

CreateThread(function()
    while not shared.init do
        notify.print('Waiting for shared init')
        Wait(100)
    end

    Client.Outfits = data('outfits')
    Handcuffs()
    if ESX.PlayerData.job and ESX.PlayerData.job.name == 'police' then
        Client:InitPolice()
    end
end)

AddEventHandler('esx:setJob', function(job)
    ESX.PlayerData.job = job

    if job.name == 'police' then
        Client:InitPolice()
    else
        Client:RemovePolice()
    end
end)

AddEventHandler('esx:playerLoaded', function(xPlayer, skin)
    ESX.PlayerData = xPlayer

    if xPlayer.job and xPlayer.job.name == 'police' then
        Client:InitPolice()
    elseif Client.Loaded then
        Client:RemovePolice()
    end
end)

function Client:InitPolice()
    if ESX.PlayerData.job.name == 'police' then
        Client.Loaded = true
        --- Initialize all modules
        KleedKamer()
        Garage()
        PersonalLocker_Init()
        Duty()
        Evidence()
        Armoury()
    end
end

function Client:RemovePolice()
    if ESX.PlayerData.job.name ~= 'police' then
        --- Unload all modules that have no automatic unloading
        --- e.g. Zones as they will keep having a thread running to check if the player has the job
        PersonalLocker_Remove()
        Evidence_Remove()
        Armoury_Remove()
        Duty_Remove()
        Client.Loaded = false
    end
end
