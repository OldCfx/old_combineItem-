RegisterNetEvent('old_combineItem:start', function(data)
    local ped = cache.ped
    local combo = data.combo
    local parameters = data.parameters or {}

    if not combo then return end


    local success = lib.progressCircle({
        duration = parameters.duration or 5000,
        label = "Vous êtes entrain de " .. parameters.message,
        useWhileDead = false,
        canCancel = true,
        disable = {
            move = true,
            car = true,
            combat = true,
        },
        anim = {
            dict = 'missmechanic',
            clip = 'work2_base',
        }
    })


    TriggerServerEvent('old_combineItem:finish', data, success)
end)
