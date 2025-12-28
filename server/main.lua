-- Handle scoreboard update request
RegisterServerEvent('djv_scoreboard:requestUpdate')
AddEventHandler('djv_scoreboard:requestUpdate', function()
    local _source = source
    local players = GetPlayers()
    local playerList = {}
    local playersToFetch = #players
    local fetchedCount = 0

    -- Function to send data when all names are fetched
    local function sendScoreboardData()
        -- Sort players based on config
        if Config.Advanced.sortByID then
            table.sort(playerList, function(a, b)
                return a.id < b.id
            end)
        end

        -- Limit display if configured
        if Config.MaxPlayersDisplay > 0 and #playerList > Config.MaxPlayersDisplay then
            local limited = {}
            for i = 1, Config.MaxPlayersDisplay do
                table.insert(limited, playerList[i])
            end
            playerList = limited
        end

        local data = {
            players = playerList,
            current = #players,
            max = GetConvarInt('sv_maxclients', 32),
            showIDs = Config.ShowPlayerIDs,
            showPing = Config.ShowPing
        }

        TriggerClientEvent('djv_scoreboard:updateData', _source, data)
    end

    -- Fetch each player's name
    for _, playerId in ipairs(players) do
        local id = tonumber(playerId)
        local ping = GetPlayerPing(id)

        if Config.UseDiscordNames then
            -- Use async method to fetch Discord name
            local success = pcall(function()
                exports['djv_discord']:GetDiscordNameAsync(id, function(discordName)
                    local name = discordName
                    local avatar = nil

                    -- Fallback to FiveM name if Discord name not available
                    if not name and Config.FallbackToFiveMName then
                        name = GetPlayerName(id)
                    end

                    -- Try to get Discord avatar if enabled
                    -- Wait a tiny bit for cache to be populated, then fetch avatar
                    if Config.UseDiscordAvatars then
                        SetTimeout(100, function()
                            local success, avatarResult = pcall(function()
                                return exports['djv_discord']:GetDiscordAvatar(id)
                            end)

                            if success and avatarResult then
                                avatar = avatarResult
                                if Config.Debug then
                                    print('[DJV_SCOREBOARD] Got avatar for player ' .. id .. ': ' .. avatar)
                                end
                            end

                            -- Add player to list with avatar
                            table.insert(playerList, {
                                id = id,
                                name = name or 'Unknown',
                                ping = GetPlayerPing(id),
                                avatar = avatar
                            })

                            fetchedCount = fetchedCount + 1
                            if fetchedCount >= playersToFetch then
                                sendScoreboardData()
                            end
                        end)
                    else
                        -- No avatars, add player immediately
                        table.insert(playerList, {
                            id = id,
                            name = name or 'Unknown',
                            ping = ping,
                            avatar = nil
                        })

                        fetchedCount = fetchedCount + 1
                        if fetchedCount >= playersToFetch then
                            sendScoreboardData()
                        end
                    end
                end)
            end)

            -- If export failed, use fallback immediately
            if not success then
                local name = Config.FallbackToFiveMName and GetPlayerName(id) or 'Unknown'
                table.insert(playerList, {
                    id = id,
                    name = name,
                    ping = ping,
                    avatar = nil
                })

                fetchedCount = fetchedCount + 1
                if fetchedCount >= playersToFetch then
                    sendScoreboardData()
                end
            end
        else
            -- Not using Discord names, use FiveM name directly
            local name = GetPlayerName(id)
            table.insert(playerList, {
                id = id,
                name = name or 'Unknown',
                ping = ping,
                avatar = nil
            })

            fetchedCount = fetchedCount + 1
            if fetchedCount >= playersToFetch then
                sendScoreboardData()
            end
        end
    end

    -- Handle case where there are no players
    if playersToFetch == 0 then
        sendScoreboardData()
    end
end)

-- Preload Discord names when players join (optional optimization)
AddEventHandler('playerConnecting', function()
    local _source = source

    if Config.UseDiscordNames then
        -- Wait for identifiers to load, then preload Discord name
        SetTimeout(2000, function()
            pcall(function()
                exports['djv_discord']:GetDiscordNameAsync(_source, function(name)
                    if name and Config.Debug then
                        print('[DJV_SCOREBOARD] Preloaded Discord name for player ' .. _source .. ': ' .. name)
                    end
                end)
            end)
        end)
    end
end)

-- Info on start
AddEventHandler('onResourceStart', function(resourceName)
    if GetCurrentResourceName() == resourceName then
        print('^2[DJV_SCOREBOARD]^7 Scoreboard started successfully!')

        if Config.UseDiscordNames then
            local discordResourceState = GetResourceState('djv_discord')
            if discordResourceState == 'started' then
                print('^2[DJV_SCOREBOARD]^7 Discord integration enabled (djv_discord is running)')
            else
                print('^3[DJV_SCOREBOARD]^7 WARNING: Discord integration enabled but djv_discord is not running!')
                print('^3[DJV_SCOREBOARD]^7 Please start djv_discord resource or disable UseDiscordNames in config.lua')
            end
        else
            print('^2[DJV_SCOREBOARD]^7 Using FiveM names (Discord integration disabled)')
        end
    end
end)
