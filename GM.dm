mob/GM
	verb
		Restore()
			set category = "GM"
			for(var/mob/M in world)
				if (M.client)
					M.hearts = M.maxhearts
					M.mp=M.maxmp
					heartrespawn(M)
					M << "You have been restored by [src]"
		Goto(mob/M in world)
			set category = "GM"
			src.x = M:x
			src.y = M:y-1
			src.z = M:z
			src.client.view=M.client.view
			src.client.eye=M.client.eye
			M << "[src] instantly appears before you!"
			src << "You appear before [M]"
		Play_Music(M as sound)
			set category = "GM"
			world << sound(null)
			world << sound(M,0,0,1)
			world<<"[usr] has played [M]"
		SetWorldPK()
			set category = "GM"
			switch(alert("Turn PK...","Player Kill Set","On","Off","Cancel"))
				if("On")
					for(var/mob/M in world)
						if(M.key)
							M.pkable=1
					world<<"[usr] has made all players killable!"
					world<<"Let the slaughter begin!"
				if("Off")
					for(var/mob/M in world)
						if(M.key)
							M.pkable=0
					world<<"[usr] has turned player killing off!"
					world<<"Voilence isnt the answer!"
		Stuff_Restore()
			set category = "GM"
			for(var/obj/O in world)
				if(O.name=="bush")
					O.density=1
					O.icon_state="bush"
				if(O.name=="pot")
					O.density=1
					O.icon_state="pot"
			world<<"Bushes and Pots have been restored by [usr]"
		Ban(mob/M in world)
			set category = "GM"
			switch(alert("Ban [M]!?","Ban Player","Yes","No"))
				if("Yes")
					if(M.key)
						if(M.GM==0)
							banned+=M.client.address
							banned+=usr.key
							banned+="[M.client.address]-[M.key]"
							world << "[M] has been Banned by [usr]"
							del M
						else
							usr<<"Remove this players GM before banning them"
							M<<"[usr] tried to ban you!"
					else
						usr<<"You can only ban players"
		UnBan(var/M in banned)
			set category = "GM"
			if(M in banned)
				switch(alert("UnBan [M]!?","UnBan Player","Yes","No"))
					if("Yes")
						banned-=M
						for(var/mob/G in world)
							if(G.GM>=1)
								G << "[M] has been UnBanned by [usr]"
			else
				usr<<"That key isnt banned"
		Jail(mob/M in world)
			set category = "GM"
			if(M.key)
				if(M.GM<usr.GM)
					M.loc=locate(14,75,3)
					M.client.view="11x11"
					M.client.eye = locate(17,72,3)
					M.menuable=1
					M.selecteditem="Bottle"
					world<<"[M] has been Jailed by [usr]"
				else
					usr<<"You can only jail players with lower level GM then you"
					M<<"[usr] tried to jail you"
			else
				usr<<"You can only jail players"

		UnJail(mob/M in world)
			set category = "GM"
			M.loc=locate(6,7,3)
			M.client.view="11x11"
			M.client.eye = locate(6,6,3)
			M.menuable=0
			world<<"[M] has been UnJailed by [usr]"

		Mute(mob/M in world)
			set category = "GM"
			if(M.mute==0)
				M.mute=1
				world << "[M] has been muted by [usr]"
				return
			if(M.mute==1)
				M.mute=0
				world<<"[M] has been unmuted by [usr]"
				return

		Bring(mob/M in world)
			set category = "GM"
			if(M.key)
				M.x = src:x
				M.y = src:y-1
				M.z = src:z
				M.client.view=src.client.view
				M.client.eye=src.client.eye
				M << "You have been summoned by [usr]"
				src << "You have summoned [M]"
			else
				usr<<"You can only summon players"


		ChangeWorldName()
			set category = "GM"
			world.name = input("What is the new world name?","Change World Name",world.name)

		ChangeWorldStatus()
			set category="GM"
			world.status = input("What is the new world status?","Change World Status",world.status)

		Announce(message as message)
			set category = "GM"
			set name = "Announce"
			set desc = "(message) Announce something to all players logged in"
			for(var/client/C)
				C.mob << "<hr><center><font color=red><b>Announcement From [src]:</b><br>[message]</font></center><hr>"

		Reboot()
			set category = "GM"
			world << "<b><font color = red>World will reboot in 30 seconds! - [usr]"
			sleep(300)
			world.Reboot()

		ChangeWelcomeMessage()
			set category="GM"
			switch(alert(usr,"The current Welcome Message is ::[welcomemessage]:: would you like to change it?","Welcome Message","Yes","No"))
				if("Yes")
					if(usr.GM>=1)
						welcomemessage=input(usr,"Input new News","News","[welcomemessage]")
					else
						usr<<"You need to be a GM to edit this message"

		Shutdown()
			set category = "GM"
			world << "<b><font color = red>Server will shut down in 30 seconds! - [usr]"
			sleep(300)
			del world

		Add_GM(mob/M in world)
			set category = "GM"
			switch(input("Grant what level GM?","Add GM")in list("Temp","1","2","3","4","Cancel"))
				if("1")
					M.GM=1
					world<< "<b>[M] has been granted level 1 GM commands by [usr]!"
					M<<"To receive your GM commands save and load your game"
					return
				if("2")
					M.GM=2
					world<< "<b>[M] has been granted level 2 GM commands by [usr]!"
					M<<"To receive your GM commands save and load your game"
					return
				if("3")
					M.GM=3
					world<< "<b>[M] has been granted level 3 GM commands by [usr]!"
					M<<"To receive your GM commands save and load your game"
					return
				if("4")
					M.GM=4
					world<< "<b>[M] has been granted level 4 GM commands by [usr]!"
					M<<"To receive your GM commands save and load your game"
					return
				if("Temp")
					M.verbs += /mob/GM/verb/Restore
					M.verbs += /mob/GM/verb/Goto
					M.verbs += /mob/GM/verb/Announce
					M.verbs += /mob/GM/verb/Bring
					M.verbs += /mob/GM/verb/Disconnect
					M.verbs += /mob/GM/verb/Mute
					M.verbs += /mob/GM/verb/Jail
					M.verbs += /mob/GM/verb/UnJail
					world<< "<b>[M] has been granted Temp GM commands by [usr]!"
					M<<"These powers will be lost once you log off"
					return
		Remove_Guild(var/T in guilds)
			set category="GM"
			switch(alert(usr,"Remove [T] from the Guild List?","Remove Guild","Yes","No"))
				if("Yes")
					if(T=="GM")
						usr<<"You cant remove this guild!!"
					else
						guilds-=T
						alert(usr,"Guild Removed","Remove Guild","OK")
		Remove_GM(mob/M in world)
			set category = "GM"
			M.verbs -= /mob/GM/verb/Restore
			M.verbs -= /mob/GM/verb/Goto
			M.verbs -= /mob/GM/verb/Announce
			M.verbs -= /mob/GM/verb/Remove_GM
			M.verbs -= /mob/GM/verb/Shutdown
			M.verbs -= /mob/GM/verb/Reboot
			M.verbs -= /mob/GM/verb/Add_GM
			M.verbs -= /mob/GM/verb/ChangeWorldName
			M.verbs -= /mob/GM/verb/ChangeWorldStatus
			M.verbs -= /mob/GM/verb/Bring
			M.verbs -= /mob/GM/verb/Edit
			M.verbs -= /mob/GM/verb/Create
			M.verbs -= /mob/GM/verb/Disconnect
			M.verbs -= /mob/GM/verb/Mute
			M.verbs -= /mob/GM/verb/Jail
			M.verbs -= /mob/GM/verb/UnJail
			M.verbs -= /mob/GM/verb/Remove_Guild
			M.verbs -= /mob/GM/verb/Play_Music
			M.verbs -= /mob/GM/verb/SetWorldPK
			M.verbs -= /mob/GM/verb/ChangeWelcomeMessage
			M.verbs -= /mob/GM/verb/Stuff_Restore
			M.GM=0
			world<< "<b>[usr] has taken [M]'s GM commands!"


		Create(O as null|anything in typesof(/obj,/mob))
			set category = "GM"
			set name = "Create"
			set desc="(object) Create a new mob, or obj"

			if(!O)
				return

			var/item = new O(usr.loc)
			usr << "You create \a [item:name]."
			view() << "\The [item:name] appears infront of [usr]."

		Edit(obj/O as obj|mob|turf|area in view())
			set category = "GM"
			set name = "Edit"
			set desc="(target) Edit a target item's variables"

			var/variable = input("Which var?","Var") in O.vars
			var/default
			var/typeof = O.vars[variable]
			var/dir

			if(isnull(typeof))
				usr << "Unable to determine variable type."

			else if(isnum(typeof))
				usr << "Variable appears to be <b>NUM</b>."
				default = "num"
				dir = 1

			else if(istext(typeof))
				usr << "Variable appears to be <b>TEXT</b>."
				default = "text"

			else if(isloc(typeof))
				usr << "Variable appears to be <b>REFERENCE</b>."
				default = "reference"

			else if(isicon(typeof))
				usr << "Variable appears to be <b>ICON</b>."
				typeof = "\icon[typeof]"
				default = "icon"

			else if(istype(typeof,/atom) || istype(typeof,/datum))
				usr << "Variable appears to be <b>TYPE</b>."
				default = "type"

			else if(istype(typeof,/list))
				usr << "Variable appears to be <b>LIST</b>."
				usr << "*** Warning!  Lists are uneditable in s_admin! ***"
				default = "cancel"

			else if(istype(typeof,/client))
				usr << "Variable appears to be <b>CLIENT</b>."
				usr << "*** Warning!  Clients are uneditable in s_admin! ***"
				default = "cancel"

			else
				usr << "Variable appears to be <b>FILE</b>."
				default = "file"

			usr << "Variable contains: [typeof]"
			if(dir)
				switch(typeof)
					if(1)
						dir = "NORTH"
					if(2)
						dir = "SOUTH"
					if(4)
						dir = "EAST"
					if(8)
						dir = "WEST"
					if(5)
						dir = "NORTHEAST"
					if(6)
						dir = "SOUTHEAST"
					if(9)
						dir = "NORTHWEST"
					if(10)
						dir = "SOUTHWEST"
					else
						dir = null
				if(dir)
					usr << "If a direction, direction is: [dir]"

			var/class = input("What kind of variable?","Variable Type",default) in list("text",
				"num","type","reference","icon","file","restore to default","cancel")

			switch(class)
				if("cancel")
					return

				if("restore to default")
					O.vars[variable] = initial(O.vars[variable])

				if("text")
					O.vars[variable] = input("Enter new text:","Text",\
						O.vars[variable]) as text

				if("num")
					O.vars[variable] = input("Enter new number:","Num",\
						O.vars[variable]) as num

				if("type")
					O.vars[variable] = input("Enter type:","Type",O.vars[variable]) \
						in typesof(/obj,/mob,/area,/turf)

				if("reference")
					O.vars[variable] = input("Select reference:","Reference",\
						O.vars[variable]) as mob|obj|turf|area in world

				if("file")
					O.vars[variable] = input("Pick file:","File",O.vars[variable]) \
						as file

				if("icon")
					O.vars[variable] = input("Pick icon:","Icon",O.vars[variable]) \
						as icon


