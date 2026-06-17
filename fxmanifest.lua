fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name 'AxDVAll'
author 'SpunkyDunkie'
version '1.0.0'
description 'Command to delete all empty vehicles in the world.'

server_scripts {
    'axdvall/server.lua',
    'configs/axdvall.config.lua'
}

client_scripts {
    'axdvall/entityiter.lua',
    'axdvall/client.lua'
}