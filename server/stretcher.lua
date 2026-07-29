RegisterNetEvent('rx-radialmenu:server:RemoveStretcher', function(pos, stretcherObject)
    TriggerClientEvent('rx-radialmenu:client:RemoveStretcherFromArea', -1, pos, stretcherObject)
end)

RegisterNetEvent('rx-radialmenu:Stretcher:BusyCheck', function(target, type)
    local src = source
    if not IsCloseToTarget(src, target) then return end
    TriggerClientEvent('rx-radialmenu:Stretcher:client:BusyCheck', target, source, type)
end)

RegisterNetEvent('rx-radialmenu:server:BusyResult', function(isBusy, target, type)
    local src = source
    if not IsCloseToTarget(src, target) then return end
    TriggerClientEvent('rx-radialmenu:client:Result', target, isBusy, type)
end)
