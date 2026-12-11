-- QBox (qbx_core) 框架适配（纯数据）。
return {
    api_version = 1,
    id = "qbox",
    kind = "framework",
    display = "QBox",
    family = "qbox",
    aliases = { "qbx_core", "qbx" },

    detect = {
        resources = { "qbx_core" },
        -- 不再排除 zerodream_core：它可以作为桥接层与 QBox 并行运行。
        priority = 60,
    },

    capabilities = {
        money = { "cash", "bank", "crypto" },
        job = "nested",
        gang = true,
        inventory = "slots",
        identifier = "citizenid",
        name_style = "charinfo",
        player_table = "players",
        vehicle_table = "player_vehicles",
        notify_kind = "qbox",
        chat_inbound = { "chatMessage", "_chat:messageEntered", "ice_chat:sendMessage" },
        chat_outbound = { "chat:addMessage", "ice_chat:receiveMessage" },
    },

    plate = {
        pattern = "********",
        fallback = "QBX00001",
    },

    garage = "default-garage",
}
