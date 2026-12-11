-- jg-advancedgarages 车库适配（纯数据）。
-- garage_mode:
--   in_garage —— 用 owned_vehicles.in_garage / garage_id 描述停放状态（jg 系）
--   stored    —— 用 owned_vehicles.stored / parking 描述停放状态（原生 ESX）
return {
    api_version = 1,
    id = "jg-advancedgarage",
    kind = "garage",
    display = "JG Advanced Garages",
    family = "esx",
    aliases = { "jg", "jg-advancedgarages" },

    capabilities = {
        garage_mode = "in_garage",
        garage_name = "jg-advancedgarage",
        vehicle_table = "owned_vehicles",
    },
}
