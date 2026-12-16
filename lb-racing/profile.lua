-- lb-racing 竞速插件适配（纯数据）。
-- 支持 ESX / QBCore / QBox / ZeroDream，赛道与成绩存储在 lbracing_tracks / lbracing_track_times 等表。
return {
    api_version = 1,
    id = "lb-racing",
    kind = "racing",
    display = "LB Racing",
    family = "esx",
    aliases = { "lb_racing", "lb-racing" },
    families = { "esx", "qbox", "zerodream" },

    detect = {
        resources = { "lb-racing", "lb_racing" },
        priority = 60,
    },

    capabilities = {
        race_table = "lbracing_tracks",
        race_record_table = "lbracing_track_times",
    },
}
