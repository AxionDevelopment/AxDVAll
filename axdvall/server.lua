local dvallActive = false

RegisterCommand('dvall', function(source, args, rawCommand)
    if not IsPlayerAceAllowed(source, "axdvall.dvall") then 
        exports['AxionNotifications']:Notify(source, 'You do not have permission to do this.', 'error', 5000)
        return
    end

    if dvallActive then
        exports['AxionNotifications']:Notify(source, 'DVAll is already running.', 'error', 5000)
        return
    end

    dvallActive = true

    local delay = AxDVAll.Delay or 30
    local endTime = os.time() + delay
    local lastRemaining = nil

    exports['AxionNotifications']:Notify(-1, 'Deleting all empty vehicles in ' .. delay .. ' seconds.', 'info', 5000)

    CreateThread(function()
        while os.time() < endTime do
            local remaining = endTime - os.time()

            if remaining ~= lastRemaining then
                lastRemaining = remaining

                if remaining == 10 then
                    exports['AxionNotifications']:Notify(-1, 'Deleting all empty vehicles in 10 seconds.', 'info', 5000)
                elseif remaining == 5 then
                    exports['AxionNotifications']:Notify(-1, 'Deleting all empty vehicles in 5 seconds.', 'info', 2000)
                elseif remaining <= 3 and remaining > 0 then
                    exports['AxionNotifications']:Notify(-1, 'Deleting all empty vehicles in ' .. remaining .. ' seconds.', 'info', 1000)
                end
            end

            Wait(250)
        end

        exports['AxionNotifications']:Notify(-1, 'Deleting all empty vehicles now.', 'info', 5000)
        TriggerClientEvent("axdvall:delallveh", -1)

        dvallActive = false
    end)
end, false)