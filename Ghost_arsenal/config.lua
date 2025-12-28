config = {}
config.drawColor = {255, 255, 255, 0}

config.shops = {
    -- CONFIGURAÇÃO DA LOJA DE ITENS
    ['police'] = {
        ['Energetico'] = {
            type = 'item',
            name = 'Energético',
            price = 3000,
            image = 'https://i.ibb.co/gTZDZSr/energetico.png',
            color = '#333333',
            limiter = function(source, user_id, quantity)
                return (vRP.getInventoryItemAmount(user_id, 'energetico') + quantity) >= 6 and
                    'limite de <b>Energéticos</b> Excedido.' or
                    false
            end,
            callback = function(source, user_id, quantity)
                vRP.giveInventoryItem(user_id, 'energetico', quantity)
            end
        },
        ['Mochila'] = {
            type = 'item',
            name = 'Mochila',
            price = 7000,
            image = 'https://i.ibb.co/gPwkCHr/mochila.png',
            color = '#333333',
            limiter = function(source, user_id, quantity)
                return (vRP.getInventoryItemAmount(user_id, 'mochila') + quantity) >= 4 and
                    'Limite de <b>Mochilas</b> Excedido.' or
                    false
            end,
            callback = function(source, user_id, quantity)
                vRP.giveInventoryItem(user_id, 'mochila', quantity)
            end
        },
        ['Celular'] = {
            type = 'item',
            name = 'Celular',
            price = 3000,
            image = 'https://i.ibb.co/gvFSpJn/celular.png',
            color = '#333333',
            limiter = function(source, user_id, quantity)
                return (vRP.getInventoryItemAmount(user_id, 'celular') + quantity) >= 2 and
                    'Limite de <b>Celulares</b> Excedido.' or
                    false
            end,
            callback = function(source, user_id, quantity)
                vRP.giveInventoryItem(user_id, "celular", quantity)
            end
        },
        ['Rádio'] = {
            type = 'item',
            name = 'Rádio',
            price = 500,
            image = 'https://i.ibb.co/k9M8HPz/radio.png',
            color = '#333333',
            limiter = function(source, user_id, quantity)
                return (vRP.getInventoryItemAmount(user_id, 'radio') + quantity) >= 2 and
                    'Limite de <b>Celulares</b> Excedido.' or
                    false
            end,
            callback = function(source, user_id, quantity)
                vRP.giveInventoryItem(user_id, "radio", quantity)
            end
        },
        -- ['Distintivo'] = {
        --     type = 'item',
        --     name = 'Distintivo',
        --     price = 100,
        --     image = 'https://i.ibb.co/hg2ZPjb/distintivopolicial.png',
        --     color = '#333333',
        --     limiter = function(source, user_id, quantity)
        --         return (vRP.getInventoryItemAmount(user_id, 'distintivopolicial') + quantity) >= 2 and
        --             'Limite de <b>Distintivo</b> Excedido.' or
        --             false
        --     end,
        --     callback = function(source, user_id, quantity)
        --         vRP.giveInventoryItem(user_id, "distintivopolicial", quantity)
        --     end
        -- },
        ['Roupas'] = {
            type = 'item',
            name = 'Roupas',
            price = 3000,
            image = 'https://i.ibb.co/9Zh9bVv/roupas.png',
            color = '#333333',
            limiter = function(source, user_id, quantity)
                return (vRP.getInventoryItemAmount(user_id, 'roupas') + quantity) >= 2 and
                    'Limite de <b>Roupas</b> Excedido.' or
                    false
            end,
            callback = function(source, user_id, quantity)
                vRP.giveInventoryItem(user_id, 'roupas', quantity)
            end
        },
    },
    -- ['hospital'] = {
    --     ['Mochila'] = {
    --         type = 'item',
    --         name = 'Mochila',
    --         price = 7000,
    --         image = 'https://i.ibb.co/gPwkCHr/mochila.png',
    --         color = '#333333',
    --         limiter = function(source, user_id, quantity)
    --             return (vRP.getInventoryItemAmount(user_id, 'mochila') + quantity) >= 4 and
    --                 'Limite de <b>Mochilas</b> Excedido.' or
    --                 false
    --         end,
    --         callback = function(source, user_id, quantity)
    --             vRP.giveInventoryItem(user_id, 'mochila', quantity)
    --         end
    --     },
    --     ['Celular'] = {
    --         type = 'item',
    --         name = 'Celular',
    --         price = 3000,
    --         image = 'https://i.ibb.co/gvFSpJn/celular.png',
    --         color = '#333333',
    --         limiter = function(source, user_id, quantity)
    --             return (vRP.getInventoryItemAmount(user_id, 'celular') + quantity) >= 2 and
    --                 'Limite de <b>Celulares</b> Excedido.' or
    --                 false
    --         end,
    --         callback = function(source, user_id, quantity)
    --             vRP.giveInventoryItem(user_id, "celular", quantity)
    --         end
    --     },
    --     ['Roupas'] = {
    --         type = 'item',
    --         name = 'Roupas',
    --         price = 1000,
    --         image = 'https://i.ibb.co/9Zh9bVv/roupas.png',
    --         color = '#333333',
    --         limiter = function(source, user_id, quantity)
    --             return (vRP.getInventoryItemAmount(user_id, 'roupas') + quantity) >= 2 and
    --                 'Limite de <b>Roupas</b> Excedido.' or
    --                 false
    --         end,
    --         callback = function(source, user_id, quantity)
    --             vRP.giveInventoryItem(user_id, 'roupas', quantity)
    --         end
    --     },
    -- },
}

