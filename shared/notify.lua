notify = {}

function notify.debug(string)
    if shared.debug then
        print('[^4' .. shared.resourceName .. '^0] ' .. string .. ' ^0(^4Debug^0)')
    end
end

function notify.debugDevider(amount)
    if not amount then amount = 1 end
    if shared.debug then
        for i = 1, amount do
            print('[^4' .. shared.resourceName .. '^0] ^4### <<<----------------->>> ### ^0(^4Debug^0)')
        end
    end
end

function notify.debugClear()
    if shared.debug then
        for i = 1, 30 do
            print('[^4' .. shared.resourceName .. '^0]  ^0(^4Debug^0)')
        end
    end
end

function notify.error(string, source)
    print('[^4' .. shared.resourceName .. '^0] ' .. string .. ' ^0(^1Error^0)')
    if not IsDuplicityVersion() then
        -- filter all ^0-^9 colors out of description
        string = string:gsub('%^%d', '')
        lib.notify({ type = 'error', description = string })
    elseif source then
        TriggerClientEvent('ox_lib:notify', source, { type = 'error', text = string })
    end
end

function notify.success(string, source)
    print('[^4' .. shared.resourceName .. '^0] ' .. string .. ' ^0(^2Success^0)')
    if not IsDuplicityVersion() then
        -- filter all ^0-^9 colors out of description
        string = string:gsub('%^%d', '')
        lib.notify({ type = 'success', description = string })
    elseif source then
        TriggerClientEvent('ox_lib:notify', source, { type = 'success', text = string })
    end
end

function notify.info(string, source)
    print('[^4' .. shared.resourceName .. '^0] ' .. string .. ' ^0(^3Info^0)')
    if not IsDuplicityVersion() then
        -- filter all ^0-^9 colors out of description
        string = string:gsub('%^%d', '')
        lib.notify({ type = 'inform', description = string })
    elseif source then
        TriggerClientEvent('ox_lib:notify', source, { type = 'inform', text = string })
    end
end

function notify.warning(string, source)
    print('[^4' .. shared.resourceName .. '^0] ' .. string .. ' ^0(^4Warning^0)')
    if not IsDuplicityVersion() then
        -- filter all ^0-^9 colors out of description
        string = string:gsub('%^%d', '')
        lib.notify({ type = 'warning', description = string })
    elseif source then
        TriggerClientEvent('ox_lib:notify', source, { type = 'warning', text = string })
    end
end

function notify.log(string)
    print('[^4' .. shared.resourceName .. '^0] ' .. string .. ' ^0(^5Log^0)')
end

function notify.print(string, source)
    print('[^4' .. shared.resourceName .. '^0] ' .. string .. ' ^0(^7Print^0)')
end
