/*
	bots_humanize
	Adjusts the per-bot skill table on connect to make bots feel like real
	humans instead of frame-perfect headshot machines. Knobs hit:

		fov                -1   ->  0.3        ~140° vision instead of 360°
		init_react_time     0   -> 250 ms      they take ~quarter-second to react
		reaction_time       0   -> 200 ms      same for follow-up engagements
		bones          "j_head" ->  body+head  spreads aim (less headshot snap)
		aim_time         0.05   -> 0.15        slower lock-on
		aim_offset_amount  1    ->  2          more aim drift (less perfect)
		dist_start     100000   ->  30000      accuracy falls off at long range

	Applied 1 second after connect so it sticks past Bot Warfare's own
	per-skill setup. Re-applied every 5 seconds as a watchdog in case any
	other script tries to overwrite these values.
*/

#include common_scripts\utility;
#include maps\mp\_utility;
#include maps\mp\bots\_bot_utility;

init()
{
	level thread on_bot_connected();
}

on_bot_connected()
{
	for ( ;; )
	{
		level waittill( "bot_connected", bot );

		if ( !isdefined( bot ) )
			continue;

		bot thread humanize_skill();
	}
}

humanize_skill()
{
	self endon( "disconnect" );

	wait 1;

	for ( ;; )
	{
		if ( !isdefined( self.pers[ "bots" ] ) )
			self.pers[ "bots" ] = [];

		if ( !isdefined( self.pers[ "bots" ][ "skill" ] ) )
			self.pers[ "bots" ][ "skill" ] = [];

		self.pers[ "bots" ][ "skill" ][ "fov" ]               = 0.3;
		self.pers[ "bots" ][ "skill" ][ "init_react_time" ]   = 250;
		self.pers[ "bots" ][ "skill" ][ "reaction_time" ]     = 200;
		self.pers[ "bots" ][ "skill" ][ "bones" ]             = "j_spineupper,j_spinelower,j_head";
		self.pers[ "bots" ][ "skill" ][ "aim_time" ]          = 0.15;
		self.pers[ "bots" ][ "skill" ][ "aim_offset_amount" ] = 2;

		// Engagement range. Multiplied per weapon class:
		//   sniper/shotgun 1.0x, rifle 0.9x, SMG 0.7x, pistol 0.5x
		self.pers[ "bots" ][ "skill" ][ "dist_start" ] = 600;    // accuracy starts dropping
		self.pers[ "bots" ][ "skill" ][ "dist_max" ]   = 1200;   // won't target past this

		wait 5;
	}
}
