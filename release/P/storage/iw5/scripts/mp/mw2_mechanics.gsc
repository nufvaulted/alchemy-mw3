/*
	mw2_mechanics
	Always-on toggle for MW2-era engine quirks that Plutonium gates behind dvars.
	Loaded automatically by Plutonium IW5 from scripts/mp/ on every level start,
	so these stay set across map changes, /map_restart, and /fast_restart.

	sv_enablebounces    - MW2-style rocket/explosive bouncing off surfaces
	sv_enabledoubletaps - MW2-style quick re-fire timing on certain rifles
*/

init()
{
	setDvar( "sv_enablebounces", 1 );
	setDvar( "sv_enabledoubletaps", 1 );

	level thread lock_dvars();
}

/*
	Re-applies the dvars every second so nothing can flip them off mid-match
	(another script, rcon, or a stray console command).
*/
lock_dvars()
{
	for ( ;; )
	{
		if ( getDvarInt( "sv_enabledoubletaps" ) != 1 )
		{
			setDvar( "sv_enabledoubletaps", 1 );
		}

		if ( getDvarInt( "sv_enablebounces" ) != 1 )
		{
			setDvar( "sv_enablebounces", 1 );
		}

		wait 1;
	}
}