config.itensGroups ={

    ['WEAPON_FLASHLIGHT'] = { 
        'Delegado',
        'DelegadoAdj',
        'AgenteEspecial',
        'Inspetor',
        'Investigador',
        'Perito',
        'Papiloscopista'
    },

    ['WEAPON_STUNGUN'] = {
        'LiderPolicia',
        'Coronel',
        'TenCoronel',
        'Major',
        
        -- Polícia
        'Capitão',
        '1Tenente',
        '2Tenente',
        'AspOficial',
        'SubTenente',
        '1Sargento',
        '2Sargento',
        '3Sargento',
        'Cabo',
        'Soldado',
        'Aluno',
        
        -- Dip
        'Delegado',
        'DelegadoAdj',
        'AgenteEspecial',
        'Inspetor',
        'Investigador',
        'Perito',
        'Papiloscopista',
        'Agente1Dip',
        'Agente2Dip',
        'Agente3Dip',
        'AlunoDip',
        
        -- Polícia Penal
        'Diretor[PENAL]',
        'ViceDiretor[PENAL]',
        'Coordenador[PENAL]',
        'Supervisor[PENAL]',
        'Agente1Penal[PENAL]',
        'Agente2Penal[PENAL]',
        'Agente3Penal[PENAL]',
        'AlunoPenal[PENAL]'
    },
    
    ['WEAPON_NIGHTSTICK'] = {
        'LiderPolicia',
        'Coronel',
        'TenCoronel',
        'Major',
        
        -- Polícia
        'Capitão',
        '1Tenente',
        '2Tenente',
        'AspOficial',
        'SubTenente',
        '1Sargento',
        '2Sargento',
        '3Sargento',
        'Cabo',
        'Soldado',
        'Aluno',
        
        -- Dip
        'Delegado',
        'DelegadoAdj',
        'AgenteEspecial',
        'Inspetor',
        'Investigador',
        'Perito',
        'Papiloscopista',
        'Agente1Dip',
        'Agente2Dip',
        'Agente3Dip',
        'AlunoDip',
        
        -- Polícia Penal
        'Diretor[PENAL]',
        'ViceDiretor[PENAL]',
        'Coordenador[PENAL]',
        'Supervisor[PENAL]',
        'Agente1Penal[PENAL]',
        'Agente2Penal[PENAL]',
        'Agente3Penal[PENAL]',
        'AlunoPenal[PENAL]'
    },

    ['WEAPON_PEPPERSPRAY'] = {
        'LiderPolicia',
        'Coronel',
        'TenCoronel',
        'Major',
        
        -- Polícia
        'Capitão',
        '1Tenente',
        '2Tenente',
        'AspOficial',
        'SubTenente',
        '1Sargento',
        '2Sargento',
        '3Sargento',
        'Cabo',
        'Soldado',
        'Aluno',
        
        -- Dip
        'Delegado',
        'DelegadoAdj',
        'AgenteEspecial',
        'Inspetor',
        'Investigador',
        'Perito',
        'Papiloscopista',
        'Agente1Dip',
        'Agente2Dip',
        'Agente3Dip',
        'AlunoDip',
        
        -- Polícia Penal
        'Diretor[PENAL]',
        'ViceDiretor[PENAL]',
        'Coordenador[PENAL]',
        'Supervisor[PENAL]',
        'Agente1Penal[PENAL]',
        'Agente2Penal[PENAL]',
        'Agente3Penal[PENAL]',
        'AlunoPenal[PENAL]'
    },

    ['WEAPON_ANTIDOTE'] = { 
        'LiderPolicia',
        'Coronel',
        'TenCoronel',
        'Major',
        
        -- Polícia
        'Capitão',
        '1Tenente',
        '2Tenente',
        'AspOficial',
        'SubTenente',
        '1Sargento',
        '2Sargento',
        '3Sargento',
        'Cabo',
        'Soldado',
        'Aluno',
        
        -- Dip
        'Delegado',
        'DelegadoAdj',
        'AgenteEspecial',
        'Inspetor',
        'Investigador',
        'Perito',
        'Papiloscopista',
        'Agente1Dip',
        'Agente2Dip',
        'Agente3Dip',
        'AlunoDip',
        
        -- Polícia Penal
        'Diretor[PENAL]',
        'ViceDiretor[PENAL]',
        'Coordenador[PENAL]',
        'Supervisor[PENAL]',
        'Agente1Penal[PENAL]',
        'Agente2Penal[PENAL]',
        'Agente3Penal[PENAL]',
        'AlunoPenal[PENAL]'
    },

    ['WEAPON_COMBATPISTOL'] = {
        'LiderPolicia',
        'Coronel',
        'TenCoronel',
        'Major',
        
        -- Polícia
        'Capitão',
        '1Tenente',
        '2Tenente',
        'AspOficial',
        'SubTenente',
        '1Sargento',
        '2Sargento',
        '3Sargento',
        'Cabo',
        'Soldado',
        'Aluno',
        
        -- Dip
        'Delegado',
        'DelegadoAdj',
        'AgenteEspecial',
        'Inspetor',
        'Investigador',
        'Perito',
        'Papiloscopista',
        'Agente1Dip',
        'Agente2Dip',
        'Agente3Dip',
        'AlunoDip',
        
        -- Polícia Penal
        'Diretor[PENAL]',
        'ViceDiretor[PENAL]',
        'Coordenador[PENAL]',
        'Supervisor[PENAL]',
        'Agente1Penal[PENAL]',
        'Agente2Penal[PENAL]',
        'Agente3Penal[PENAL]',
        'AlunoPenal[PENAL]'
    },        

    ['WEAPON_PISTOL'] = {
        'LiderPolicia',
        'Coronel',
        'TenCoronel',
        'Major',
        
        -- Polícia
        'Capitão',
        '1Tenente',
        '2Tenente',
        'AspOficial',
        'SubTenente',
        '1Sargento',
        '2Sargento',
        '3Sargento',
        'Cabo',
        'Soldado',
        'Aluno',
        
        -- Dip
        'Delegado',
        'DelegadoAdj',
        'AgenteEspecial',
        'Inspetor',
        'Investigador',
        'Perito',
        'Papiloscopista',
        'Agente1Dip',
        'Agente2Dip',
        'Agente3Dip',
        'AlunoDip',
        
        -- Polícia Penal
        'Diretor[PENAL]',
        'ViceDiretor[PENAL]',
        'Coordenador[PENAL]',
        'Supervisor[PENAL]',
        'Agente1Penal[PENAL]',
        'Agente2Penal[PENAL]',
        'Agente3Penal[PENAL]',
        'AlunoPenal[PENAL]'
    },

    ['WEAPON_SMG'] = {
        'LiderPolicia',
        'Coronel',
        'TenCoronel',
        'Major',
        
        -- Polícia
        'Capitão',
        '1Tenente',
        '2Tenente',
        'AspOficial',
        'SubTenente',
        '1Sargento',
        '2Sargento',
        '3Sargento',
        'Cabo',
        'Soldado',
        
        -- Dip
        'Delegado',
        'DelegadoAdj',
        'AgenteEspecial',
        'Inspetor',
        'Investigador',
        'Perito',
        'Papiloscopista',
        'Agente1Dip',
        'Agente2Dip',
        'Agente3Dip',

        
        -- Polícia Penal
        'Diretor[PENAL]',
        'ViceDiretor[PENAL]',
        'Coordenador[PENAL]',
        'Supervisor[PENAL]',
        'Agente1Penal[PENAL]',
        'Agente2Penal[PENAL]',
        'Agente3Penal[PENAL]'
    },

    ['WEAPON_SMG_MK2'] = {
        'LiderPolicia',
        'Coronel',
        'TenCoronel',
        'Major',
        
        -- Polícia
        'Capitão',
        '1Tenente',
        '2Tenente',
        'AspOficial',
        'SubTenente',
        '1Sargento',
        '2Sargento',
        '3Sargento',
        'Cabo',
        'Soldado'
    },
    
    ['WEAPON_COMBATPDW'] = {
        'LiderPolicia',
        'Coronel',
        'TenCoronel',
        'Major',
        
        -- Polícia
        'Capitão',
        '1Tenente',
        '2Tenente',
        'AspOficial',
        'SubTenente',
        '1Sargento',
        '2Sargento',
        '3Sargento',
        'Cabo',
        'Soldado',
        
        -- Dip
        'Delegado',
        'DelegadoAdj',
        'AgenteEspecial',
        'Inspetor',
        'Investigador',
        'Perito',
        'Papiloscopista',
        'Agente1Dip',
        'Agente2Dip',
        'Agente3Dip',
        
        -- Polícia Penal
        'Diretor[PENAL]',
        'ViceDiretor[PENAL]',
        'Coordenador[PENAL]',
        'Supervisor[PENAL]',
        'Agente1Penal[PENAL]',
        'Agente2Penal[PENAL]',
        'Agente3Penal[PENAL]'
    },

    ['WEAPON_SPECIALCARBINE'] = {
        'LiderPolicia',
        'Coronel',
        'TenCoronel',
        'Major',
        
        -- Polícia
        'Capitão',
        '1Tenente',
        '2Tenente',
        'AspOficial',
        'SubTenente',
        
        -- Dip
        'Delegado',
        'DelegadoAdj',
        'AgenteEspecial',
        'Inspetor',
        'Investigador',
        
        -- Polícia Penal
        'Diretor[PENAL]',
        'ViceDiretor[PENAL]',
        'Coordenador[PENAL]',
        'Supervisor[PENAL]'
    },
    ['WEAPON_CARBINERIFLE'] = {
        'LiderPolicia',
        'Coronel',
        'TenCoronel',
        'Major',
        
        -- Polícia
        'Capitão',
        '1Tenente',
        '2Tenente',
        'AspOficial',
        'SubTenente',
        '1Sargento',
        '2Sargento',
        '3Sargento',
        'Cabo',
        
        -- Dip
        'Delegado',
        'DelegadoAdj',
        'AgenteEspecial',
        'Inspetor',
        'Investigador',
        'Perito',
        'Papiloscopista',
        'Agente1Dip',
        'Agente2Dip',
        'Agente3Dip',
        
        -- Polícia Penal
        'Diretor[PENAL]',
        'ViceDiretor[PENAL]',
        'Coordenador[PENAL]',
        'Supervisor[PENAL]',
        'Agente1Penal[PENAL]',
        'Agente2Penal[PENAL]',
        'Agente3Penal[PENAL]'
    },
    ['WEAPON_CARBINERIFLE_MK2'] = {
        'LiderPolicia',
        'Coronel',
        'TenCoronel',
        'Major',
        
        -- Polícia
        'Capitão',
        '1Tenente',
        '2Tenente',
        'AspOficial',
        
        -- Dip
        'Delegado',
        'DelegadoAdj',
        'AgenteEspecial',
        'Inspetor',
        'Investigador',
        'Perito',
        
        -- Polícia Penal
        'Diretor[PENAL]',
        'ViceDiretor[PENAL]',
        'Coordenador[PENAL]'
    }
}

