--- Taken snippet from overextended https://github.com/overextended/ox_inventory/blob/main/init.lua#L148C1-L168C4
local function languageComponent(language)
    local file = ('language/english/%s.lua'):format(language)
    local datafile = LoadResourceFile(shared.resourceName, file)
    local path = ('@@%s/%s'):format(shared.resourceName, file)

    if not datafile then
        warn(('no datafile found at path %s'):format(path:gsub('@@', '')))
        return {}
    end

    local func, err = load(datafile, path)

    if not func or err then
        return warn(('error loading datafile at path %s: %s'):format(path:gsub('@@', ''), err))
    end

    return func()
end

local langData = {}

for _, component in ipairs(SharedCfg.languageLoadingOrder) do
    langData[component] = languageComponent(component)
end

return langData
