-- QBCore 的封禁语义与 QBox 相同，仅框架标识不同。
return {
    parse_ban_state = function(status, _extra_json)
        if status == "banned" then
            return { is_banned = true, reason = "", expire = 0, operator = "" }
        end
        return { is_banned = false, reason = "", expire = 0, operator = "" }
    end,

    build_ban_extra = function(extra_json, _reason, _expire, _operator)
        return extra_json or ""
    end,

    build_unban_extra = function(extra_json)
        return extra_json or ""
    end,
}
