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
        -- 与既有逻辑保持一致：ZeroDream 作为原生优先实现，
        -- 即使同时存在 es_extended / qbx_core 也应当被识别为 zd。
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
