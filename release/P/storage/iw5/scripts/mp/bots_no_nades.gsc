/*
	bots_no_nades
	Disables Bot Warfare bots from throwing grenades (frags, semtex, etc).
	Smoke / flashbang / stun handling is separate from bots_play_nade and
	usually stays off-by-default unless their loadout calls for it.

	Re-enable by deleting this file or setting /bots_play_nade 1.
*/

init()
{
	setDvar( "bots_play_nade", 0 );
}
