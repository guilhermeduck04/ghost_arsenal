local Tunnel = module("vrp","lib/Tunnel")
local Proxy = module("vrp","lib/Proxy")
vRP = Proxy.getInterface("vRP")

src = {}
Tunnel.bindInterface(GetCurrentResourceName(), src)
vSERVER = Tunnel.getInterface(GetCurrentResourceName())

local ArsenalClass = {
    open = false,
    current = '',
    shops = {},
    itens = {},
}

function ArsenalClass:getItens(id)
    if self.itens[id] then 
        return self.itens[id]
    end

    local itens = {}
    local data = config.itens[id]

    if not data then 
        return {}
    end

    for k,v in pairs(data) do 
        table.insert(itens, {
            typeWeapon = v.type,
            nameWeapon = v.name,
            spawnWeapon = k,
            caliberWeapon = v.caliber,
            colorWeapon = v.color,
            imageWeapon = v.image
        })
    end

    pcall(function()
        table.sort(itens,function(a,b) return b.price > a.price end)
    end)

    self.itens[id] = itens
    return itens
end

function ArsenalClass:getShop(id)
    if self.shops[id] then 
        return self.shops[id]
    end

    local itens = {}
    local data = config.shops[id]

    if not data then 
        return {}
    end

    for k,v in pairs(data) do 
        table.insert(itens, {
            typeProduct = v.type, 
            nameProduct = v.name,
            priceProduct = v.price,
            spawnProduct = k,
            imageProduct = v.image,
            colorProduct = v.color
        })
    end

    pcall(function()
        table.sort(itens,function(a,b) return b.positon > a.position end)
    end)

    self.shops[id] = itens
    return itens
end

function ArsenalClass:openArsenal(id, show)
    self.current = id

    pcall(function() -- LIDAR COM EFEITO DE BLUR
        if not show then 
            return TriggerScreenblurFadeOut(1500)
        end
        TriggerScreenblurFadeIn(1500) 
    end)

    SetNuiFocus(show, show)
    SendNUIMessage({ action = 'openNUI', data = show })
    self.open = show

    print(id, show)

    -- Adicionando a animação aqui
    if show then
        Citizen.CreateThread(function()
            RequestAnimDict("amb@prop_human_atm@male@idle_a")
            while not HasAnimDictLoaded("amb@prop_human_atm@male@idle_a") do
                Citizen.Wait(0)
            end
            TaskPlayAnim(PlayerPedId(), "amb@prop_human_atm@male@idle_a", "idle_a", 8.0, -8, -1, 1, 0, 0, 0, 0)
        end)
    end
end


Citizen.CreateThread(function()
    while true do 
        local msec = 1000

        local player = PlayerPedId()
        local playerCoords = GetEntityCoords(player) 

        for k,v in pairs(config.locations) do 
            if #(playerCoords - v.coords) <= ( v.distance or 5.0 ) and not ArsenalClass.open then
                local x,y,z = table.unpack(v.coords)

                -- DrawText3Ds(x,y,z + 0.4,v.text)
                -- DrawMarker(3,x,y,z - 0.0,0,0,0,0,0.5,0.5,0.5,0.5,0.5,config.drawColor[1],config.drawColor[2],config.drawColor[3],config.drawColor[4],0.5,0.5,0.5,0.5)

                TriggerEvent("dz1:interact:Start", "E", " para acessar")

                if IsControlJustPressed(0,38) and vSERVER.hasPermissions(v.configuration) then 
                    ArsenalClass:openArsenal(v.configuration,true)
                end
            
                msec = 3
            end
        end

        Citizen.Wait(msec)
    end
end)

RegisterNuiCallback('fetchProductsEvent',function(data,callback)
    callback(ArsenalClass:getShop(ArsenalClass.current))
end)

RegisterNuiCallback('fetchWeaponsEvent',function(data,callback)
    callback(ArsenalClass:getItens(ArsenalClass.current))
end)

RegisterNuiCallback('handleWeapon',function(data,callback)
    vSERVER.takeItem(data.weapon, ArsenalClass.current)
    callback(false)
end)

RegisterNuiCallback('handleBuy',function(data,callback)
    callback(vSERVER.buyItem(data,ArsenalClass.current))
end)

RegisterNuiCallback('handleClearWeapons',function(_,callback)
    TriggerEvent('Notify','sucesso','Todas as suas <b>armas</b> foram retiradas!')
    RemoveAllPedWeapons(PlayerPedId())
    callback(true)
end)

RegisterNuiCallback('closeNUI',function()
    ArsenalClass:openArsenal(ArsenalClass.current,false)

    Citizen.CreateThread(function()
        ClearPedTasks(PlayerPedId())
    end)
end)


function src.giveWeapons(weapons)
    local player = PlayerPedId()

    for k,v in pairs(weapons) do 
        SetPedAmmo(player,GetHashKey(k),0)
        RemoveWeaponFromPed(player,GetHashKey(k))    
    end

    vRP.giveWeapons(weapons)
