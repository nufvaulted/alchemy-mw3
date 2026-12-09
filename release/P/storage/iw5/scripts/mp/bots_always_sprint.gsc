/*
	bots_always_sprint
	Forces every bot to a 100% sprint behavior (MW2 Extreme Conditioning vibe)
	and removes the minimum-distance threshold that would otherwise stop them
	from sprinting near targets.

	Bots will still drop sprint to fire (you can't shoot while sprinting in
	MW3), but as soon as they're moving without a target in front of them
	they'll be sprinting.
*/

#include common_scripts\utility;
#include maps\mp\_utility;
#include maps\mp\bots\_bot_utility;

init()
{
	level thread on_bot_connected();
	level thread strip_min_sprint_distance();
}

on_bot_connected()
{
	for ( ;; )
	{
		level waittill( "bot_connected", bot );

		if ( !isdefined( bot ) )
			continue;

		if ( !isdefined( bot.pers[ "bots" ] ) )
			bot.pers[ "bots" ] = [];

		if ( !isdefined( bot.pers[ "bots" ][ "behavior" ] ) )
			bot.pers[ "bots" ][ "behavior" ] = [];

		bot.pers[ "bots" ][ "behavior" ][ "sprint" ] = 100;
	}
}

/*
	Bot Warfare squares level.bots_minsprintdistance during _bot::init().
	We zero it after init has finished so bots will sprint at any distance,
	not just when targets are far away.
*/
strip_min_sprint_distance()
{
	wait 5;  // let _bot::init() run first

	level.bots_minsprintdistance = 0;
}
