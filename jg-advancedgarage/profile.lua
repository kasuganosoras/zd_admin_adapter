-- jg-advancedgarages 车库适配（纯数据）。
-- 该脚本同时支持 ESX / QBCore / QBox，但三种框架的车辆表与停放字段不同：
--   ESX            : owned_vehicles + in_garage / garage_id / impound（本适配器沿用的历史语义）
--   QBCore / QBox  : player_vehicles + state（0 出库 / 1 在库 / 2 扣押）+ garage
-- 因此 family_capabilities 按框架给出完整能力，family 只表示「默认」宿主框架。
return {
    api_version = 1,
    id = "jg-advancedgarage",
    kind = "garage",
    display = "JG Advanced Garages",
    family = "esx",
    aliases = { "jg", "jg-advancedgarages" },
    families = { "esx", "qbox" },

    -- 脚本目录名通常是复数 jg-advancedgarages，同时兼容早期单数写法。
    -- 车库识别中 resources 为「任一存在即命中」。
    detect = {
        resources = { "jg-advancedgarages", "jg-advancedgarage" },
        priority = 60,
    },

    capabilities = {
        garage_mode = "in_garage",
        garage_name = "jg-advancedgarages",
        vehicle_table = "owned_vehicles",
    },

    family_capabilities = {
        esx = {
            garage_mode = "in_garage",
            garage_name = "jg-advancedgarages",
            vehicle_table = "owned_vehicles",
        },
        qbox = {
            -- QBox/QBCore 走 player_vehicles.state，由 qbox 车辆处理器统一处理，
            -- 这里只需声明表名，garage_mode 沿用「按状态字段判断」的原生语义。
            garage_mode = "stored",
            garage_name = "jg-advancedgarages",
            vehicle_table = "player_vehicles",
        },
    },
}
