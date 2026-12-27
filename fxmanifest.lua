fx_version 'cerulean'
game 'gta5'

name 'pr-notify'
author 'PR-Scripts'
description 'Standalone notification system for FiveM'
version '1.0.0'

ui_page 'html/index.html'

files {
    'html/index.html',
    'html/style.css',
    'html/app.js'
}

client_scripts {
    'client.lua'
}

server_scripts {
    'server.lua'
}
