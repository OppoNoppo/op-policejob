local outfitIndex = LoadResourceFile(shared.resourceName, 'data/outfits/index.lua')
local Outfits = {}

if outfitIndex then
    local chunk = load(outfitIndex, '@@' .. shared.resourceName .. '/data/outfits/index.lua')
    local index = chunk()

    for gender, outfits in pairs(index) do
        Outfits[gender] = {}

        for _, name in ipairs(outfits) do
            local filePath = ('data/outfits/%s/%s.lua'):format(gender, name)
            local fullPath = ('@@%s/%s'):format(shared.resourceName, filePath)
            local data = LoadResourceFile(shared.resourceName, filePath)

            if not data then
                warn(('❌ Geen outfit-bestand gevonden bij: %s'):format(filePath))
            else
                local func, err = load(data, fullPath)
                if func then
                    local outfitData = func()
                    if outfitData and outfitData.id then
                        Outfits[gender][outfitData.id] = outfitData
                    else
                        warn(('⚠️ Ongeldige outfitdata in %s'):format(filePath))
                    end
                else
                    warn(('❌ Fout bij laden van %s: %s'):format(filePath, err))
                end
            end
        end
    end
else
    warn('❌ Kan outfits index niet laden!')
end

return Outfits