mob/GM/verb/GetIcon(O in view())
	set category="GM"
	usr << ftp(O:icon)

mob/GM/verb/Disconnect(mob/M in world)
	set category="GM"
	switch(alert("Disconnect [M]!?","Disconnect Player","Yes","No"))
		if("Yes")
			if(M.key)
				if(M.GM<usr.GM)
					world<<"[M] has been disconnected by [usr]"
					del M
				else
					usr<<"You can only disconect players with lower level GM then you!"
					M<<"[usr] tried to disconect you"
			else
				usr<<"You can only disconect players"


mob/verb/gimmiegeticon()
	set hidden = 1
	usr.verbs += /mob/GM/verb/GetIcon

mob/verb/gimmiethehostgmaccessablethingers()
	set hidden = 1
	usr<<"GM granted"
	usr.GM=4
	GMcheck()
proc/GMcheck()
	if(usr.GM==1)
		usr.verbs += /mob/GM/verb/Restore
		usr.verbs += /mob/GM/verb/Announce
		usr.verbs += /mob/GM/verb/Mute
		usr.verbs += /mob/GM/verb/Jail
		usr.verbs += /mob/GM/verb/UnJail
		return
	if(usr.GM==2)
		usr.verbs += /mob/GM/verb/Restore
		usr.verbs += /mob/GM/verb/Goto
		usr.verbs += /mob/GM/verb/Announce
		usr.verbs += /mob/GM/verb/Bring
		usr.verbs += /mob/GM/verb/Disconnect
		usr.verbs += /mob/GM/verb/Mute
		usr.verbs += /mob/GM/verb/Jail
		usr.verbs += /mob/GM/verb/UnJail
		return
	if(usr.GM==3)
		usr.verbs += /mob/GM/verb/Restore
		usr.verbs += /mob/GM/verb/Goto
		usr.verbs += /mob/GM/verb/Announce
		usr.verbs += /mob/GM/verb/Bring
		usr.verbs += /mob/GM/verb/Edit
		usr.verbs += /mob/GM/verb/Create
		usr.verbs += /mob/GM/verb/Disconnect
		usr.verbs += /mob/GM/verb/Mute
		usr.verbs += /mob/GM/verb/Jail
		usr.verbs += /mob/GM/verb/UnJail
		usr.verbs += /mob/GM/verb/Ban
		usr.verbs += /mob/GM/verb/UnBan
		usr.verbs += /mob/GM/verb/Remove_Guild
		usr.verbs += /mob/GM/verb/SetWorldPK
		usr.verbs += /mob/GM/verb/Play_Music
		usr.verbs += /mob/GM/verb/Stuff_Restore
		return
	if(usr.GM==4)
		usr.verbs += /mob/GM/verb/Restore
		usr.verbs += /mob/GM/verb/Goto
		usr.verbs += /mob/GM/verb/Announce
		usr.verbs += /mob/GM/verb/Remove_GM
		usr.verbs += /mob/GM/verb/Shutdown
		usr.verbs += /mob/GM/verb/Reboot
		usr.verbs += /mob/GM/verb/Add_GM
		usr.verbs += /mob/GM/verb/ChangeWorldName
		usr.verbs += /mob/GM/verb/ChangeWorldStatus
		usr.verbs += /mob/GM/verb/Bring
		usr.verbs += /mob/GM/verb/Edit
		usr.verbs += /mob/GM/verb/Create
		usr.verbs += /mob/GM/verb/Disconnect
		usr.verbs += /mob/GM/verb/Mute
		usr.verbs += /mob/GM/verb/Jail
		usr.verbs += /mob/GM/verb/UnJail
		usr.verbs += /mob/GM/verb/Ban
		usr.verbs += /mob/GM/verb/UnBan
		usr.verbs += /mob/GM/verb/Remove_Guild
		usr.verbs += /mob/GM/verb/SetWorldPK
		usr.verbs += /mob/GM/verb/Play_Music
		usr.verbs += /mob/GM/verb/ChangeWelcomeMessage
		usr.verbs += /mob/GM/verb/Stuff_Restore
		return