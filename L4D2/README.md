# If you appreciate my work, you can [PayPal Donate](https://paypal.me/Harry0215?locale.x=zh_TW) me.

# Server Install
* **Step 1:** [Download L4D2 Dedicated Server](#how-to-download-l4d2-dedicated-server-files).

* **Step 2:** 
	* (Windows) Choose "Windows Server files", and place the files provided in the correct folder.
	* (Linux) Choose "Linux Server files", and place the files provided in the correct folder.

* **Step 3:** Adjust cvar to match your server  
	1. ```cfg/server.cfg```
		```php
		// How many real players can join server (Not including AI Bots)
		// Free to modify value (1~31)
		sv_maxplayers 8

		// Maxplayers display
		sv_visiblemaxplayers 8

		// Set your server region to steam master
		// https://developer.valvesoftware.com/wiki/Sv_region
		// 4=Asia
		sv_region 4 
		```

	2. ```cfg/server_rates.cfg```
		```php
		// For 100 Tickrate, set these settings:
		sm_cvar sv_minupdaterate         "100"      // tickrate
		sm_cvar sv_maxupdaterate         "100"      // tickrate
		sm_cvar sv_mincmdrate            "100"      // tickrate
		sm_cvar sv_maxcmdrate            "100"      // tickrate
		sm_cvar sv_minrate               "100000"   // tickrate * 1000
		sm_cvar sv_maxrate               "100000"   // tickrate * 1000
		sm_cvar net_splitpacket_maxrate  "100000"   // tickrate * 1000
		sm_cvar sv_clockcorrection_msecs "20"       // 1000 ÷ Tickrate x 2
		sm_cvar fps_max                  "0"
		```

* **Step 4:** Change the Launch Parameters and start server
	* (Windows) Double click ```scrds.bat``` file, this file shoud be in the same folder where ```scrds.exe``` located at
	* (Linux) Run ```server.sh``` file, this file shoud be in the same folder where ```srcds_run``` located at
		```
		chmod 777 server.sh
		./server.sh
		```
	* Explain:
		* ```-strictportbind```: Forces the server to immediately shut down with an error if its assigned network port is already in use
		* ```-noassert```: Disables engine assertion popups and debug checks, preventing the server from freezing or halting when a non-fatal code error occurs
		* ```-tickrate 100```: Set 100 tickrate
		* ```+sv_setmax 31```: Set 31 Max. clients/players, how many real players + fake bots allowed in server
		* ```+mp_gamemode```: Gamemode (Available gamemode: coop, versus, realism, scavenage, survival, Mutation1, Mutation2, ...)
		* ```+exec server```: Execute ```cfg/server.cfg``` on server starup
		* ```+map c2m1_highway```: Default map on server starup

# Linux Server Files/Windows Server Files
> Game: Left 4 Deade 2

* Main
	* **[SourceMod](https://www.sourcemod.net/downloads.php?branch=1.12-dev)**
		* **v1.12-git7239** by AlliedModders LLC	
	
	* **[MetaMod](https://www.metamodsource.net/downloads.php/?branch=1.12-dev)**
		* **v1.12-git1224** by AlliedModders LLC
	
	* **[stripper](https://www.bailopan.net/stripper/snapshots/1.2/)** - Add, filter and modify map entities
		* **v1.2.2-git141** by BAILOPAN - Modify Map
	
	* **[l4dtoolz](https://github.com/lakwsh/l4dtoolz)** - Unlock Server Slot Limit + Unlock Server Tickrate
		* **v2.5.1** by ivailosp、Accelerator74、ivailosp
	
	* **[pounce_damage_uncap](https://github.com/accelerator74/Pounce-Damage-Uncap/actions)** - Unlock Hunter Pounce Damage
		* **v1.1.0.0** by Spirit_12 & Accelerator74

* Extenstion
	* **[sourcescramble](https://github.com/nosoop/SMExt-SourceScramble/releases)** - Memory patches & allocate memory
		* **v0.8.2.1** by nosoop
	
	* **[REST in Pawn](https://github.com/ErikMinekus/sm-ripext/releases)** - Provides HTTP and JSON natives for plugins
		* **v1.3.2** by ErikMinekus

	* **[socket](https://github.com/JoinedSenses/sm-ext-socket/releases)** - Provides networking functionality for SourceMod scripts
		* **v3.0.2** by sfPlayer & JoinedSenses 
	
	* **[SteamWorks](https://github.com/hexa-core-eu/SteamWorks/releases)** - Exposes SteamWorks functions to Developers
		* **v1.2.4** by KyleS & hexa-core-eu
	
	* **[Actions](https://github.com/Vinillia/actions.ext/releases)** - Extension provides a natives to hook action event handlers and create custom actions
		* **v4.0.1** by BHaType

	* **[Resolve Collision](https://forums.alliedmods.net/showthread.php?t=344019)** - Fixes longstanding issues with low nb_update_frequency
		* **1.10.1** by BHaType

	* **[CollisionHooks](https://github.com/L4D-Community/Collisionhook)** - Provides a straightforward and easy way to hook and modify collision rules between entities.
		* **v1.3** by [VoiDeD](https://github.com/voided/CollisionHook)、[Spirit_12](https://github.com/Satanic-Spirit/Collisionhook)、A1mDev

	* **[builtinvotes](https://github.com/L4D-Community/builtinvotes)** - Let plugins use the L4D/L4D2/TF2 built-in vote screens.
		* **v0.8.1** by Powerlord, A1mDev

	* **[cutlrbtreefix](https://github.com/fdxx/cutlrbtreefix/releases)** - Fixed server crash "CUtlRBTree overflow"
		* **v0.3.2** by fdxx

	* **[safeproxy](https://github.com/Mikusch/safeproxy/releases)** - Per-Client SendProp Value and Transmit Overrides
		* **v1.2.0** by Afronanny, Mikusch

* Extra File
	* **[GeoLite2-City](https://www.maxmind.com/en/home)** - addons\sourcemod\configs\geoip\GeoLite2-City.mmdb
		* **2026-06-23** by MAXMIND

	* **[GeoLite2-Country](https://www.maxmind.com/en/home)** - addons\sourcemod\configs\geoip\GeoLite2-Country.mmdb
		* **2026-06-23** by MAXMIND

# Recommended Files
* Extenstion
	* **[Accelerator](https://forums.alliedmods.net/showthread.php?t=277703)** - Crash Reporting That Doesn't Suck
		* [Install tutorial](https://github.com/fbef0102/Game-Private_Plugin/tree/main/Tutorial_%E6%95%99%E5%AD%B8%E5%8D%80/English/Server/Install_Other_File#accelerator-crash-report)

* Plugins
	* **[l4d2_vomit_fix](https://github.com/lakwsh/l4d2_vomit_fix)** - Patches Boomer Vomit behavior to fix an issue where vomit range scaled inversely with tickrate.

	* **[l4d2_a2s_fix](https://github.com/lakwsh/l4d2_vomit_fix)** - Patches A2S_INFO issue (Only when sv_steam_bypass is 1)

	* **[l4d_unreservelobby](https://github.com/fbef0102/L4D1_2-Plugins/tree/master/l4d_unreservelobby)** - Removes lobby reservation when server is full, allow 9+ players to join server

# How to download L4D2 Dedicated Server files:
* **Step 1:** [Download steamcmd](https://developer.valvesoftware.com/wiki/SteamCMD#Downloading_SteamCMD).

* **Step 2:** Launch steamcmd, steamcmd would automatically download required files .

* **Step 3:** After it says "Loading Steam API...OK.", type
	* ```force_install_dir ./l4d2/```
	* ```login "xxxx" "yyyy"```
		* xxxx is your steam account name (not display name, not steam id)
		* yyyy is your steam account password
		* Enter your steam mobile guard verification code if needed (first time login)
	* ```app_update 222860 validate```

* **Step 4:** Finish downloading and close steamcmd.
	* ```exit```

* **Step 5 (Linux Only) Dependencies** 
	* See [here](/README.md#dependencies)

# Others
* <b>[How to install 8+ slots coop/versus server](https://github.com/fbef0102/Game-Private_Plugin/tree/main/Tutorial_%E6%95%99%E5%AD%B8%E5%8D%80/English/Game/L4D2/8+_Survivors_In_Coop)</b>
* <b>[L4D1_2-Plugins](https://github.com/fbef0102/L4D1_2-Plugins)</b>: L4D1/2 enhancement, bug/glitch fixes, freaky-fun, and useful plugins.
* <b>[Sourcemod-Plugins](https://github.com/fbef0102/Sourcemod-Plugins)</b>: Plugins for most source engine games. Make server more fun, and more useful plugins for adm.
* <b>[Game-Private_Plugin](https://github.com/fbef0102/Game-Private_Plugin)</b>: Private Plugin List.
* <b>[Sourcemod Anti-Cheat-SMAC](https://github.com/fbef0102/SMAC)</b>: Server-side plugin comprised of different modules to help protect your gameserver against cheaters
* <b>[Little-Anti-Cheat](https://github.com/fbef0102/Little-Anti-Cheat)</b>: Open source anti-cheat for source games, and runs on SourceMod.
