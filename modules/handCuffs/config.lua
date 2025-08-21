--- @type HandCuffType
--- @table
--- @field Removeable boolean // If true, the cuffs can be removed from the player
--- @field RequiredItem string | false // Item name, false for no item
--- @field Duration number | false // in seconds, false for infinite // W.I.P. this is not used yet
--- @field Job string | false // Job name, false for no job
ModuleConfig['handCuffs'] = {
    HandcuffTypes = {
        ['cuffs'] = {
            Removeable = true,
            RequiredItem = 'cuff_keys',
            Duration = false,
        },
        ['zip_ties'] = {
            Removeable = true,
            RequiredItem = 'scissor',
            Duration = 3600, -- 1 hour in seconds
        },
    }
}
