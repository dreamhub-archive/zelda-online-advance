mob
	verb
		Save()
			set hidden=1
			if(usr.menuable==0)
				if(usr.save==0)
					for(var/obj/hud/menus/S in usr.client.screen)
						del(S)
					usr.lastx=usr.x
					usr.lasty=usr.y
					usr.lastz=usr.z
					usr.loc=locate(3,3,5)
					usr.movable=1
					usr.peye=usr.client.eye
					usr.pview=usr.client.view
					usr.client.view="11x11"
					usr.client.eye = locate(6,6,5)
					usr.picon=usr.icon
					usr.picon_state=usr.icon_state
					usr.icon_state="invis"
					usr.save=1
					usr.menuable=1
					return
			if(usr.save==1)
				exitsave()
				return
			else
				usr<<"You cant call the menu right now"
proc/save()
	sleep(5)
	var/savefile/F = new("players/[usr.ckey].sav")
	F["name"] << usr.name
	F["bombs"] << usr.bombs
	F["arrows"] << usr.arrows
	F["rupees"] << usr.rupees
	F["kills"] << usr.kills
	F["deaths"] << usr.deaths
	F["lastx"] << usr.lastx
	F["lasty"] << usr.lasty
	F["lastz"] << usr.lastz
	F["contents"] << usr.contents
	F["icon"] << usr.picon
	F["lift"] << usr.lift
	F["keys"] << usr.keys
	F["icon_state"] << usr.picon_state
	F["verbs"] << usr.verbs
	F["vars"] << usr.vars
	F["peye"]<< usr.peye
	F["description"]<< usr.description
	F["pview"]<< usr.pview
	F["selecteditem"]<< usr.selecteditem
	F["hearts"]<< usr.hearts
	F["maxhearts"]<< usr.maxhearts
	F["mp"]<< usr.mp
	F["maxmp"]<< usr.maxmp
	F["sword"]<< usr.sword
	F["shield"]<< usr.shield
	F["mail"]<< usr.mail
	F["GM"]<< usr.GM
	F["bombbag"]<< usr.bombbag
	F["bottle1"]<<usr.bottle1
	F["riding"]<<usr.riding
	F["song"]<<usr.song
	F["bow"]<<usr.bow
	F["flute"]<<usr.flute
	F["zoramask"]<<usr.zoramask
	F["customcolor"]<<usr.customcolor
	F["pkable"]<<usr.pkable
	F["bounty"]<<usr.bounty
	F["banked"]<<usr.banked
	F["bottled"]<<usr.bottled
	F["boomerang"]<<usr.boomerang
	F["hookshot"]<<usr.hookshot
	F["shovel"]<<usr.shovel
	F["magicpowder"]<<usr.magicpowder
	F["torch"]<<usr.torch
	F["net"]<<usr.net
	F["BP"]<<usr.BP
	F["rclothes"]<<usr.rclothes
	F["gclothes"]<<usr.gclothes
	F["bclothes"]<<usr.bclothes
	F["eponassong"]<<usr.eponassong
	F["guild"]<<usr.guild
	F["invitable"]<<usr.invitable
	F["micon"]<<usr.micon
	F["shield1"]<<usr.shield1
	F["mushroom"]<<usr.mushroom
	usr<<"game saved"
proc/load()
	if(fexists("players/[usr.ckey].sav"))
		sleep(5)
		var/savefile/F = new("players/[usr.ckey].sav")
		var/X
		var/Y
		var/Z
		F["name"] >> usr.name
		F["bombs"] >> usr.bombs
		F["arrows"] >> usr.arrows
		F["rupees"] >> usr.rupees
		F["kills"] >> usr.kills
		F["deaths"] >> usr.deaths
		F["lastx"] >> X
		F["lasty"] >> Y
		F["lastz"] >> Z
		F["keys"] >> usr.keys
		F["GM"] >> usr.GM
		F["lift"] >> usr.lift
		F["riding"] >> usr.riding
		F["peye"] >> usr.peye
		F["pview"] >> usr.pview
		F["contents"] >> usr.contents
		F["icon"] >> usr.icon
		F["icon_state"] >> usr.icon_state
		F["peye"]>> usr.peye
		F["pview"]>> usr.pview
		F["selecteditem"]>> usr.selecteditem
		F["hearts"]>> usr.hearts
		F["maxhearts"]>> usr.maxhearts
		F["pkable"]>> usr.pkable
		F["mp"]>> usr.mp
		F["maxmp"]>> usr.maxmp
		F["sword"]>> usr.sword
		F["customcolor"]>>usr.customcolor
		F["shield"]>> usr.shield
		F["mail"]>> usr.mail
		F["bombbag"]>> usr.bombbag
		F["bottle1"]>>usr.bottle1
		F["song"]>>usr.song
		F["bow"]>>usr.bow
		F["BP"]>>usr.BP
		F["zoramask"]>>usr.zoramask
		F["rclothes"]>>usr.rclothes
		F["gclothes"]>>usr.gclothes
		F["bclothes"]>>usr.bclothes
		F["banked"]>>usr.banked
		F["bounty"]>>usr.bounty
		F["eponassong"]>>usr.eponassong
		F["flute"]>>usr.flute
		F["bottled"]>>usr.bottled
		F["description"]>>usr.description
		F["boomerang"]>>usr.boomerang
		F["hookshot"]>>usr.hookshot
		F["shovel"]>>usr.shovel
		F["magicpowder"]>>usr.magicpowder
		F["torch"]>>usr.torch
		F["net"]>>usr.net
		F["guild"]>>usr.guild
		F["invitable"]>>usr.invitable
		F["shield1"]>>usr.shield1
		F["mushroom"]>>usr.mushroom
		F["micon"]>>usr.micon
		usr.loc = locate(X,Y,Z)
		usr<<sound(usr.song,1,0,1)
		usr.client.view=usr.pview
		usr.client.eye = usr.peye
		GMcheck(usr)
	else
		usr.menuable=1
		usr.movable=1
		usr.NPC=0
		usr.pkable=0
		usr.loc=locate(10,11,1)
		usr.client.view="10x9"
		usr.client.eye = locate(6,6,1)
		usr.icon='link.dmi'
		usr.icon_state="run"
		usr<<sound('intro.mid',0,0,1)
		usr<<browse(help)
		spawn(1)
			usr<<"<b>No information to load!"
			usr<<"<b>Select New Game to start a new file"
			for(var/obj/hud/menus/S in usr.client.screen)
				del(S)