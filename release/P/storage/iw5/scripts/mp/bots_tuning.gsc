/*
	bots_tuning — RESTORED TO BOT WARFARE DEFAULTS.
	(Just deleting the script wouldn't restore the dvars because Plutonium
	keeps them at whatever was last set. So we explicitly write the defaults
	back at every level start.)

	If you're sure the defaults stuck, you can delete this file.
*/

init()
{
	setDvar( "bots_play_knife",             1 );
	setDvar( "bots_play_take_carepackages", 1 );
	setDvar( "bots_play_obj",               0 );  // no plants/defuses/caps
	setDvar( "bots_play_camp",              1 );
	setDvar( "bots_play_ads",               0 );  // bots hipfire only
	setDvar( "bots_play_aim",               1 );

	// No juggernaut / martyrdom / laststand
	setDvar( "bots_loadout_allow_op",       0 );
	// Filter out trash guns/perks
	setDvar( "bots_loadout_reasonable",     1 );
	// No jumpshot/dropshot tryhards
	setDvar( "bots_play_jumpdrop",          0 );

	// Skill: 3 (slightly below medium so the per-bot tuning feels right)
	setDvar( "bots_skill",                  3 );
	setDvar( "bots_skill_min",              3 );
	setDvar( "bots_skill_max",              3 );
}
