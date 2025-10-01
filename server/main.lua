local ox_inventory = exports.ox_inventory


local function tryCombineItems(source, fromSlot, toSlot)
    if not fromSlot.name or not toSlot.name then return end


    local combo = Config.Combinations[fromSlot.name]
    if combo and toSlot.name == combo.needs then
        TriggerClientEvent('old_combineItem:start', source, {
            combo = { from = fromSlot.name, to = toSlot.name, result = combo.result },
            parameters = combo.parameters or {}
        })
        return false
    end


    combo = Config.Combinations[toSlot.name]
    if combo and fromSlot.name == combo.needs then
        TriggerClientEvent('old_combineItem:start', source, {
            combo = { from = toSlot.name, to = fromSlot.name, result = combo.result },
            parameters = combo.parameters or {}
        })
        return false
    end
end


RegisterNetEvent('old_combineItem:finish', function(data, completed)
    local src = source
    if not completed or not data or not data.combo then return end

    local fromItem = data.combo.from
    local toItem   = data.combo.to
    local result   = data.combo.result


    if ox_inventory:Search(src, 'count', fromItem) < 1 or
        ox_inventory:Search(src, 'count', toItem) < 1 then
        return
    end


    ox_inventory:RemoveItem(src, fromItem, 1)
    ox_inventory:RemoveItem(src, toItem, 1)


    for _, item in ipairs(result) do
        ox_inventory:AddItem(src, item.name, item.amount)
    end
end)


ox_inventory:registerHook('swapItems', function(payload)
    if payload.fromInventory == payload.source
        and type(payload.fromSlot) == "table"
        and type(payload.toSlot) == "table" then
        return tryCombineItems(payload.source, payload.fromSlot, payload.toSlot)
    end
end, {})
