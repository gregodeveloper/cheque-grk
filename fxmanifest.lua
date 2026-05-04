fx_version "bodacious"
game "gta5"
lua54 "yes"

ui_page "html/check_panel.html"

files {
    "html/check_panel.html"
}

client_scripts {
    "@vrp/lib/Utils.lua",
    "client-side/*"
}

server_scripts {
    "@vrp/lib/Utils.lua",
    "server-side/*"
}