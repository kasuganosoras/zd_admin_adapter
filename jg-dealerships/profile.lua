-- jg-dealerships 车店适配（纯数据）。
-- 支持 ESX / QBCore / QBox，车型目录统一存储在 dealership_vehicles 表。
return {
    api_version = 1,
    id = "jg-dealerships",
    kind = "dealership",
    display = "JG Dealerships",
    family = "esx",
    aliases = { "jg-dealership", "jg_dealerships" },
    families = { "esx", "qbox" },

    detect = {
        resources = { "jg-dealerships", "jg-dealership" },
        priority = 60,
    },

    capabilities = {
        vehicle_table = "dealership_vehicles",
    },
}
