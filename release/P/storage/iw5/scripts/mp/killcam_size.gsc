/*
	killcam_size
	Override of maps\mp\gametypes\_killcam::initKCElements so the killcam
	HUD font sizes are tunable via dvars instead of hard-coded.

	Tune live from the console (~):
		/killcam_skip_scale  <float>   default 1.8   "FINAL KILL" big text
		/killcam_other_scale <float>   default 1.6   "killed by ..." text
		/killcam_timer_scale <float>   default 1.2   red countdown timer

	Set to 0 to hide that element entirely.
	Changes apply on the next killcam (the elements are re-created each time).
*/

init()
{
	setDvarIfUninitialized( "killcam_skip_scale",  1.8 );
	setDvarIfUninitialized( "killcam_other_scale", 1.6 );
	setDvarIfUninitialized( "killcam_timer_scale", 1.2 );

	replacefunc( maps\mp\gametypes\_killcam::initKCElements, ::initKCElements_override );
}

initKCElements_override()
{
	skipScale  = getDvarFloat( "killcam_skip_scale" );
	otherScale = getDvarFloat( "killcam_other_scale" );
	timerScale = getDvarFloat( "killcam_timer_scale" );

	splitscreen = ( level.splitscreen || self issplitscreenplayer() );

	if ( !isdefined( self.kc_skiptext ) )
	{
		self.kc_skiptext = newclienthudelem( self );
		self.kc_skiptext.archived = 0;
		self.kc_skiptext.x = 0;
		self.kc_skiptext.alignx = "center";
		self.kc_skiptext.aligny = "top";
		self.kc_skiptext.horzalign = "center_adjustable";
		self.kc_skiptext.vertalign = "top_adjustable";
		self.kc_skiptext.sort = 1;
		self.kc_skiptext.font = "default";
		self.kc_skiptext.foreground = 1;
		self.kc_skiptext.hidewheninmenu = 1;

		if ( splitscreen )
		{
			self.kc_skiptext.y = 20;
		}
		else
		{
			self.kc_skiptext.y = 32;
		}

		self.kc_skiptext.fontscale = skipScale;
	}

	if ( !isdefined( self.kc_othertext ) )
	{
		self.kc_othertext = newclienthudelem( self );
		self.kc_othertext.archived = 0;
		self.kc_othertext.y = 18;
		self.kc_othertext.alignx = "left";
		self.kc_othertext.aligny = "top";
		self.kc_othertext.horzalign = "center";
		self.kc_othertext.vertalign = "middle";
		self.kc_othertext.sort = 10;
		self.kc_othertext.font = "small";
		self.kc_othertext.foreground = 1;
		self.kc_othertext.hidewheninmenu = 1;

		if ( level.splitscreen )
		{
			self.kc_othertext.x = 16;
		}
		else
		{
			self.kc_othertext.x = 62;
		}

		self.kc_othertext.fontscale = otherScale;
	}

	if ( !isdefined( self.kc_icon ) )
	{
		self.kc_icon = newclienthudelem( self );
		self.kc_icon.archived = 0;
		self.kc_icon.x = 16;
		self.kc_icon.y = 16;
		self.kc_icon.alignx = "left";
		self.kc_icon.aligny = "top";
		self.kc_icon.horzalign = "center";
		self.kc_icon.vertalign = "middle";
		self.kc_icon.sort = 1;
		self.kc_icon.foreground = 1;
		self.kc_icon.hidewheninmenu = 1;
	}

	if ( !splitscreen && !isdefined( self.kc_timer ) )
	{
		self.kc_timer = maps\mp\gametypes\_hud_util::createfontstring( "hudbig", timerScale );
		self.kc_timer.archived = 0;
		self.kc_timer.x = 0;
		self.kc_timer.alignx = "center";
		self.kc_timer.aligny = "middle";
		self.kc_timer.horzalign = "center_safearea";
		self.kc_timer.vertalign = "top_adjustable";
		self.kc_timer.y = 42;
		self.kc_timer.sort = 1;
		self.kc_timer.font = "hudbig";
		self.kc_timer.foreground = 1;
		self.kc_timer.color = ( 0.85, 0.85, 0.85 );
		self.kc_timer.hidewheninmenu = 1;
	}
}
