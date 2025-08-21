shared = {}

shared.init = false
shared.resourceName = GetCurrentResourceName()
shared.debug = SharedCfg.debug or false
shared.version = GetResourceMetadata(shared.resourceName, 'version', 0)
shared.defaultLanguage = SharedCfg.defaultLanguage or 'nl'

CreateThread(function()
    while type(shared.Language) ~= 'table' do
        print('waiting for languages')
        Wait(100)
    end
    notify.print('Language has been loaded.')

    if shared.debug then
        notify.debug('^1DEBUG MODE ENABLED^7')
    end

    notify.debug('^2' .. shared.resourceName .. '^7 v' .. shared.version .. ' loaded^7')
    shared.init = true
end)
