-----------------------------------------------------------------------------------------------------------------------------------------
-- CHECK SERVER
-----------------------------------------------------------------------------------------------------------------------------------------
local Tunnel = module("vrp","lib/Tunnel")
local Proxy  = module("vrp","lib/Proxy")
vRP = Proxy.getInterface("vRP")

-----------------------------------------------------------------------------------------------------------------------------------------
-- CONNECTION 
-----------------------------------------------------------------------------------------------------------------------------------------
Creative = {}
Tunnel.bindInterface("check", Creative)

local _callbacks = {}

-----------------------------------------------------------------------------------------------------------------------------------------
-- GETPLAYERNAME 
-----------------------------------------------------------------------------------------------------------------------------------------
function Creative.GetPlayerName()
    local source   = source
    local Passport = vRP.Passport(source)
    if not Passport then
        return "Assinante"
    end

    local Identity = vRP.Identity(Passport)
    if not Identity then
        return "Assinante"
    end

    local Name     = tostring(Identity.Name     or "")
    local Lastname = tostring(Identity.Lastname or "")
    local Full     = (Name ~= "" and Name or "") .. (Lastname ~= "" and (" "..Lastname) or "")
    Full = Full:match("^%s*(.-)%s*$")  

    if Full == "" then return "Assinante" end
    return Full
end

-----------------------------------------------------------------------------------------------------------------------------------------
-- EXPORT: OpenCheck 
-----------------------------------------------------------------------------------------------------------------------------------------
exports("OpenCheck", function(source, params, callback)
    local Passport = vRP.Passport(source)
    if not Passport then
        if callback then callback(false) end
        return
    end

    _callbacks[Passport] = callback
    TriggerClientEvent("check:Open", source, params or {})
end)

-----------------------------------------------------------------------------------------------------------------------------------------
-- RESULTADO DO CLIENT
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterServerEvent("check:Result")
AddEventHandler("check:Result", function(signed)
    local source   = source
    local Passport = vRP.Passport(source)
    if not Passport then return end

    local cb = _callbacks[Passport]
    _callbacks[Passport] = nil
    if cb then cb(true) end  
end)

-----------------------------------------------------------------------------------------------------------------------------------------
-- DISCONNECT
-----------------------------------------------------------------------------------------------------------------------------------------
AddEventHandler("Disconnect", function(Passport)
    _callbacks[Passport] = nil
end)