fx_version 'cerulean'
game 'gta5'

author 'OppoNoppo'
description 'op-drugs'
version '1.0.0'
lua54 'true'

file 'data/**/*.lua'
file 'language/**/*.lua'

shared_script '@oxmysql/lib/MySQL.lua'
shared_script '@es_extended/imports.lua'
shared_script '@ox_lib/init.lua'

shared_script 'shared-config.lua'
shared_script 'shared/**/*.lua'
shared_script 'language/loader.lua'

shared_script 'modules/module-config.lua'
shared_script 'modules/**/config.lua'
shared_script 'modules/**/shared.lua'
shared_script 'modules/**/shared/**/*.lua'
server_script 'modules/**/server.lua'
server_script 'modules/**/server/**/*.lua'
client_script 'modules/**/client.lua'
client_script 'modules/**/client/**/*.lua'

-- Needs to be loaded before the main.lua
client_script 'client-config.lua'
-- client_script 'client/objects/**/*.lua'
-- client_script 'client/functions/**/*.lua'

client_script 'client/*.lua'
client_script 'client/processes/**/*.lua'

server_script 'server-config.lua'
server_script 'server/**/*.lua'
