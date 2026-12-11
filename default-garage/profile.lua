-- 原生存放语义的车库适配（ESX 原生 / qbx_garages / ZeroDream 默认）。
return {
    api_version = 1,
    id = "default-garage",
    kind = "garage",
    display = "Default Garage",
    family = "esx",
    aliases = { "default", "esx", "qbx_garages", "native" },

    capabilities = {
        garage_mode = "stored",
        garage_name = "default",
        vehicle_table = "owned_vehicles",
    },
}
