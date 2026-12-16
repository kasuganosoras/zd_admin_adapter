-- jg-usedvehicles 二手车市场插件适配（纯数据）。
-- 支持 ESX / QBCore / QBox / ZeroDream，挂售与车辆数据存储在 used_vehicle_listings / used_vehicle_vehicles / used_vehicle_accounts。
return {
    api_version = 1,
    id = "jg-usedvehicles",
    kind = "market",
    display = "JG Used Vehicles",
    family = "esx",
    aliases = { "jg_usedvehicles", "jg-used-vehicles", "jg-usedvehicles" },
    families = { "esx", "qbox", "zerodream" },

    detect = {
        resources = { "jg-usedvehicles", "jg-used-vehicles", "jg_usedvehicles" },
        priority = 70,
    },

    capabilities = {
        market_table = "used_vehicle_listings",
        market_vehicles_table = "used_vehicle_vehicles",
        market_accounts_table = "used_vehicle_accounts",
    },
}
