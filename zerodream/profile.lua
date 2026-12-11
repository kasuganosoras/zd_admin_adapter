-- ZeroDream Core 框架适配（纯数据）。
-- 该文件同时被两端读取：Go 侧（gopher-lua）与 zd_monitor（CfxLua）。
return {
    api_version = 1,
    id = "zerodream",
    kind = "framework",
    display = "ZeroDream Core",
    family = "zerodream",
    aliases = { "zd", "zerodream_core" },

    detect = {
        resources = { "zerodream_core" },
        -- ZeroDream Core 既能独立运行，也能作为 ESX / QBCore / QBox 的桥接层并行运行。
        -- 桥接时真正提供玩家与经济数据的是底层框架，因此这里排除它们：
        -- 只有服务器上没有其它框架时，才会被面板识别为 zerodream。
        excludes = { "es_extended", "qbx_core", "qb-core" },
        priority = 100,
    },

    capabilities = {
        money = { "money", "bank", "black_money" },
        job = "flat",
        gang = false,
        inventory = "object",
        identifier = "license",
        name_style = "flat",
        player_table = "users",
        vehicle_table = "user_vehicles",
        notify_kind = "zerodream",
        chat_inbound = { "chatMessage", "_chat:messageEntered" },
        chat_outbound = { "chat:addMessage" },
    },

    plate = {
        pattern = "ZD##@@##",
        fallback = "ZD00AA00",
    },

    garage = "default-garage",
}
