local Tunnel = module("vrp","lib/Tunnel")
local Proxy  = module("vrp","lib/Proxy")
vRP     = Proxy.getInterface("vRP")
vCHECK  = Tunnel.getInterface("check")

local _waiting = false

-----------------------------------------------------------------------------------------------------------------------------------------
-- CALLBACK NUI 
-----------------------------------------------------------------------------------------------------------------------------------------
RegisterNUICallback("signResult", function(data, cb)
    _waiting = false
    SetNuiFocus(false, false)
    cb("ok")
end)

-----------------------------------------------------------------------------------------------------------------------------------------
-- EXPORT: RequestSign
-----------------------------------------------------------------------------------------------------------------------------------------
exports("RequestSign", function(params)
    if _waiting then
        _waiting = false
        SetNuiFocus(false, false)
        Wait(200)
    end

    local PlayerName = vCHECK.GetPlayerName()
    if not PlayerName or PlayerName == "" then
        PlayerName = "Assinante"
    end

    _waiting = true
    SetNuiFocus(true, true)

    SendNUIMessage({
        type       = "openCheck",
        playerName = PlayerName,
        payee      = PlayerName,
        amount     = params and params.amount or "5.000,00",
        words      = params and params.words  or "Cinco mil reais",
    })

    local p = promise.new()
    CreateThread(function()
        while _waiting do Wait(100) end
        p:resolve(true)
    end)

    return Citizen.Await(p)
end)

RegisterNetEvent("check:Open")
AddEventHandler("check:Open", function(params)
    if _waiting then
        _waiting = false
        SetNuiFocus(false, false)
        Wait(100)
    end

    local PlayerName = vCHECK.GetPlayerName()
    if not PlayerName or PlayerName == "" then PlayerName = "Assinante" end

    _waiting = true
    SetNuiFocus(true, true)

    SendNUIMessage({
        type       = "openCheck",
        playerName = PlayerName,
        payee      = PlayerName,
        amount     = params and params.amount or "5.000,00",
        words      = params and params.words  or "Cinco mil reais",
    })

    CreateThread(function()
        while _waiting do Wait(100) end
        TriggerServerEvent("check:Result", true)
    end)
end)