end

function DrawText3Ds(x, y, z, text)
    local onScreen, _x, _y = World3dToScreen2d(x, y, z)
    local px, py, pz = table.unpack(GetGameplayCamCoords())
    local fov = (1/GetGameplayCamFov())*100
    SetTextScale(0.6, 0.6)
    SetTextFont(4)
    SetTextProportional(1)
    SetTextColour(255, 255, 255, 215)
    SetTextDropshadow(1, 1, 1, 1, 155)
    SetTextEdge(2, 0, 0, 0, 150)
    SetTextOutline(2, 0, 0, 0, 150)
    SetTextCentre(true)
    SetTextEntry("STRING")
    SetTextCentre(1)
    AddTextComponentString(text)
    
    
    -- Calcula a largura e altura do texto para o fundo
    local factor = (string.len(text)) / 370
    local width = 0.015 + factor
    local height = 0.03

    DrawRect(0.0, 0.0+0.0125, 0.017+ factor, 0.03, 41, 11, 41, 60) 
    DrawRect(_x, _y + 0.0125, width, height, 0, 0, 0, 0) -- Cor inicial do gradiente (preto)
    DrawRect(_x + width/2, _y + 0.0125, width/2, height, 0, 0, 0, 0)   -- Cor final do gradiente (transparente)

    
    -- Desenha o texto sobre o fundo
    DrawText(_x, _y)
end
--------------------------
--
--------------------------

local pedlist = {
    { ['x'] = 1834.77, ['y'] = 2570.59, ['z'] = 46.02, ['h'] = 15.90, ['hash'] = 0xDA2C984E, ['hash2'] = "mp_m_securoguard_01" },
    { ['x'] = 110.14, ['y'] = -378.21, ['z'] = 98.0, ['h'] = 90.90, ['hash'] = 0xDA2C984E, ['hash2'] = "mp_m_securoguard_01" },
    { ['x'] = 12.8, ['y'] = -397.22, ['z'] = 39.73, ['h'] = 90.90, ['hash'] = 0xDA2C984E, ['hash2'] = "mp_m_securoguard_01" },
    { ['x'] = 307.17, ['y'] = -583.99, ['z'] = 43.29, ['h'] = 175.00, ['hash'] = -730659924, ['hash2'] = "s_m_m_doctor_01" },
    { ['x'] = 311.66, ['y'] = -594.06, ['z'] = 43.29, ['h'] = 350.00, ['hash'] = -730659924, ['hash2'] = "s_m_m_doctor_01" },
    { ['x'] = 24.85, ['y'] = -1346.8, ['z'] = 29.49, ['h'] = 275.00, ['hash'] = 0x4914D813, ['hash2'] = "g_m_m_mexboss_02" },
    { ['x'] = 707.1, ['y'] = -966.89, ['z'] = 30.41, ['h'] = 350.00, ['hash'] = 0xCDB291A2, ['hash2'] = "IG_Vernon" },
    { ['x'] = 705.71, ['y'] = -963.74, ['z'] = 30.4, ['h'] = 215.00, ['hash'] = 0x8B996025, ['hash2'] = "A_M_M_StudioParty_01" },
    { ['x'] = 383.99, ['y'] = -827.23, ['z'] = 29.3, ['h'] = 245.00, ['hash'] = 0x9AD32FE9, ['hash2'] = "A_M_Y_BusiCas_01" },
}

   CreateThread(function()
    for k,v in pairs(pedlist) do
     RequestModel(GetHashKey(v.hash2))
     while not HasModelLoaded(GetHashKey(v.hash2)) do Wait(100) end
     ped = CreatePed(4,v.hash,v.x,v.y,v.z-1,v.h,false,true)
     peds = ped
     FreezeEntityPosition(ped,true)
     SetEntityInvincible(ped,true)
     SetBlockingOfNonTemporaryEvents(ped,true)
    end
   end)


------------------------------

Citizen.CreateThread( function()
    while not firsthp do
        local coords = GetEntityCoords(PlayerPedId())
        local distance = #(coords - vector3(297.55,-583.92,43.25))
        local distance2 = #(coords - vector3(302.29,-585.62,43.29))
        if distance <= 20 or distance2 <= 20 and not firsthp then
            firsthp = true
            TriggerEvent('Notify','aviso','Bem vindo(a) ao Only Medical Center, Aguarde na recepção o atendimento do medico(a)!',9000)       
        end
        Citizen.Wait(5000)
    end
end)

Citizen.CreateThread( function()
    while not firstmec do
        local coords = GetEntityCoords(PlayerPedId())
        local distance = #(coords - vector3(958.83,-938.13,42.95))
        local distance2 = #(coords - vector3(928.66,-939.95,42.95))
        if distance <= 20 or distance2 <= 20 and not firstmec then
            firstmec = true
            TriggerEvent('Notify','aviso','Bem vindo(a) a Mecânica, aguarde o atendimento do mecânico(a)!',9000)       
        end
        Citizen.Wait(5000)
    end
end)