fx_version 'cerulean'
game 'gta5'
lua54 'yes'
author 'Rx Framework Team'
description 'Allows players quick access to a menu for various actions'
version '1.2.0'

ui_page 'web/ui/index.html'

shared_scripts {
    'config/config.lua',
    '@rx-core/shared/locale.lua',
    'locales/en.lua',
    'locales/*.lua'
}

client_scripts {
    'client/main.lua',
    'client/clothing.lua',
    'client/trunk.lua',
    'client/stretcher.lua'
}

server_scripts {
    'server/trunk.lua',
    'server/stretcher.lua'
}

files {
    'web/ui/index.html',
    'web/css/main.css',
    'web/js/main.js',
    'web/js/RadialMenu.js',
    'web/js/vendor/jquery-3.6.0.min.js',
}
