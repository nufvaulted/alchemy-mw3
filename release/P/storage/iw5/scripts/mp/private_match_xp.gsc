/*
	private_match_xp
	Just sets a per-spawn match bonus value. Doesn't flip xblive_privatematch
	or any other engine flags — those caused the broken end-of-match state.

	Tunables:
		/match_bonus_min   default 100
		/match_bonus_max   default 2000
*/

#include common_scripts\utility;
#include maps\mp\_utility;

init()
{
	setDvarIfUninitialized( "match_bonus_min", 100 );
	setDvarIfUninitialized( "match_bonus_max", 2000 );

	level thread on_player_connect();
}

on_player_connect()
{
	for ( ;; )
	{
		level waittill( "connected", player );

		if ( isSubStr( player getguid() + "", "bot" ) )
			continue;

		player thread match_bonus_per_spawn();
	}
}

match_bonus_per_spawn()
{
	self endon( "disconnect" );

	min = getDvarInt( "match_bonus_min" );
	max = getDvarInt( "match_bonus_max" );

	if ( max <= min )
		max = min + 1;

	for ( ;; )
	{
		self waittill( "spawned_player" );
		self.matchBonus = randomIntRange( min, max );
	}
}
