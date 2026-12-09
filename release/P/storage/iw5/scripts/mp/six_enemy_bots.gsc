/*
	six_enemy_bots
	Always spawn exactly 1 bot on the team OPPOSITE the host. (was 6 - changed for alchemy; original in storage/iw5/alchemy_backups)

	If more than 1 bot ever exists, excess get kicked.
	If you switch teams mid-match, the bots flip to the other side automatically.

	Bot NAMES are now handled by Plutonium itself, reading from
		<storage>/iw5/bots.txt
	(one name per line). Edit that file to change names.
*/

#include common_scripts\utility;
#include maps\mp\_utility;
#include maps\mp\bots\_bot_utility;

init()
{
	// Lock fill behavior
	setDvar( "bots_manage_fill",        1 );
	setDvar( "bots_manage_fill_mode",   1 );  // only bots count toward fill
	setDvar( "bots_manage_fill_kick",   1 );  // kick excess
	setDvar( "bots_manage_fill_spec",   1 );
	setDvar( "bots_team_force",         1 );  // force bots to assigned team

	level thread watch_host_team();
}

/*
	Watch the host's team and point bots at the opposite side.
*/
watch_host_team()
{
	last_team = "";

	for ( ;; )
	{
		wait 1;

		host = get_host_player();

		if ( !isdefined( host ) )
			continue;

		if ( !isdefined( host.pers[ "team" ] ) )
			continue;

		host_team = host.pers[ "team" ];

		if ( host_team != "allies" && host_team != "axis" )
			continue;

		if ( host_team == last_team )
			continue;

		last_team = host_team;

		if ( host_team == "allies" )
			setDvar( "bots_team", "axis" );
		else
			setDvar( "bots_team", "allies" );
	}
}

/*
	Find the host. Prefer the bot_host flag set by Bot Warfare; fall back to
	the first non-bot player.
*/
get_host_player()
{
	for ( i = 0; i < level.players.size; i++ )
	{
		p = level.players[ i ];

		if ( !isdefined( p ) )
			continue;

		if ( isdefined( p.pers[ "bot_host" ] ) && p.pers[ "bot_host" ] )
			return p;
	}

	for ( i = 0; i < level.players.size; i++ )
	{
		p = level.players[ i ];

		if ( !isdefined( p ) )
			continue;

		if ( !isSubStr( p getguid() + "", "bot" ) )
			return p;
	}

	return undefined;
}
