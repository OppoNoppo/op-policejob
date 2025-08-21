local Config = ModuleConfig['handCuffs']
local isCuffed = false
local threadRunning = false

local isFivem = cache.game == 'fivem'
local controls = {
    INPUT_LOOK_LR = 1,
    INPUT_LOOK_UD = 2,
    INPUT_SPRINT = 21,
    INPUT_AIM = 25,
    INPUT_MOVE_LR = 30,
    INPUT_MOVE_UD = 31,
    INPUT_DUCK = 36,
    INPUT_VEH_MOVE_LEFT_ONLY = 63,
    INPUT_VEH_MOVE_RIGHT_ONLY = 64,
    INPUT_VEH_ACCELERATE = 71,
    INPUT_VEH_BRAKE = 72,
    INPUT_VEH_EXIT = 75,
    INPUT_VEH_MOUSE_CONTROL_OVERRIDE = 100,
    INPUT_JUMP = 22,
}


local function CuffedThread()
    notify.debug('CuffedThread started')
    --- Change states
    threadRunning = true
    exports.ox_inventory:closeInventory()
    LocalPlayer.state.invBusy = true          --- Inventory open state (F2)
    LocalPlayer.state.invHotkeys = false      --- Inventory hotKeys (TAB)
    TriggerEvent('ox_inventory:disarm', true) --- Disarm the player
    exports["lb-phone"]:ToggleDisabled(true)  --- Disable phone
    exports.ox_target:disableTargeting(true)  --- Disable targeting

    --- Game logic
    SetEnableHandcuffs(PlayerPedId(), true) --- Set Cuffs ped flag (Some scripts rely on this)

    while isCuffed do
        Wait(1)

        --- Disable Sprinting, Attacking, Driving
        DisableControlAction(0, controls.INPUT_SPRINT, true)
        DisableControlAction(0, controls.INPUT_VEH_MOVE_LEFT_ONLY, true)
        DisableControlAction(0, controls.INPUT_VEH_MOVE_RIGHT_ONLY, true)
        DisableControlAction(0, controls.INPUT_VEH_ACCELERATE, true)
        DisableControlAction(0, controls.INPUT_VEH_BRAKE, true)
        DisableControlAction(0, controls.INPUT_VEH_EXIT, true)
        DisableControlAction(0, controls.INPUT_AIM, true)
        DisablePlayerFiring(cache.playerId, true)


        if not LocalPlayer.state.invBusy or LocalPlayer.state.invHotkeys then
            LocalPlayer.state.invBusy = true
            LocalPlayer.state.invHotkeys = false
        end
    end

    notify.debug('CuffedThread stopped')

    if threadRunning then
        threadRunning = false
    end

    LocalPlayer.state.invBusy = false         --- Inventory open state (F2)
    LocalPlayer.state.invHotkeys = true       --- Inventory hotKeys (TAB)
    exports["lb-phone"]:ToggleDisabled(false) --- phone
    exports.ox_target:disableTargeting(false) --- Enable targeting

    --- Game logic
    SetEnableHandcuffs(PlayerPedId(), false) --- Remove Cuffs ped flag (Some scripts rely on this)
end

--- Loop to check if player is still playing the animation when cuffed
--- If not, play the animation again
local function AnimLoop()
    notify.debug('AnimLoop thread started')
    while isCuffed and threadRunning do
        Wait(100)

        local playerPed = PlayerPedId()
        if not (IsPedRagdoll(playerPed) or IsPedGettingUp(playerPed)) and not IsEntityPlayingAnim(playerPed, 'mp_arresting', 'idle', 3) then
            TaskPlayAnim(playerPed, 'mp_arresting', 'idle', 8.0, -8, -1, 49, 0.0, false, false, false)
        end
    end
end

local function ToggleCuffs(state)
    notify.debugDevider(1)
    notify.debug('ToggleCuffs: ' .. tostring(state))
    notify.debug('Current State: ' .. tostring(isCuffed))
    isCuffed = state
    notify.debug('New State: ' .. tostring(isCuffed))
    notify.debug('Thread Status: ' .. tostring(threadRunning))
    if state then
        RequestAnimDict('mp_arresting')
        while not HasAnimDictLoaded('mp_arresting') do Wait(0) end

        if not threadRunning then
            CreateThread(CuffedThread)
            CreateThread(AnimLoop)
        end
    else
        Wait(100)
        notify.debugDevider(1)
        notify.debug('Stopping Cuffed Thread')
        notify.debug('Stopping Anim Loop')
        notify.debug('Thread Status: ' .. tostring(threadRunning))
        notify.debug('Current State: ' .. tostring(isCuffed))
        RemoveAnimDict('mp_arresting')
        StopAnimTask(PlayerPedId(), 'mp_arresting', 'idle', 2.0)
    end
end

RegisterNetEvent('esx-policejob:syncCuffed', function(cuffed)
    Wait(100)
    notify.debugDevider(1)
    notify.debug('Cuffed: ' .. tostring(cuffed))
    notify.debug('Player Server ID: ' .. tostring(GetPlayerServerId(PlayerId())))
    notify.debug('Thread Status: ' .. tostring(threadRunning))
    notify.debug('PlayerState: ' .. tostring(GlobalState.CuffedPlayers[ESX.PlayerData.identifier]))
    notify.debug('GlobalState Data:' .. json.encode(GlobalState.CuffedPlayers))
    if cuffed then
        if not threadRunning then
            ToggleCuffs(true)
        end
    else
        if threadRunning then
            ToggleCuffs(false)
        end
    end
end)

--- Function for client Loading
function Handcuffs()
    CreateThread(function()
        while true do
            Wait(500)
            if GlobalState.CuffedPlayers[ESX.PlayerData.identifier] then
                if not threadRunning then
                    ToggleCuffs(true)
                end
            else
                if threadRunning then
                    ToggleCuffs(false)
                end
            end
        end
    end)
end
