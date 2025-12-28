local isScoreboardVisible = false
local updateThread = nil
local configSent = false

-- Send config to NUI
local function sendConfigToNUI()
    if configSent then return end

    SendNUIMessage({
        action = 'setConfig',
        config = {
            position = Config.Position,
            size = Config.Size,
            theme = Config.Theme,
            pingThresholds = Config.PingThresholds,
            effects = Config.Effects,
            text = Config.Text,
            spacing = Config.Spacing,
            advanced = Config.Advanced
        }
    })

    configSent = true
end

-- Toggle scoreboard visibility
local function toggleScoreboard(show)
    isScoreboardVisible = show
    SetNuiFocus(false, false)

    -- Send config on first show
    if show and not configSent then
        sendConfigToNUI()
    end

    SendNUIMessage({
        action = 'toggle',
        show = show
    })

    if show then
        -- Start update loop
        if not updateThread then
            updateThread = true
            Citizen.CreateThread(function()
                while isScoreboardVisible do
                    TriggerServerEvent('djv_scoreboard:requestUpdate')
                    Citizen.Wait(Config.UpdateInterval)
                end
                updateThread = nil
            end)
        end
    end
end

-- Keybind to toggle scoreboard (hold to show, release to hide)
RegisterCommand('+djv_scoreboard', function()
    toggleScoreboard(true)
end, false)
RegisterCommand('-djv_scoreboard', function()
    toggleScoreboard(false)
end, false)

-- Get key name from control ID for keymapping
local keyNames = {
    [57] = 'F10', [166] = 'F5', [167] = 'F6', [168] = 'F7',
    [169] = 'F8', [170] = 'F9', [311] = 'K', [20] = 'Z'
}
local keyName = keyNames[Config.ToggleKey] or 'F10'
RegisterKeyMapping('+djv_scoreboard', 'Hold to show Scoreboard', 'keyboard', keyName)

-- Receive scoreboard data from server
RegisterNetEvent('djv_scoreboard:updateData')
AddEventHandler('djv_scoreboard:updateData', function(data)
    SendNUIMessage({
        action = 'update',
        data = data
    })
end)

-- Command to toggle scoreboard (alternative to keybind)
RegisterCommand('scoreboard', function()
    toggleScoreboard(not isScoreboardVisible)
end, false)
