local RXCore = exports['rx-core']:GetCoreObject()
local trunkBusy = {}

function IsCloseToTarget(source, target)
    if not DoesPlayerExist(target) then return false end
    return #(GetEntityCoords(GetPlayerPed(source)) - GetEntityCoords(GetPlayerPed(target))) < 2.0
end

RegisterNetEvent('rx-radialmenu:trunk:server:Door', function(open, plate, door)
    TriggerClientEvent('rx-radialmenu:trunk:client:Door', -1, plate, door, open)
end)

RegisterNetEvent('rx-trunk:server:setTrunkBusy', function(plate, busy)
    trunkBusy[plate] = busy
end)

RegisterNetEvent('rx-trunk:server:KidnapTrunk', function(target, closestVehicle)
    local src = source
    if not IsCloseToTarget(src, target) then return end
    TriggerClientEvent('rx-trunk:client:KidnapGetIn', target, closestVehicle)
end)

RXCore.Functions.CreateCallback('rx-trunk:server:getTrunkBusy', function(_, cb, plate)
    if trunkBusy[plate] then
        cb(true)
        return
    end
    cb(false)
end)

RXCore.Commands.Add('getintrunk', Lang:t('general.getintrunk_command_desc'), {}, false, function(source)
    TriggerClientEvent('rx-trunk:client:GetIn', source)
end)

RXCore.Commands.Add('putintrunk', Lang:t('general.putintrunk_command_desc'), {}, false, function(source)
    TriggerClientEvent('rx-trunk:server:KidnapTrunk', source)
end)
