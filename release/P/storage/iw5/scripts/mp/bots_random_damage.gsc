/*
	bots_random_damage
	When a bot hits a real player:
	  1. The first N hits per life do ZERO damage (grace period)
	  2. From hit N+1 onward, damage is randomized between bot_dmg_min and bot_dmg_max

	Tunables (live in console):
		/bot_dmg_min          default 1     min random damage past grace
		/bot_dmg_max          default 100   max random damage past grace
		/bot_dmg_grace_hits   default 2     bot hits per life that do 0 damage

	Real-player vs real-player damage is untouched. Bot-vs-bot is untouched.
	Damage from killstreaks (predator, helis, etc.) owned by a bot is also
	untouched — only direct weapon hits go through this path.
*/

#include common_scripts\utility;
#include maps\mp\_utility;
#include maps\mp\bots\_bot_utility;

init()
{
	setDvar( "bot_dmg_min",        1 );
	setDvar( "bot_dmg_max",        100 );
	setDvar( "bot_dmg_grace_hits", 2 );

	level thread hook_after_botwarfare();
	level thread on_player_connect();
}

/*
	Bot Warfare hooks level.callbackPlayerDamage right after "prematch_over".
	We chain ours on top by waiting one extra frame after that.
*/
hook_after_botwarfare()
{
	level waittill( "prematch_over" );
	wait 0.1;

	level.brd_prev_dmg_callback = level.callbackPlayerDamage;
	level.callbackPlayerDamage  = ::random_damage_callback;
}

/*
	Reset the per-life bot-hit counter on every spawn.
*/
on_player_connect()
{
	for ( ;; )
	{
		level waittill( "connected", player );

		if ( isSubStr( player getguid() + "", "bot" ) )
			continue;

		player thread reset_grace_on_spawn();
	}
}

reset_grace_on_spawn()
{
	self endon( "disconnect" );

	for ( ;; )
	{
		self waittill( "spawned_player" );
		self.bot_hit_count = 0;
	}
}

random_damage_callback( eInflictor, eAttacker, iDamage, iDFlags, sMeansOfDeath, sWeapon, vPoint, vDir, sHitLoc, timeOffset )
{
	if ( isdefined( eAttacker )
	  && isPlayer( eAttacker )
	  && eAttacker is_bot()
	  && isdefined( self )
	  && !( self is_bot() )
	  && iDamage > 0 )
	{
		if ( !isdefined( self.bot_hit_count ) )
			self.bot_hit_count = 0;

		self.bot_hit_count++;

		grace = getDvarInt( "bot_dmg_grace_hits" );
		if ( grace < 0 ) grace = 0;

		if ( self.bot_hit_count <= grace )
		{
			// Grace period — no damage applied
			iDamage = 0;
		}
		else
		{
			mn = getDvarInt( "bot_dmg_min" );
			mx = getDvarInt( "bot_dmg_max" );

			if ( mn < 1 )  mn = 1;
			if ( mx < mn ) mx = mn;

			if ( mn == mx )
				iDamage = mn;
			else
				iDamage = randomIntRange( mn, mx + 1 );
		}
	}

	self [[ level.brd_prev_dmg_callback ]](
		eInflictor, eAttacker, iDamage, iDFlags, sMeansOfDeath,
		sWeapon, vPoint, vDir, sHitLoc, timeOffset
	);
}