config.itens = {
    -- CONFIGURAÇÃO DAS ARMAS OU KITS
    ['police'] = {
        ['WEAPON_STUNGUN'] = {
            type = 'Arma de Choque',
            name = 'Taser',
            caliber = '',
            color = '#333333',
            image = 'https://i.ibb.co/PztcwkL/WEAPON-STUNGUN.png',
            callback = function(source, user_id)
                vCLIENT._giveWeapons(source, {['WEAPON_STUNGUN'] = {ammo = -1}})
                TriggerClientEvent('Notify', source, 'sucesso', 'Taser Equipada.')
            end,
            position = 3
        },
        ['WEAPON_FLASHLIGHT'] = {
            type = 'Equipamento',
            name = 'Lanterna',
            caliber = '',
            color = '#333333',
            image = 'https://i.ibb.co/nQbr9xv/WEAPON-FLASHLIGHT.png',
            callback = function(source, user_id)
                vCLIENT._giveWeapons(source, {['WEAPON_FLASHLIGHT'] = {ammo = -1}})
                TriggerClientEvent('Notify', source, 'sucesso', 'Lanterna Equipada.')
            end,
            position = 10
        },
        ['WEAPON_COMBATPISTOL'] = {
            type = 'Pistola',
            name = 'Glock G19',
            caliber = '9MM',
            color = '#333333',
            image = 'https://i.ibb.co/PT9NzR4/WEAPON-COMBATPISTOL.png',
            callback = function(source, user_id)
                vCLIENT._giveWeapons(source, {['WEAPON_COMBATPISTOL'] = {ammo = 250}})
                TriggerClientEvent('Notify', source, 'sucesso', 'Glock G19 Equipada.')
            end,
            position = 4
        },
        ['WEAPON_PISTOL'] = {
            type = 'Pistola',
            name = 'Taurus',
            caliber = '9MM',
            color = '#333333',
            image = 'https://i.ibb.co/g6k2Td2/WEAPON-PISTOL.png',
            callback = function(source, user_id)
                vCLIENT._giveWeapons(source, {['WEAPON_PISTOL'] = {ammo = 250}})
                TriggerClientEvent('Notify', source, 'sucesso', 'Glock G19 Equipada.')
            end,
            position = 5
        },
        ['WEAPON_SMG'] = {
            type = 'Submetralhadora',
            name = 'MP5',
            caliber = '9MM',
            color = '#333333',
            image = 'https://i.ibb.co/z8pFdxY/WEAPON-SMG.png',
            callback = function(source, user_id)
                vCLIENT._giveWeapons(source, {['WEAPON_SMG'] = {ammo = 250}})
                TriggerClientEvent('Notify', source, 'sucesso', 'MP5 Equipada.')
            end,
            position = 6
        },
        ['WEAPON_SMG_MK2'] = {
            type = 'Submetralhadora',
            name = 'MP5K',
            caliber = '9MM',
            color = '#333333',
            image = 'https://i.ibb.co/Y2J44q7/image-removebg-preview-2024-02-20-T142957-256.png',
            callback = function(source, user_id)
                vCLIENT._giveWeapons(source, {['WEAPON_SMG_MK2'] = {ammo = 250}})
                TriggerClientEvent('Notify', source, 'sucesso', 'MP5 Equipada.')
            end,
            position = 6
        },
        ['WEAPON_COMBATPDW'] = {
            type = 'Submetralhadora',
            name = 'SIG SAUER MPX',
            caliber = '9MM',
            color = '#333333',
            image = 'https://i.ibb.co/VCbtLmx/WEAPON-COMBATPDW.png',
            callback = function(source, user_id)
                vCLIENT._giveWeapons(source, {['WEAPON_COMBATPDW'] = {ammo = 250}})
                TriggerClientEvent('Notify', source, 'sucesso', 'SIG SAUER MPX Equipada.')
            end,
            position = 6
        },
        ['WEAPON_SPECIALCARBINE'] = {
            type = 'fuzil',
            name = 'Parafal',
            caliber = '7.62MM',
            color = '#333333',
            image = 'https://i.ibb.co/TkgXGbT/WEAPON-SPECIALCARBINE.png',
            callback = function(source, user_id)
                vCLIENT._giveWeapons(source, {['WEAPON_SPECIALCARBINE'] = {ammo = 250}})
                TriggerClientEvent('Notify', source, 'sucesso', 'Parafal Equipada.')
            end,
            position = 7
        },
        ['WEAPON_CARBINERIFLE'] = {
            type = 'Fuzil de Precisão',
            name = 'M4A1',
            caliber = '5.56MM',
            color = '#333333',
            image = 'https://i.ibb.co/1bQB8Hs/WEAPON-CARBINERIFLE.png',
            callback = function(source, user_id)
                vCLIENT._giveWeapons(source, {['WEAPON_CARBINERIFLE'] = {ammo = 250}})
                TriggerClientEvent('Notify', source, 'sucesso', 'M4A1 Equipada.')
            end,
            position = 8
        },
        ['WEAPON_CARBINERIFLE_MK2'] = {
            type = 'Fuzil de Precisão',
            name = 'AR15',
            caliber = '5.56MM',
            color = '#333333',
            image = 'https://i.ibb.co/RpcTTn8/WEAPON-CARBINERIFLE-MK2.png',
            callback = function(source, user_id)
                vCLIENT._giveWeapons(source, {['WEAPON_CARBINERIFLE_MK2'] = {ammo = 250}})
                TriggerClientEvent('Notify', source, 'sucesso', 'AR15 Equipada.')
            end,
            position = 9
        },
        ['WEAPON_NIGHTSTICK'] = {
            type = 'equipamento',
            name = 'Cassetete',
            caliber = '',
            color = '#333333',
            image = 'https://i.ibb.co/6N10K1m/WEAPON-NIGHTSTICK.png',
            callback = function(source, user_id)
                vCLIENT._giveWeapons(source, {['WEAPON_NIGHTSTICK'] = {ammo = 250}})
                TriggerClientEvent('Notify', source, 'sucesso', 'Cassetete Equipado.')
            end,
            position = 2
        },
        ['WEAPON_PEPPERSPRAY'] = {
            type = 'equipamento',
            name = 'Spray de Pimenta',
            caliber = '',
            color = '#333333',
            image = 'https://i.ibb.co/GWzS1GS/image-removebg-preview-1.png',
            callback = function(source, user_id)
                vCLIENT._giveWeapons(source, {['WEAPON_PEPPERSPRAY'] = {ammo = 0}})
                TriggerClientEvent('Notify', source, 'sucesso', 'Spray Equipado.')
            end,
            position = 11
        },
        ['WEAPON_ANTIDOTE'] = {
            type = 'equipamento',
            name = 'Antidoto de Pimenta',
            caliber = '',
            color = '#333333',
            image = 'https://i.ibb.co/qNzMg6w/image-removebg-preview-2.png',
            callback = function(source, user_id)
                vCLIENT._giveWeapons(source, {['WEAPON_ANTIDOTE'] = {ammo = 0}})
                TriggerClientEvent('Notify', source, 'sucesso', 'Antidoto Equipado.')
            end,
            position = 11
        },
        ['Colete'] = {
            type = 'acessórios',
            name = 'Colete',
            caliber = '',
            color = '#333333',
            image = 'https://i.ibb.co/XYcpBHn/body-armor.png',
            callback = function(source, user_id)
            TriggerClientEvent('Notify', source, 'sucesso', 'Colete')
                vRPclient._setArmour(source, 100)
            end,
            position = 1
        }
    },
  ['hospital'] = {
    ['KIT Patrulha'] = {
        type = 'acessórios',
        name = 'KIT Patrulha',
        caliber = '',
        color = '#333333',
        image = 'https://i.ibb.co/BnGVyrP/roupas.png',
        callback = function(source, user_id)
        TriggerClientEvent('Notify', source, 'sucesso', 'Kit Patrulha Equipado.')
            UtilsClass:giveKitItens(
                source,
                user_id,
                {
                    ['radio'] = {
                        amount = 1,
                        cooldown = 40 * minutes
                    },
                    ['roupas'] = {
                        amount = 1,
                        cooldown = 40 * minutes
                    },
                }
            )
            vRPclient._setArmour(source, 0)
        end,
        position = 1
    }
  },  
}


