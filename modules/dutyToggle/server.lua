local Config = ModuleConfig['dutyToggle']
RegisterNetEvent('op-pol:duty', function()
    local _source = source
    local xPlayer = ESX.GetPlayerFromId(_source)
    if not xPlayer or xPlayer.job then return end

    if not xPlayer.job.name == Config.onDutyJob and xPlayer.job.name == Config.offDutyJob then
        return
    end

    if xPlayer.job.name == Config.onDutyJob then
        xPlayer.setJob(Config.offDutyJob, xPlayer.job.grade)
        notify.info('Je bent nu uit dienst', _source)
    elseif xPlayer.job.name == Config.offDutyJob then
        xPlayer.setJob(Config.onDutyJob, xPlayer.job.grade)
        notify.info('Je bent nu in dienst', _source)
    end
end)
