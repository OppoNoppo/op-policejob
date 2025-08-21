local Config = ModuleConfig['handCuffs']

local function Cuff(source, data)
    notify.print('Cuffing player ' .. data.target)
    local _source = source
    local xPlayer = ESX.GetPlayerFromId(_source)
    local targetPlayer = ESX.GetPlayerFromId(data.target)
    if not xPlayer or not targetPlayer then return end

    if not data.cuffType or not Config.HandcuffTypes[data.cuffType] then
        notify.error('Invalid cuff type', _source)
        return
    end

    local cuffType = Config.HandcuffTypes[data.cuffType]
    if cuffType.Job and xPlayer.job.name ~= cuffType.Job then
        notify.error('You are not allowed to use this cuff type', _source)
        return
    end

    --- Check if user actually has the item
    if not xPlayer.getInventoryItem(data.cuffType) then
        notify.error('You do not have the required item', _source)
        return
    end

    if GlobalState.CuffedPlayers[tostring(targetPlayer.identifier)] then
        notify.error('This player is already cuffed', _source)
        return
    end

    local CuffedPlayers = GlobalState.CuffedPlayers
    if not CuffedPlayers then
        CuffedPlayers = {}
    end

    CuffedPlayers[tostring(targetPlayer.identifier)] = true
    GlobalState.CuffedPlayers = CuffedPlayers

    notify.success('Player has been cuffed', _source)
    notify.debug('Cuffed: ' .. tostring(targetPlayer.identifier))
    TriggerClientEvent('esx-policejob:syncCuffed', targetPlayer.source, true)
    return
end

local function unCuff(source, data)
    notify.print('Uncuffing player ' .. data.target)
    local _source = source
    local xPlayer = ESX.GetPlayerFromId(_source)
    local targetPlayer = ESX.GetPlayerFromId(data.target)
    if not xPlayer or not targetPlayer then return end

    if not data.cuffType or not Config.HandcuffTypes[data.cuffType] then
        notify.error('Invalid cuff type', _source)
        return
    end

    local cuffType = Config.HandcuffTypes[data.cuffType]
    if cuffType.Job and xPlayer.job.name ~= cuffType.Job then
        notify.error('You are not allowed to use this cuff type', _source)
        return
    end

    --- Check if user actually has the item
    if cuffType.RequiredItem and not xPlayer.getInventoryItem(cuffType.RequiredItem) then
        notify.error('You do not have the required item', _source)
        return
    end

    if not GlobalState.CuffedPlayers[tostring(targetPlayer.identifier)] then
        notify.error('This player is not cuffed', _source)
        return
    end

    local CuffedPlayers = GlobalState.CuffedPlayers
    if not CuffedPlayers then
        CuffedPlayers = {}
    end

    CuffedPlayers[tostring(targetPlayer.identifier)] = nil
    GlobalState.CuffedPlayers = CuffedPlayers

    notify.success('Player has been uncuffed', _source)
    TriggerClientEvent('esx-policejob:syncCuffed', targetPlayer.source, false)
    return
end

RegisterNetEvent('esx-policejob:cuffs', function(data)
    local _source = source
    local targetPlayer = ESX.GetPlayerFromId(data.target)
    if not targetPlayer then return end

    if GlobalState.CuffedPlayers[tostring(targetPlayer.identifier)] then
        unCuff(_source, data)
    else
        Cuff(_source, data)
    end
end)

function Handcuffs()
    notify.debug('Handcuffs function called')
    if not GlobalState.CuffedPlayers or type(GlobalState.CuffedPlayers) ~= 'table' then
        GlobalState.CuffedPlayers = {}
    end

    --- Initialize cuffData
    --- Table: user_cuffs
    --- @field identifier: string
    --- @field cuffType: string
end
