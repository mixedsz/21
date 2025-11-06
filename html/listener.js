var visable = false;
var config = null;

$(function () {
	window.addEventListener('message', function (event) {

		switch (event.data.action) {
			case 'initConfig':
				config = event.data.config;
				initializeJobsUI();
				break;

			case 'toggle':
				if (visable) {
					$('#wrap').hide();
				} else {
					$('#wrap').show();
				}

				visable = !visable;
				break;

			case 'close':
				$('#wrap').hide();
				visable = false;
				break;

			case 'toggleID':

				if (event.data.state) {
					$('td:nth-child(2),th:nth-child(2)').show();
					$('td:nth-child(5),th:nth-child(5)').show();
					$('td:nth-child(8),th:nth-child(8)').show();
					$('td:nth-child(11),th:nth-child(11)').show();
				}

				break;

			case 'updatePlayerJobs':
				var jobs = event.data.jobs;

				$('#player_count').html(jobs.player_count);

				$('#ambulance').html(jobs.ambulance);
				$('#police').html(jobs.police);

				$('#unemployed').html(jobs.player_count);
				$('#lawyer').html(jobs.lawyer);
				break;
			case 'updatePlayerJobs':
				updateJobCounts(event.data.jobs);
				break;
			case 'updateScroller':
				if (event.data.scroll)
                {
                    $('.playerlist').css('overflow-y', 'scroll')
                } else {
                    $('.playerlist').css('overflow-y', 'hidden')
                }
				break;
			case 'updatePlayerList':
				$('#playerlist tr:gt(0)').remove();
				$('#playerlist').append(event.data.players);
				applyPingColor();
				break;
			case 'updatePing':
				updatePing(event.data.players);
				applyPingColor();
				break;
			case 'updateStaff':

				$('#mod').html(event.data.mod);
				$('#admin').html(event.data.admin);
				$('#superadmin').html(event.data.superadmin);
				break;
			case 'updateServerInfo':
				if (event.data.maxPlayers) {
					$('#max_players').html(event.data.maxPlayers);
				}

				if (event.data.playTime) {
					$('#play_time').html(event.data.playTime);
				}

				break;

			default:
				console.log('esx_scoreboard: unknown action!');
				break;
		}
	}, false);
});

function applyPingColor() {
	$('#playerlist tr').each(function () {
		$(this).find('td:nth-child(3),td:nth-child(6),td:nth-child(9),td:nth-child(12)').each(function () {
			var ping = $(this).html();
			var color = 'green';

			if (ping > 150 && ping < 300) {
				color = 'orange';
			} else if (ping >= 300) {
				color = 'red';
			}

			$(this).css('color', color);
			$(this).html(ping + " <span style='color:white;'></span>");
		});

	});
}

// Todo: not the best code
function updatePing(players) {
	jQuery.each(players, function (index, element) {
		if (element != null) {
			$('#playerlist tr:not(.heading)').each(function () {
				$(this).find('td:nth-child(2):contains(' + element.id + ')').each(function () {
					$(this).parent().find('td').eq(2).html(element.ping);
				});
				$(this).find('td:nth-child(5):contains(' + element.id + ')').each(function () {
					$(this).parent().find('td').eq(5).html(element.ping);
				});
				$(this).find('td:nth-child(8):contains(' + element.id + ')').each(function () {
					$(this).parent().find('td').eq(8).html(element.ping);
				});
				$(this).find('td:nth-child(11):contains(' + element.id + ')').each(function () {
					$(this).parent().find('td').eq(11).html(element.ping);
				});
			});
		}
	});
}
function sortPlayerList() {
	var table = $('#playerlist'),
		rows = $('tr:not(.heading)', table);
	rows.sort(function(a, b) {
		var keyA = $('td', a).eq(1).html();
		var keyB = $('td', b).eq(1).html();
		return (keyA - keyB);
	});
	rows.each(function(index, row) {
		table.append(row);
	});
}

function initializeJobsUI() {
	if (!config || !config.Jobs) return;
	
	var jobsHtml = '';
	config.Jobs.forEach(function(job) {
		var color = job.color || '#8b5cf6';
		jobsHtml += '<p style="color:#ffffff;"><i class="' + job.icon + '" style="color: ' + color + ';"></i> ' + job.displayName + ': <span id="' + job.name + '">0</span></p>';
	});
	
	$('.jobs').html(jobsHtml);
	
	// Update banner if configured
	if (config.Settings && config.Settings.showBanner && config.Settings.bannerUrl) {
		$('.hero-image').css('background-image', 'url("' + config.Settings.bannerUrl + '")');
	}
}

function updateJobCounts(jobs) {
	if (!config || !config.Jobs) return;
	
	config.Jobs.forEach(function(job) {
		var count = jobs[job.name] || 0;
		$('#' + job.name).html(count);
	});
	
	// Update player count
	if (jobs.player_count !== undefined) {
		$('#player_count').html(jobs.player_count);
	}
}