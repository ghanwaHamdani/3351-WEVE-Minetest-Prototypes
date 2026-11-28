
-- WEVE Door Lock
-- Prevents all standard steel doors from being opened.

local blocked_message = "This laboratory is restricted. Door access is disabled."

local function block_door(pos, node, clicker, itemstack, pointed_thing)
    if clicker and clicker:is_player() then
        minetest.chat_send_player(
            clicker:get_player_name(),
            blocked_message
        )
    end

    return itemstack
end

minetest.register_on_mods_loaded(function()
    local locked_count = 0

    for name, def in pairs(minetest.registered_nodes) do
        if name:match("^doors:door_steel_[abcd]$") then
            minetest.override_item(name, {
                on_rightclick = block_door
            })

            locked_count = locked_count + 1
        end
    end

    minetest.log("action",
        "[WEVE Door Lock] Locked " .. locked_count ..
        " steel door node variants."
    )
end)
