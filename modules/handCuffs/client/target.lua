exports.ox_target:addGlobalPlayer({
    label = '(ont)Boeien',
    name = 'esx-policejob:handcuff',
    icons = 'fa-solid fa-handcuffs',
    distance = 1.5,
    groups = { ['police'] = 0 },
    onSelect = function(data)
        local targetPlayer = GetPlayerServerId(NetworkGetPlayerIndexFromPed(data.entity))
        if not targetPlayer then return end

        TriggerServerEvent('esx-policejob:cuffs', { target = targetPlayer, cuffType = 'cuffs' })
    end,
})
