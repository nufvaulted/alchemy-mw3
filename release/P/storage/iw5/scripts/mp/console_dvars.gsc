/*
	console_dvars
	Cosmetic / HUD preset applied at level start and re-pushed to clients on connect.

	Covers: overhead nameplate sizing, compass marker size, UI font scales,
	texture filtering, team color (light blue), scoreboard ping text toggle,
	streamer mode, and HUD safe-area.
*/

init()
{
	// Server-side defaults
	setDvar( "cg_overheadNamesSize",        "0.65" );
	setDvar( "cg_overheadIconSize",         "1.1" );
	setDvar( "cg_overheadRankSize",         "0.5" );
	setDvar( "cg_overheadfont",             "2" );
	setDvar( "cg_overheadtitlesfont",       "2" );
	setDvar( "cg_overheadtitlesize",        "0.5" );
	setDvar( "cg_overheadnamesfarscale",    "0.7" );
	setDvar( "cg_overheadnamesfardist",     "512" );
	setDvar( "cg_overheadnamesneardist",    "64" );
	setDvar( "compassObjectiveWidth",       "17.5" );
	setDvar( "compassObjectiveHeight",      "17.5" );
	setDvar( "ui_smallFont",                "0.563" );
	setDvar( "ui_bigFont",                  "0.688" );
	setDvar( "ui_extraBigFont",             "1" );
	setDvar( "r_textureMode",               "bilinear" );
	setDvar( "r_texfiltermipmode",          "2" );
	setDvar( "cg_scoreboardPingText",       "0" );
	setDvar( "ui_streamFriendly",           true );
	setDvar( "g_teamColor_MyTeam",          "0.501961 0.8 1 1" );
	setDvar( "g_teamTitleColor_MyTeam",     "0.501961 0.8 1 1" );
	setDvar( "safearea_adjusted_vertical",  "0.65" );
	setDvar( "safearea_adjusted_horizontal","0.65" );
	setDvar( "safearea_horizontal",         "0.65" );
	setDvar( "safearea_vertical",           "0.65" );

	thread monitor_connect();
}

monitor_connect()
{
	while ( true )
	{
		level waittill( "connected", player );

		player set_all_dvars( "cg_overheadNamesSize",         "0.65" );
		player set_all_dvars( "cg_overheadIconSize",          "1.1" );
		player set_all_dvars( "cg_overheadRankSize",          "0.5" );
		player set_all_dvars( "cg_overheadfont",              "2" );
		player set_all_dvars( "cg_overheadtitlesfont",        "2" );
		player set_all_dvars( "cg_overheadtitlesize",         "0.5" );
		player set_all_dvars( "cg_overheadnamesfarscale",     "0.7" );
		player set_all_dvars( "cg_overheadnamesfardist",      "512" );
		player set_all_dvars( "cg_overheadnamesneardist",     "64" );
		player set_all_dvars( "compassObjectiveWidth",        "17.5" );
		player set_all_dvars( "compassObjectiveHeight",       "17.5" );
		player set_all_dvars( "ui_smallFont",                 "0.563" );
		player set_all_dvars( "ui_bigFont",                   "0.688" );
		player set_all_dvars( "ui_extraBigFont",              "1" );
		player set_all_dvars( "r_textureMode",                "bilinear" );
		player set_all_dvars( "r_texfiltermipmode",           "2" );
		player set_all_dvars( "cg_scoreboardPingText",        "0" );
		player set_all_dvars( "ui_streamFriendly",            true );
		player set_all_dvars( "g_teamColor_MyTeam",           "0.501961 0.8 1 1" );
		player set_all_dvars( "g_teamTitleColor_MyTeam",      "0.501961 0.8 1 1" );
		player set_all_dvars( "safearea_adjusted_vertical",   "0.65" );
		player set_all_dvars( "safearea_adjusted_horizontal", "0.65" );
		player set_all_dvars( "safearea_horizontal",          "0.65" );
		player set_all_dvars( "safearea_vertical",            "0.65" );
	}
}

set_all_dvars( dvar, val )
{
	setDvar( dvar, val );
	foreach ( player in level.players )
		player setClientDvar( dvar, val );
}
