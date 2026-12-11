-- ZeroDream Core 的写路径适配：封禁信息存放在 users.extra 的 JSON 里。
-- 注意：这里只做数据变换，不执行 SQL —— 执行权始终在 Go 侧。
return {
    parse_ban_state = function(status, extra_json)
        local state = { is_banned = false, reason = "", expire = 0, operator = "" }
        if status ~= "banned" then
            return state
        end
        state.is_banned = true

        local extra = ctx.json.decode(extra_json or "")
        if type(extra) ~= "table" then
            return state
        end
        if type(extra.banReason) == "string" then
            state.reason = extra.banReason
        end
        if type(extra.banOperator) == "string" then
            state.operator = extra.banOperator
        end
        if type(extra.banExpire) == "number" then
            state.expire = math.floor(extra.banExpire)
            -- 与 zerodream_core IsPlayerBanned 保持一致：过期即视为未封禁
            if state.expire > 0 and ctx.util.now() > state.expire then
                state.is_banned = false
            end
        end
        return state
    end,

    build_ban_extra = function(extra_json, reason, expire, operator)
        local extra = ctx.json.decode(extra_json or "")
        if type(extra) ~= "table" then
            extra = {}
        end
        if reason == nil or reason == "" then
            reason = "无"
        end
        if operator == nil or operator == "" then
            operator = "SYSTEM"
        end
        extra.banReason = reason
        extra.banExpire = expire
        extra.banOperator = operator
        return ctx.json.encode(extra)
    end,

    build_unban_extra = function(extra_json)
        local extra = ctx.json.decode(extra_json or "")
        if type(extra) ~= "table" then
            extra = {}
        end

        local log = extra.banLog
        if type(log) ~= "table" then
            log = {}
        end
        log[#log + 1] = {
            reason = extra.banReason,
            expire = extra.banExpire,
            operator = extra.banOperator,
            time = ctx.util.now(),
        }
        extra.banLog = log
        extra.banReason = nil
        extra.banExpire = nil
        extra.banOperator = nil
        return ctx.json.encode(extra)
    end,
}
