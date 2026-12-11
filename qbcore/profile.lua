-- QBCore 框架适配（纯数据）。与 QBox 共用 family，便于沿用同一套 handler。
return {
    api_version = 1,
    id = "qbcore",
    kind = "framework",
    display = "QBCore",
    family = "qbox",
    aliases = { "qb-core", "qb" },

    detect = {
        resources = { "qb-core" },
        excludes = { "zerodream_core", "qbx_core" },
        priority = 50,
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
        notify_kind = "qbcore",
        chat_inbound = { "chatMessage", "_chat:messageEntered", "ice_chat:sendMessage" },
        chat_outbound = { "chat:addMessage", "ice_chat:receiveMessage" },
    },

    plate = {
        pattern = "********",
        fallback = "QBX00001",
    },

    garage = "default-garage",
}
