-- CODEX SCRIPTBLOX SEARCH (GitHub module)

local HttpService = game:GetService("HttpService")

local req = request or http_request
if not req then
    error("Executor has no request() support")
end

local module = {}

function module.search(query)

    local url = "https://scriptblox.com/api/script/search?q="..query

    local res = req({
        Url = url,
        Method = "GET"
    })

    if not res or not res.Body then
        return nil
    end

    local data = HttpService:JSONDecode(res.Body)
    return data.result.scripts
end

return module