config.permissions = {
    -- CONFIGURAÇÃO Arsenal
    ['police'] = {'policia.permissao'},
    ['hospital'] = {'perm.jornal'},
}

config.locations = {

    {
        coords = vector3(457.1, -996.68, 35.06),
        configuration = 'police',
        text = '[~g~ E ~w~] para Arsenal',
        distance = 2.3
    },
    {
        coords = vector3(1155.3,-345.17,67.33),
        configuration = 'police',
        text = '[~g~ E ~w~] para Arsenal',
        distance = 0.1
    },
    {
        coords = vector3(110.14,-378.21,98.0),
        configuration = 'police',
        text = '[~g~ E ~w~] Abrir Arsenal',
        distance = 2.3
    },{
        coords = vector3(114.23,-365.64,98.0),
        configuration = 'hospital',
        text = '[~g~ E ~w~] Baú Ilegal',
        distance = 2.3
    },{
        coords = vector3(105.99,-362.7,98.0),
        configuration = 'hospital',
        text = '[~g~ E ~w~] Baú Legal',
        distance = 2.3
    },{
        coords = vector3(26.27,-1346.72,29.49),
        configuration = 'hospital',
        text = '[~g~ E ~w~] Abrir Loja',
        distance = 2.3
    },
    {
        coords = vector3(2556.78,382.63,108.61),
        configuration = 'hospital',
        text = '[~g~ E ~w~] Abrir Loja',
        distance = 2.3
    },
    {
        coords = vector3(1729.59,6414.81,35.03),
        configuration = 'hospital',
        text = '[~g~ E ~w~] Abrir Loja',
        distance = 2.3
    },
    {
        coords = vector3(1961.37,3741.28,32.33),
        configuration = 'hospital',
        text = '[~g~ E ~w~] Abrir Loja',
        distance = 2.3
    },
    {
        coords = vector3(2678.58,3281.15,55.23),
        configuration = 'hospital',
        text = '[~g~ E ~w~] Abrir Loja',
        distance = 2.3
    },
    {
        coords = vector3(-3242.58,1001.86,12.82),
        configuration = 'hospital',
        text = '[~g~ E ~w~] Abrir Loja',
        distance = 2.3
    },
    {
        coords = vector3(-3039.87,586.05,7.9),
        configuration = 'hospital',
        text = '[~g~ E ~w~] Abrir Loja',
        distance = 2.3
    },
    {
        coords = vector3(1163.5,-323.11,69.2),
        configuration = 'hospital',
        text = '[~g~ E ~w~] Abrir Loja',
        distance = 2.3
    },
    {
        coords = vector3(-1223.12,-907.34,12.32),
        configuration = 'hospital',
        text = '[~g~ E ~w~] Abrir Loja',
        distance = 2.3
    },
    {
        coords = vector3(115.86,-363.28,98.0),
        configuration = 'hospital',
        text = '[~g~ E ~w~] Baú DIP Porte',
        distance = 2.3
    },
    {
        coords = vector3(-48.15,-1757.6,29.42),
        configuration = 'hospital',
        text = '[~g~ E ~w~] Baú DIP Porte',
        distance = 2.3
    },
    {
        coords = vector3(385.82,-826.78,29.3),
        configuration = 'hospital',
        text = '[~g~ E ~w~] Baú DIP Porte',
        distance = 2.3
    },
    {
        coords = vector3(1364.04,-285.53,171.35),
        configuration = 'hospital',
        text = '[~g~ E ~w~] Baú DIP Porte',
        distance = 2.3
    },
    {
        coords = vector3(1363.44,-290.32,165.77),
        configuration = 'hospital',
        text = '[~g~ E ~w~] Baú DIP Porte',
        distance = 2.3
    },
    {
        coords = vector3(1391.56,1158.78,114.29),
        configuration = 'hospital',
        text = '[~g~ E ~w~] Baú DIP Porte',
        distance = 2.3
    },
    {
        coords = vector3(1395.29,1149.95,114.33),
        configuration = 'hospital',
        text = '[~g~ E ~w~] Baú DIP Porte',
        distance = 2.3
    },
    {
        coords = vector3(-313.12,1516.77,364.78),
        configuration = 'hospital',
        text = '[~g~ E ~w~] Baú DIP Porte',
        distance = 2.3
    },
    {
        coords = vector3(-309.63,1519.82,367.73),
        configuration = 'hospital',
        text = '[~g~ E ~w~] Baú DIP Porte',
        distance = 2.3
    },
    {
        coords = vector3(-861.08,-1843.91,31.29),
        configuration = 'hospital',
        text = '[~g~ E ~w~] Baú Egito',
        distance = 2.3
    },
    {
        coords = vector3(-862.06,-1852.97,31.29),
        configuration = 'hospital',
        text = '[~g~ E ~w~] Baú Egito',
        distance = 2.3
    },
    {
        coords = vector3(-508.24,2085.79,191.11),
        configuration = 'hospital',
        text = '[~g~ E ~w~] Baú nigéria',
        distance = 2.3
    },
    {
        coords = vector3(-510.79,2083.43,188.16),
        configuration = 'hospital',
        text = '[~g~ E ~w~] Baú nigéria',
        distance = 2.3
    },
    {
        coords = vector3(-3157.92,1563.31,37.27),
        configuration = 'hospital',
        text = '[~g~ E ~w~] Baú mafia',
        distance = 2.3
    },
    {
        coords = vector3(-3153.66,1564.24,37.27),
        configuration = 'hospital',
        text = '[~g~ E ~w~] Baú mafia',
        distance = 2.3
    },
    {
        coords = vector3(427.56,6.04,91.93),
        configuration = 'hospital',
        text = '[~g~ E ~w~] Baú mafia02',
        distance = 2.3
    },
    {
        coords = vector3(432.88,9.02,91.93),
        configuration = 'hospital',
        text = '[~g~ E ~w~] Baú mafia02',
        distance = 2.3
    },
    {
        coords = vector3(125.02,-3012.79,7.04),
        configuration = 'hospital',
        text = '[~g~ E ~w~] Baú roxos',
        distance = 2.3
    },
    {
        coords = vector3(146.79,-3007.79,7.04),
        configuration = 'hospital',
        text = '[~g~ E ~w~] Baú roxos',
        distance = 2.3
    },
    {
        coords = vector3(798.7,-294.01,66.51),
        configuration = 'hospital',
        text = '[~g~ E ~w~] Baú Escocia',
        distance = 2.3
    },
    {
        coords = vector3(799.36,-293.65,69.45),
        configuration = 'hospital',
        text = '[~g~ E ~w~] Baú Escocia',
        distance = 2.3
    },
    {
        coords = vector3(707.31,-966.99,30.41),
        configuration = 'hospital',
        text = '[~g~ E ~w~] Venda Joias',
        distance = 2.3
    },
    {
        coords = vector3(705.71,-963.74,30.4),
        configuration = 'hospital',
        text = '[~g~ E ~w~] Compra itens roubo',
        distance = 2.3
    },
    {
        coords = vector3(306.91,-584.47,43.29),
        configuration = 'hospital',
        text = '[~g~ E ~w~] Loja Hospital',
        distance = 2.3
    },
    -- {
    --     coords = vector3(108.91,-378.0,49.49),
    --     configuration = 'hospital',
    --     text = '[~g~ E ~w~] Baú DIP Porte',
    --     distance = 2.3
    -- },
    -- {
    --     coords = vector3(-949.33,-2045.67,9.4),
    --     configuration = 'police',
    --     text = '[[~g~ E ~w~]] Arsenal',
    --     distance = 2.3
    -- },
    -- {
    --     coords = vector3(-430.91,-324.8,34.91),
    --     configuration = 'hospital',
    --     text = '[[~g~ E ~w~]] Arsenal',
    --     distance = 2.3
    -- },
}
