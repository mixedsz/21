shared_script '@WaveShield/resource/include.lua'
shared_script '@WaveShield/resource/waveshield.js'

fx_version 'adamant'
games { 'gta5' }


shared_script '@es_extended/imports.lua'


client_scripts {
	'config.lua',
	"client/*",
}


server_scripts {
	'@mysql-async/lib/MySQL.lua',
	"server/*",
}

ui_page 'html/scoreboard.html'

files {
	'html/scoreboard.html',
	'html/style.css',
	'html/listener.js'
}