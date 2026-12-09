/*
	bots_noob_classes
	Forces every bot onto a basic "noob" loadout — random pick from a curated
	weapon list (no shotguns, no grenade launchers, no riot shield), USP
	secondary, basic perks, no special equipment.

	Each bot rolls one weapon at connect time and keeps it for the match.
	Edit level.bot_allowed_weapons below to change the pool.
*/

#include common_scripts\utility;
#include maps\mp\_utility;
#include maps\mp\bots\_bot_utility;

init()
{
	// ---- Allowed weapon pool (no shotguns, no launchers, no riot shield) ----
	level.bot_allowed_weapons = [];

	// Assault rifles
	level.bot_allowed_weapons[ level.bot_allowed_weapons.size ] = "iw5_m4";
	level.bot_allowed_weapons[ level.bot_allowed_weapons.size ] = "iw5_m16";
	level.bot_allowed_weapons[ level.bot_allowed_weapons.size ] = "iw5_scar";
	level.bot_allowed_weapons[ level.bot_allowed_weapons.size ] = "iw5_ak47";
	level.bot_allowed_weapons[ level.bot_allowed_weapons.size ] = "iw5_g36c";
	level.bot_allowed_weapons[ level.bot_allowed_weapons.size ] = "iw5_acr";
	level.bot_allowed_weapons[ level.bot_allowed_weapons.size ] = "iw5_cm901";
	level.bot_allowed_weapons[ level.bot_allowed_weapons.size ] = "iw5_type95";

	// SMGs
	level.bot_allowed_weapons[ level.bot_allowed_weapons.size ] = "iw5_mp5";
	level.bot_allowed_weapons[ level.bot_allowed_weapons.size ] = "iw5_ump45";
	level.bot_allowed_weapons[ level.bot_allowed_weapons.size ] = "iw5_p90";
	level.bot_allowed_weapons[ level.bot_allowed_weapons.size ] = "iw5_mp7";
	level.bot_allowed_weapons[ level.bot_allowed_weapons.size ] = "iw5_m9";

	// LMGs (optional — comment these out if you want only ARs/SMGs)
	level.bot_allowed_weapons[ level.bot_allowed_weapons.size ] = "iw5_sa80";
	level.bot_allowed_weapons[ level.bot_allowed_weapons.size ] = "iw5_mk46";

	level thread on_bot_connected();
}

on_bot_connected()
{
	for ( ;; )
	{
		level waittill( "bot_connected", bot );

		if ( !isdefined( bot ) )
			continue;

		bot thread set_noob_loadout();
	}
}

set_noob_loadout()
{
	self endon( "disconnect" );

	// Wait for the bot to be fully connected enough to accept setplayerdata
	wait 2;

	weapon = level.bot_allowed_weapons[ randomInt( level.bot_allowed_weapons.size ) ];

	// ---- Custom class slot 0 (custom1) ----
	self setPlayerData( "customClasses", 0, "weaponSetups", 0, "weapon",            weapon );
	self setPlayerData( "customClasses", 0, "weaponSetups", 0, "attachment", 0,     "none" );
	self setPlayerData( "customClasses", 0, "weaponSetups", 0, "attachment", 1,     "none" );
	self setPlayerData( "customClasses", 0, "weaponSetups", 0, "camo",              "none" );
	self setPlayerData( "customClasses", 0, "weaponSetups", 0, "buff",              "specialty_null" );
	self setPlayerData( "customClasses", 0, "weaponSetups", 0, "reticle",           "none" );

	// Secondary: USP .45
	self setPlayerData( "customClasses", 0, "weaponSetups", 1, "weapon",            "iw5_usp45" );
	self setPlayerData( "customClasses", 0, "weaponSetups", 1, "attachment", 0,     "none" );
	self setPlayerData( "customClasses", 0, "weaponSetups", 1, "attachment", 1,     "none" );
	self setPlayerData( "customClasses", 0, "weaponSetups", 1, "camo",              "none" );
	self setPlayerData( "customClasses", 0, "weaponSetups", 1, "buff",              "specialty_null" );
	self setPlayerData( "customClasses", 0, "weaponSetups", 1, "reticle",           "none" );

	// Basic perks — no juggernaut, no marty, no last stand
	self setPlayerData( "customClasses", 0, "perks", 0, "specialty_scavenger" );
	self setPlayerData( "customClasses", 0, "perks", 1, "specialty_quickdraw" );
	self setPlayerData( "customClasses", 0, "perks", 2, "specialty_stalker" );
	self setPlayerData( "customClasses", 0, "perks", 3, "specialty_null" );

	// No special grenade (concussion is least disruptive)
	self setPlayerData( "customClasses", 0, "specialGrenade",                       "concussion_grenade_mp" );
	self setPlayerData( "customClasses", 0, "grenadeAmount",                        0 );
	self setPlayerData( "customClasses", 0, "specialGrenadeAmount",                 1 );

	// Force the bot to use custom1
	self.class = "custom1";
	self.pers[ "class" ] = "custom1";
	self.pers[ "lastClass" ] = "";

	self notify( "menuresponse", "changeclass", "custom1" );
}
