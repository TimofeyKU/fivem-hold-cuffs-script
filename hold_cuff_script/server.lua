RegisterServerEvent('attach_server')
AddEventHandler('attach_server', function()
    TriggerClientEvent('attach_client', -1, source)
end)