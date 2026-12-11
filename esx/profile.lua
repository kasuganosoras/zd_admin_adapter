-- ESX Legacy 框架适配（纯数据）。
return {
    api_version = 1,
    id = "esx",
    kind = "framework",
    display = "ESX Legacy",
    family = "esx",
    aliases = { "es_extended", "esx_legacy" },

    detect = {
        resources = { "es_extended" },
        excludes = { "zerodream_core", "qbx_core" },
        priority = 20,
    },

    capabilities = {
        money = { "cash", "bank", "black_money" },
        job = "flat",
        gang = false,
        inventory = "object",
        identifier = "license",
        name_style = "flat",
        player_table = "users",
        vehicle_table = "owned_vehicles",
        notify_kind = "esx",
        chat_inbound = { "chatMessage", "_chat:messageEntered", "ice_chat:sendMessage" },
        chat_outbound = { "chat:addMessage", "ice_chat:receiveMessage" },
    },

    plate = {
        pattern = "AAA 0000",
        fallback = "ESX 0001",
    },

    garage = "jg-advancedgarage",
}
