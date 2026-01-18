local pp = PlayerPedId()
local is_held = false
local is_holding = false
local holder_ped = nil
local hold_anim_dict = "hold_cuff"
local holder_anim = "cuffer"
local held_anim = "cuffed"
local walk_anim_dict = "move_characters@lamar@core"
local walk_anim = "walk"
local idle_anim_dict = " move_p_m_zero_rucksack"
local idle_anim = "idle"
local is_walking = false

RequestAnimDict(hold_anim_dict)
RequestAnimDict(walk_anim_dict)
RequestAnimDict(idle_anim_dict)

CreateThread(function()
    while true do

        Wait(0)
        if (is_held) then
            if (GetEntitySpeed(holder_ped) > 0.2 and not is_walking) then
                PlayAnim(walk_anim_dict, walk_anim, 1)
                is_walking = true
            end
            if (GetEntitySpeed(holder_ped) < 0.2 and is_walking) then
                PlayAnim(idle_anim_dict, idle_anim, 1)
                is_walking = false
            end
        end

        if (is_holding) then
            DisableControlAction(0, 21, true)
        end
    end
end)

function PlayAnim(dict, anim, flag)
    TaskPlayAnim(pp, dict, anim, 4.0, 4.0, -1, flag, 0.0, false, false, false)
end

function StartHolding()
    PlayAnim(hold_anim_dict, holder_anim, 49)
    is_holding = true
    TriggerServerEvent('attach_server')
    DisableControlAction(0, 21, true)
end

RegisterNetEvent('attach_client')
AddEventHandler('attach_client', function(playerToAttach)
    if GetPlayerFromServerId(playerToAttach) ~= PlayerId() then
        holder_ped = GetPlayerPed(GetPlayerFromServerId(playerToAttach))
        is_held = true
        PlayAnim(hold_anim_dict, held_anim, 49)
        PlayAnim(walk_anim_dict, walk, 1)
        fv = GetEntityForwardVector(playerToAttach)
        rot = vector3(0, 0, 0)
        pos = vector3(-0.08, 0.65, 0)
        AttachEntityToEntity(pp, holder_ped, -1, pos, rot, true, true, false, true, 2, true)
    end
end)

function StopHolding()

end

function StopAnim()
    ClearPedTasksImmediately(pp)
    DetachEntity(pp, true, true)
    is_held = false
    is_holding = false
end

RegisterCommand('StartHolding', function(source, args)
    StartHolding()
end)

RegisterCommand('StopHolding', function(source, args)
    StopHolding()
end)
