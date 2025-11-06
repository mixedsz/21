local idVisable = true
local scoreboardDisplayed = false


local format = string.format
local insert = table.insert
local concat = table.concat


CreateThread(function()
	while not ESX.PlayerLoaded do Wait(0) end
	
	Wait(150)
	
	-- Send job configuration to NUI
	SendNUIMessage({
		action = 'initConfig',
		config = Config
	})
	
	SendNUIMessage({
		action = 'updateServerInfo',
		maxPlayers = Config.MaxPlayers,
		playTime = '00h 00m'
	})
end)

RegisterNetEvent('mercury-scoreboard:updatePing', function(connectedPlayers)
	SendNUIMessage({
		action  = 'updatePing',
		players = connectedPlayers
	})
end)
RegisterNetEvent('mercury-scoreboard:updateConnectedPlayers', function(connectedPlayers)
	UpdatePlayerTable(connectedPlayers)
end)
RegisterNetEvent('mercury-scoreboard:toggleID', function(state)
	if state then
		idVisable = state
	else
		idVisable = not idVisable
	end
	SendNUIMessage({
		action = 'toggleID',
		state = idVisable
	})
end)

function UpdatePlayerTable(connectedPlayers)
	local formattedPlayerList, num = {}, 1
	local jobCounts = {}
	local players = 0

	-- Initialize job counters based on config
	for _, job in pairs(Config.Jobs) do
		jobCounts[job.name] = 0
	end

	local scroll = false
	if #connectedPlayers >= 165 then
		scroll = true
	end


	for k,v in pairs(connectedPlayers) do
		if num == 1 then
			insert(formattedPlayerList, ('<tr><td>%s</td><td>%s</td><td>%s</td>'):format(v.name, v.id, v.ping))
			num = 2
		elseif num == 2 then
			insert(formattedPlayerList, ('<td>%s</td><td>%s</td><td>%s</td>'):format(v.name, v.id, v.ping))
			num = 3
		elseif num == 3 then
			insert(formattedPlayerList, ('<td>%s</td><td>%s</td><td>%s</td>'):format(v.name, v.id, v.ping))
			num = 4
		elseif num == 4 then
			insert(formattedPlayerList, ('<td>%s</td><td>%s</td><td>%s</td></tr>'):format(v.name, v.id, v.ping))
			num = 1
		end
		players = players + 1

		-- Count jobs dynamically based on config
		if jobCounts[v.job] ~= nil then
			jobCounts[v.job] = jobCounts[v.job] + 1
		elseif v.job == nil or v.job == '' then
			jobCounts['unemployed'] = jobCounts['unemployed'] + 1
		end
	end

	if num == 1 then
		insert(formattedPlayerList, '</tr>')
	end

	-- Add total player count
	jobCounts['player_count'] = players

	SendNUIMessage({
		action  = 'updatePlayerList',
		players = concat(formattedPlayerList)
	})
	SendNUIMessage({
		action = 'updatePlayerJobs',
		jobs   = jobCounts
	})
	SendNUIMessage({
		action = 'updateScroller',
		scroll = scroll
	})
end

function ToggleScoreBoard(source, args)
	scoreboardDisplayed = not scoreboardDisplayed
	
	if scoreboardDisplayed and IsPauseMenuActive() then
		scoreboardDisplayed = false
		return
	end
	RequestScoreboardData()
	TriggerServerEvent('mercury-scoreboard:SetOpen', scoreboardDisplayed)
	
	SetNuiFocus(scoreboardDisplayed, scoreboardDisplayed)
	SetNuiFocusKeepInput(true)
	SendNUIMessage({
		action = 'toggle'
	})
end

function RequestScoreboardData()
	local await = promise.new()

	ESX.TriggerServerCallback('mercury-scoreboard:getConnectedPlayers', function(details)
		await:resolve(details)
	end)

	Citizen.Await(await)

	UpdatePlayerTable(await.value);
end

RegisterKeyMapping("scoreboard", 'Open Scoreboard', 'keyboard', Config.OpenKey)
RegisterCommand('scoreboard', ToggleScoreBoard)

CreateThread(function()
	while true do
		local wait = 500
		if scoreboardDisplayed then
			wait = 300
			if IsPauseMenuActive() and not IsPaused then
				IsPaused = true
				ToggleScoreBoard()
			elseif not IsPauseMenuActive() and IsPaused then
				IsPaused = false
			end
		end
		Wait(wait)
	end
end)

CreateThread(function()
	local playMinute, playHour = 0, 0
	while true do
		Wait(60000)
		playMinute = playMinute + 1
		if playMinute == 60 then
			playMinute = 0
			playHour = playHour + 1
		end

		SendNUIMessage({
			action = 'updateServerInfo',
			playTime = format("%02dh %02dm", playHour, playMinute)
		})
	end
end)