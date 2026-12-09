/*
	Bot Warfare in-game menu DISABLED.
	The menu opens on +actionslot 1, which collides with the N=nightvision habit.
	Bots themselves still work via dvars (bots_manage_add, bots_manage_fill, etc.).

	To re-enable, restore the original line:
		level thread maps\mp\bots\_menu::init();
*/

init()
{
	setDvar( "bots_main_menu", 0 );
}
