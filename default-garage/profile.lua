-- 原生存放语义的车库适配（ESX 原生 / qbx_garages / ZeroDream 默认）。
-- 同一套「stored 状态」语义在 ESX 与 QBox 下落到不同车辆表：
--   ESX  -> owned_vehicles.stored / parking
--   QBox -> player_vehicles.state（0 出库 / 1 在库 / 2 扣押）+ garage
return {
    api_version = 1,
    id = "default-garage",
    kind = "garage",
    display = "Default Garage",
    family = "esx",
    aliases = { "default", "esx", "qbx_garages", "native" },
    families = { "esx", "qbox" },

    capabilities = {
        garage_mode = "stored",
        garage_name = "default",
        vehicle_table = "owned_vehicles",
    },

    family_capabilities = {
        esx = {
            garage_mode = "stored",
            garage_name = "default",
            vehicle_table = "owned_vehicles",
        },
        qbox = {
            garage_mode = "stored",
            garage_name = "default",
            vehicle_table = "player_vehicles",
        },
    },
}
