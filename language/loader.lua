--- Taken snippet from overextended https://github.com/overextended/ox_inventory/blob/main/init.lua#L148C1-L168C4
local function language(language)
    local file = ('language/%s/main.lua'):format(language)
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

if IsDuplicityVersion() then
    shared.Language = language(shared.defaultLanguage)
else
    if GetResourceKvpString('language') then
        shared.Language = language(GetResourceKvpString('language'))
    else
        shared.Language = language(shared.defaultLanguage)
    end
end
