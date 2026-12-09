/*
	bots_no_killstreaks
	Disables Bot Warfare bots from using killstreaks.
	Bots still earn them on the scoreboard, they just won't trigger the
	streak (no UAVs, predators, choppers, nukes, etc. from bots).

	Re-enable by deleting this file or setting /bots_play_killstreak 1.
*/

init()
{
	setDvar( "bots_play_killstreak", 0 );
}
