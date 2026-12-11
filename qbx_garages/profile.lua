-- qbx_garages 车库适配（QBox / QBCore 原生车库）。
-- 车辆表为 player_vehicles，停放状态用 state（0 出库 / 1 在库 / 2 扣押），
-- 所在车库用 garage 列；面板的 QBox 车辆处理器已按这套字段读写。
return {
    api_version = 1,
    id = "qbx_garages",
    kind = "garage",
    display = "QBox Garages",
    family = "qbox",
    aliases = { "qbx-garages", "qbx" },
    families = { "qbox" },

    detect = {
        resources = { "qbx_garages" },
        priority = 40,
    },

    capabilities = {
        garage_mode = "stored",
        garage_name = "qbx_garages",
        vehicle_table = "player_vehicles",
    },
}
