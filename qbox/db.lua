-- QBox 的封禁记录在独立的 bans 表里（expire 为 Unix 时间戳），
-- users.extra 不参与封禁语义，因此这里只透传。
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
