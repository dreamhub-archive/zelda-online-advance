client
	command_text=".alt "
	mouse_pointer_icon='items.dmi'
	preload_rsc = 0

world
	hub = "Dlbrooks33.ZeldaOnlineAdvance"
	name = " Zelda Online Advance"
	status = "The advanced Hyrulian World..."
	turf=/turf/grass
	mob=/mob/player
proc/stuffrestore()
	for(var/obj/O in world)
		if(O.name=="bush")
			O.density=1
			O.icon_state="bush"
		if(O.name=="pot")
			O.density=1
			O.icon_state="pot"
	spawn(3000)
		stuffrestore()
world/New()
	..()
	OpenPort(0)
	stuffrestore()
	var/savefile/W = new("savecheck.sav")
	W["savecheck"] >> savecheck
	if(savecheck==1)
		var/savefile/X = new ("World.sav")
		X["bountyname1"] >> bountyname1
		X["bountyname2"] >> bountyname2
		X["bountyname3"] >> bountyname3
		X["bountyname4"] >> bountyname4
		X["bountyname5"] >> bountyname5
		X["bounty1"] >> bounty1
		X["bounty2"] >> bounty2
		X["bounty3"] >> bounty3
		X["bounty4"] >> bounty4
		X["bounty5"] >> bounty5
		X["castleowner"] >> castleowner
		X["castleguild"] >> castleguild
		X["Villageowner"] >> Villageowner
		X["Villageguild"] >> Villageguild
		X["banned"] >> banned
		X["guilds"] >> guilds
		X["news"] >> news
	else
		guilds+="GM"
	return ..()
world/Del()
	savecheck=1
	var/savefile/W = new("savecheck.sav")
	W["savecheck"] << savecheck
	var/savefile/X = new("World.sav")
	X["bountyname1"] << bountyname1
	X["bountyname2"] << bountyname2
	X["bountyname3"] << bountyname3
	X["bountyname4"] << bountyname4
	X["bountyname5"] << bountyname5
	X["bounty1"] << bounty1
	X["bounty2"] << bounty2
	X["bounty3"] << bounty3
	X["bounty4"] << bounty4
	X["bounty5"] << bounty5
	X["castleowner"] << castleowner
	X["castleguild"] << castleguild
	X["Villageowner"] << Villageowner
	X["Villageguild"] << Villageguild
	X["banned"] << banned
	X["guilds"] << guilds
	X["news"] << news
	return ..()
mob
	Login()
		var/hostcheck=0
		for(var/mob/M in world)
			if(M.key)
				hostcheck+=1
		if(hostcheck==1)
			host=usr.key
			world.status="[host]'s Sever Version [version]"
			if(savecheck!=1)
				usr<<"Welcome New Host, you have been granted level 4 GM!"
				usr.GM=4
			else
				usr<<"Welcome Back Host"
				usr.GM=4
		if(usr.key in banned)
			usr<<"This key is currently banned from Zelda Online Advance"
			usr<<"If you think you have been wrongly banned contact Dlbrooks33"
			del usr
		if(usr.client.address in banned)
			usr<<"You are currently banned from Zelda Online Advance"
			usr<<"If you think you have been wrongly banned contact Dlbrooks33"
			del usr
		else
			GMcheck()
			usr.menuable=1
			usr.movable=1
			usr.NPC=0
			usr.pkable=0
			usr.loc=locate(10,11,1)
			usr.client.view="10x9"
			usr.client.eye = locate(6,6,1)
			new/obj/greenmail(usr)
			new/obj/bountycard(usr)
			usr.icon='link.dmi'
			usr.icon_state="run"
			usr<<sound('intro.mid',0,0,1)
			usr<<browse(help)
			usr<<"<font color = darkgreen>[welcomemessage]"
			world<<"<b><i><font color = darkgreen>[usr] has logged in"
			usr<<sound(null)
			usr<<sound('intro.mid',1,0,1)
	Logout()
		world<<"<b><i><font color = darkgreen>[usr] has logged out"
		del usr
	Bump(var/obj/O)
		if(O.name=="VillageFence")
			if(usr.key==Villageowner||usr.guild==Villageguild)
				usr.loc=O.loc
				return
			else
				usr<<"Youll hafta find another way in"
				return
		if(O.name=="Gate")
			if(usr.key==castleowner||usr.guild==castleguild)
				usr.loc=O.loc
				return
			else
				usr<<"Youll hafta find another way in"
				return
		if(O.name=="magic bridge")
			usr.loc=O.loc
			usr.icon_state="run"
			sleep(5)
			usr.dir=1
			usr.loc=locate(usr.x,usr.y+1,usr.z)
			sleep(5)
			usr.loc=locate(usr.x,usr.y+1,usr.z)
			sleep(5)
			usr.loc=locate(usr.x,usr.y+1,usr.z)
			return
		if(O.name=="Heart ")
			view()<<sound('heart.wav')
			if(usr.hearts<usr.maxhearts)
				usr.hearts+=1
				if(usr.hearts>usr.maxhearts)
					usr.hearts=usr.maxhearts
				heartcheck()
			usr.loc=O.loc
			del O
			return
		if(O.name=="fairy")
			view()<<sound('heart.wav')
			usr.hearts=usr.maxhearts
			heartcheck()
			usr.loc=O.loc
			del O
			return
		if(O.name=="Rupee ")
			view()<<sound('rupee.wav')
			if(usr.rupees<999999)
				usr.rupees+=1
				usr.rupeecounter()
			usr.loc=O.loc
			del O
			return
		if(O.name=="Rupee5 ")
			view()<<sound('rupee.wav')
			if(usr.rupees<999995)
				usr.rupees+=5
				usr.rupeecounter()
			usr.loc=O.loc
			del O
			return
		if(O.name=="Rupee20 ")
			view()<<sound('rupee.wav')
			if(usr.rupees<999989)
				usr.rupees+=20
				usr.rupeecounter()
			usr.loc=O.loc
			del O
			return
		if(O.name=="Rupee50 ")
			view()<<sound('rupee.wav')
			if(usr.rupees<999959)
				usr.rupees+=50
				usr.rupeecounter()
			usr.loc=O.loc
			del O
			return
		if(O.name=="Rupee100 ")
			view()<<sound('rupee.wav')
			if(usr.rupees<999899)
				usr.rupees+=100
				usr.rupeecounter()
			usr.loc=O.loc
			del O
			return
		if(O.name=="Bomb ")
			view()<<sound('item.wav')
			if(usr.bombs<99)
				usr.bombs+=1
				usr.bombcounter()
			usr.loc=O.loc
			del O
			return
		if(O.name=="Arrow ")
			view()<<sound('item.wav')
			if(usr.arrows<99)
				usr.arrows+=1
				usr.arrowcounter()
			usr.loc=O.loc
			del O
			return
	verb
		Banned()
			set hidden=1
			usr<<"Currently Banned Keys:"
			for(var/t in banned)
				usr<<"[t]"
		Bounties()
			set hidden=1
			usr<<"Top 5 Bounties:"
			usr<<"[bountyname1]-[bounty1] Rupees"
			usr<<"[bountyname2]-[bounty2] Rupees"
			usr<<"[bountyname3]-[bounty3] Rupees"
			usr<<"[bountyname4]-[bounty4] Rupees"
			usr<<"[bountyname5]-[bounty5] Rupees"
		Say(t as text)
			if(usr.saycount>=5&&usr.mute==0)
				usr.mute=1
				world<<"[usr] has been auto muted"
				usr<<"You will be unmuted in 1 minute"
				sleep(600)
				usr.mute=0
			if(usr.mute==0)
				t=copytext(t,1,500)
				world<<"<font color=blue><B>{[usr.guild]}</B></font><font color=blue>[usr]: <B>[html_encode(t)]</B>"
				usr.saycount+=1
				sleep(20)
				usr.saycount-=1
			else
				usr<<"You are muted!"

		ViewSay(t as text)
			set hidden=1
			if(usr.mute==0)
				t=copytext(t,1,500)
				view()<<"<font color = green>[usr] says:<B> [html_encode(t)]"
			else
				usr<<"You are muted!"
		AdminSay(t as text)
			set hidden=1
			if(usr.mute==0)
				t=copytext(t,1,500)
				for(var/mob/M in world)
					if(M.GM>=1)
						M<<"<font color = green>[usr] says to GMs:<B> [html_encode(t)]"
			else
				usr<<"You are muted!"
		Emote(t as text)
			set hidden=1
			if(usr.mute==0)
				t=copytext(t,1,500)
				world<<"*<font color = purple>[usr] [html_encode(t)]*"
			else
				usr<<"You are muted!"
		Menu()
			set hidden=1
			if(usr.menuable==0)
				if(usr.menu==0)
					for(var/obj/hud/menus/S in usr.client.screen)
						del(S)
					var/keyspot = 1
					while(keyspot<=15)
						new/obj/hud/menus/keycount(usr.client,keyspot)
						keyspot ++
						usr.keycounter()
					var/masterkeyspot = 1
					while(masterkeyspot<=15)
						new/obj/hud/menus/masterkeycount(usr.client,masterkeyspot)
						masterkeyspot ++
						usr.masterkeycounter()
					usr<<sound('menu up.wav')
					usr.lastx=usr.x
					usr.lasty=usr.y
					usr.lastz=usr.z
					usr.loc=locate(3,3,2)
					usr.movable=1
					usr.peye=usr.client.eye
					usr.pview=usr.client.view
					usr.client.view="11x11"
					usr.client.eye = locate(6,6,2)
					usr.picon=usr.icon
					usr.picon_state=usr.icon_state
					usr.icon_state="invis"
					itemcheck()
					usr.menu=1
					usr.menuable=1
					return
			if(usr.menu==1)
				menuexit()
				return
			else
				usr<<"You cant call the menu right now"
		Attack()
			set hidden=1
			if(usr.icon_state!="swim"&&usr.icon_state!="epona"&&usr.icon_state!="carry")
				usr.attacking+=1
				if(usr.sword==1)
					flick("attacksword1",usr)
				if(usr.sword==1/2)
					flick("attack",usr)
				view()<<sound('swordswing.wav')
				for(var/mob/M in get_step(usr,usr.dir))
					if(M.pkable==1)
						if(M.key)
							if(usr.guild=="")
								if(usr.pkable==1)
									if(M.icon_state=="damage")
										sleep(1)
									else
										view()<<sound('oof.wav')
										if(M.icon_state=="epona")
											flick("eponadamage",M)
										else
											flick("damage",M)
										M.hearts-=usr.sword
										step_away(M,usr,2)
										heartrespawn(M)
										deathcheck(M)
										sleep(10)
							else
								if(usr.guild!=M.guild)
									if(usr.pkable==1)
										if(M.icon_state=="damage")
											sleep(1)
										else
											view()<<sound('oof.wav')
											if(M.icon_state=="epona")
												flick("eponadamage",M)
											else
												flick("damage",M)
											M.hearts-=usr.sword
											step_away(M,usr,2)
											heartrespawn(M)
											deathcheck(M)
											sleep(10)
						else
							if("damage" in M.icon_state)
								sleep(1)
							else
								M.icon_state=copytext(M.name,1,0)+"damage"
								view()<<sound('hitenemy.wav')
								M.hearts-=usr.sword
								step_away(M,usr,2)
								deathcheck(M)
								sleep(10)
								M.icon_state=M.name
				for(var/obj/O in get_step(usr,usr.dir))
					if(usr.sword>1/2)
						if(O.name=="bush")
							if(O.density==1)
								view()<<sound('bush.wav')
								O.density=0
								flick("leaves",O)
								sleep(10)
								O.icon_state="nobush"
								var/drop=rand(1,50)
								if(drop==1)
									var/obj/N=new/obj/Rupee_
									N.loc=O.loc
									sleep(150)
									del N
									O.density=1
									O.icon_state="bush"
									return
								if(drop==2)
									var/obj/N=new/obj/Rupee_
									N.loc=O.loc
									sleep(150)
									del N
									O.density=1
									O.icon_state="bush"
									return
								if(drop==3)
									var/obj/N=new/obj/Arrow_
									N.loc=O.loc
									sleep(150)
									del N
									O.density=1
									O.icon_state="bush"
									return
								if(drop==4)
									var/obj/N=new/obj/Bomb_
									N.loc=O.loc
									sleep(150)
									del N
									O.density=1
									O.icon_state="bush"
									return
								if(drop==5)
									var/obj/N=new/obj/Rupee5_
									N.loc=O.loc
									sleep(150)
									del N
									O.density=1
									O.icon_state="bush"
									return
								if(drop==6)
									var/obj/N=new/obj/Heart_
									N.loc=O.loc
									sleep(150)
									del N
									O.density=1
									O.icon_state="bush"
									return
								if(drop==7)
									var/obj/N=new/obj/Heart_
									N.loc=O.loc
									sleep(150)
									del N
									O.density=1
									O.icon_state="bush"
									return
								if(drop==8)
									var/obj/N=new/obj/fairy
									N.loc=O.loc
									sleep(150)
									del N
									O.density=1
									O.icon_state="bush"
									return
								sleep(150)
								O.density=1
								O.icon_state="bush"
								return
				sleep(6)
		Dash()
			set hidden=1
			if(usr.icon_state!="swim")
				if(usr.icon_state!="epona"&&usr.icon_state!="carry")
					walk(usr,usr.dir)
					usr.icon_state="dash"
					sleep(5)
					usr.icon_state="run"
		Jump()
			set hidden=1
			for(var/obj/O in get_step(usr,usr.dir))
				if(O.name=="jump")
					if(usr.icon_state!="swim")
						if(usr.icon_state!="epona"&&usr.icon_state!="carry")
							view()<<sound('jump.wav')
							usr.movable=1
							usr.density=0
							walk(usr,usr.dir,2)
							sleep(6)
							walk(usr,0,0)
							view()<<sound('land.wav')
							usr.density=1
							usr.movable=0
		Lift()
			set hidden=1
			if(usr.icon_state=="carry")
				view()<<('toss.wav')
				if(usr.carrying=="pot")
					usr.overlays-=/obj/carrypot
					usr.icon_state="run"
					var/obj/N=new/obj/carrypot
					N.loc=usr.loc
					var/qdir=usr.dir
					sleep(1)
					step(N,qdir)
					sleep(3)
					step(N,qdir)
					sleep(3)
					step(N,qdir)
					sleep(2)
					view()<<('crash.wav')
					flick("break",N)
					sleep(8)
					del N
				if(usr.carrying=="bush")
					usr.overlays-=/obj/carrybush
					usr.icon_state="run"
					var/obj/N=new/obj/carrybush
					N.loc=usr.loc
					var/qdir=usr.dir
					sleep(1)
					step(N,qdir)
					sleep(3)
					step(N,qdir)
					sleep(3)
					step(N,qdir)
					sleep(2)
					view()<<('bush.wav')
					flick("leaves",N)
					sleep(10)
					del N
				return
			else
				for(var/obj/O in get_step(usr,usr.dir))
					if(O.liftable==1)
						if(O.name=="pot")
							if(usr.icon_state!="swim"&&usr.icon_state!="epona"&&usr.icon_state!="carry")
								if(O.density==1)
									flick("pull",usr)
									view()<<('lift.wav')
									usr.carrying="pot"
									usr.icon_state="carry"
									usr.overlays+=/obj/carrypot
									O.icon_state="nopot"
									O.density=0
									var/drop=rand(1,50)
									if(drop==1)
										var/obj/N=new/obj/Rupee_
										N.loc=O.loc
										sleep(150)
										del N
										O.density=1
										O.icon_state="pot"
										return
									if(drop==2)
										var/obj/N=new/obj/Rupee_
										N.loc=O.loc
										sleep(150)
										del N
										O.density=1
										O.icon_state="pot"
										return
									if(drop==3)
										var/obj/N=new/obj/Arrow_
										N.loc=O.loc
										sleep(150)
										del N
										O.density=1
										O.icon_state="pot"
										return
									if(drop==4)
										var/obj/N=new/obj/Bomb_
										N.loc=O.loc
										sleep(150)
										del N
										O.density=1
										O.icon_state="pot"
										return
									if(drop==5)
										var/obj/N=new/obj/Rupee5_
										N.loc=O.loc
										sleep(150)
										del N
										O.density=1
										O.icon_state="pot"
										return
									if(drop==6)
										var/obj/N=new/obj/Heart_
										N.loc=O.loc
										sleep(150)
										del N
										O.density=1
										O.icon_state="pot"
										return
									if(drop==7)
										var/obj/N=new/obj/Heart_
										N.loc=O.loc
										sleep(150)
										del N
										O.density=1
										O.icon_state="pot"
										return
									if(drop==8)
										var/obj/N=new/obj/fairy
										N.loc=O.loc
										sleep(150)
										del N
										O.density=1
										O.icon_state="pot"
										return
									O.density=1
									O.icon_state="pot"
									return
						if(O.name=="bush")
							if(usr.icon_state!="swim"&&usr.icon_state!="epona"&&usr.icon_state!="carry")
								if(O.density==1)
									flick("pull",usr)
									view()<<('lift.wav')
									usr.carrying="bush"
									usr.icon_state="carry"
									usr.overlays+=/obj/carrybush
									O.icon_state="nobush"
									O.density=0
									var/drop=rand(1,50)
									if(drop==1)
										var/obj/N=new/obj/Rupee_
										N.loc=O.loc
										sleep(150)
										del N
										O.density=1
										O.icon_state="bush"
										return
									if(drop==2)
										var/obj/N=new/obj/Rupee_
										N.loc=O.loc
										sleep(150)
										del N
										O.density=1
										O.icon_state="bush"
										return
									if(drop==3)
										var/obj/N=new/obj/Arrow_
										N.loc=O.loc
										sleep(150)
										del N
										O.density=1
										O.icon_state="bush"
										return
									if(drop==4)
										var/obj/N=new/obj/Bomb_
										N.loc=O.loc
										sleep(150)
										del N
										O.density=1
										O.icon_state="bush"
										return
									if(drop==5)
										var/obj/N=new/obj/Rupee5_
										N.loc=O.loc
										sleep(150)
										del N
										O.density=1
										O.icon_state="bush"
										return
									if(drop==6)
										var/obj/N=new/obj/Heart_
										N.loc=O.loc
										sleep(150)
										del N
										O.density=1
										O.icon_state="bush"
										return
									if(drop==7)
										var/obj/N=new/obj/Heart_
										N.loc=O.loc
										sleep(150)
										del N
										O.density=1
										O.icon_state="bush"
										return
									if(drop==8)
										var/obj/N=new/obj/fairy
										N.loc=O.loc
										sleep(150)
										del N
										O.density=1
										O.icon_state="bush"
										return
									O.density=1
									O.icon_state="bush"
									return
						if(O.name=="big rock")
							if(usr.lift>=2)
								usr<<"rock lifting is still under construction!"
								return
							else
								alert("This is way to heavy for me to lift!","[usr.name]")
								return
						if(O.name=="rock")
							if(usr.lift>=1)
								usr<<"rock lifting is still under construction!"
								return
							else
								alert("This is way to heavy for me to lift!","[usr.name]")
								return

		News()
			usr<<"-Zelda Online News-"
			usr<<"[news]"
		Who()
			var/mob/M
			var/online=0
			for(M in world)
				if(M.key)
					online+=1
			usr << "<b>[online] Players Online:</b>"
			for(M in world)
				if(M.key)
					usr << "<B><SPAN STYLE='color: darkgreen'>Name-</b>{[M.guild]} [M.name]	<b>Key-</b>[M.key]"
			usr << "<b>[online] Players Online</b>"
		Check()
			set hidden=1
			if(usr.riding==1)
				usr.icon_state="run"
				usr.riding=0
				var/obj/H=new/obj/horse
				H.dir=usr.dir
				H.loc=usr.loc
				H.name="horse_"
				sleep(300)
				del H
			for(var/obj/O in get_step(usr,usr.dir))
				if(O.name=="Net Kid")
					if(usr.net!=1)
						switch(alert(usr,"Ill give ya this net if you catch me some bugs","Net Kid","Sure","Nah"))
							if("Sure")
								var/obj/N=new/obj/nullitem
								usr.movable=1
								usr.menuable=1
								usr<<sound('find.wav')
								usr.net=1
								usr.icon_state="find2"
								N.icon='items.dmi'
								new/obj/net(usr)
								N.icon_state="findnet"
								N.loc=locate(usr.x,usr.y+1,usr.z)
								usr<<"You get a net from the kid!"
								O.dir=WEST
								sleep(15)
								del N
								usr.icon_state="run"
								usr.movable=0
								usr.menuable=0
								sleep(35)
								O.dir=SOUTH
					else
						usr<<"Have you caught me any bugs yet!?"
				if(O.name=="Gate Controls")
					switch(alert("Open/Close Gate","Gate Controls","Open","Close","Cancel"))
						if("Open")
							for(var/obj/G in world)
								if(G.name=="Gate")
									del G
							O.icon_state="gateopen"
							usr<<"Gate Opened"
						if("Close")
							var/obj/G1=new/obj/Gate
							var/obj/G2=new/obj/Gate
							G1.loc=locate(56,75,4)
							G2.loc=locate(57,75,4)
							O.icon_state="gateclosed"
							usr<<"Gate Closed"
				if(O.name=="Village Gate Controls")
					switch(alert("Open/Close Gate","Gate Controls","Open","Close","Cancel"))
						if("Open")
							for(var/obj/G in world)
								if(G.name=="VillageFence")
									G.icon_state="invis"
									G.density=0
							O.icon_state="gateopen"
							usr<<"Gate Opened"
						if("Close")
							for(var/obj/G in world)
								if(G.name=="VillageFence")
									G.icon_state="fence"
									G.dir=4
									G.density=1
							O.icon_state="gateclosed"
							usr<<"Gate Closed"
				if(O.name=="Guard Hire")
					switch(alert("Hire another Guard for 1000 rupees?","Guard Hire","Yes","No"))
						if("Yes")
							if(usr.rupees>=1000)
								usr.rupees-=1000
								rupeecounter()
								var/obj/N=new/mob/Guard
								N.loc=locate(95,95,2)
								usr<<"Guard Hired!"
							else
								usr<<"You dont have enough rupees!"
				if(O.name=="mushroom")
					if(usr.mushroom!=1)
						var/obj/N=new/obj/nullitem
						usr.movable=1
						usr.menuable=1
						usr<<sound('find.wav')
						usr.mushroom=1
						usr.icon_state="find2"
						N.icon='items.dmi'
						new/obj/mushroom(usr)
						N.icon_state="findmushroom"
						N.loc=locate(usr.x,usr.y+1,usr.z)
						usr<<"You got a Mushroom"
						usr<<"Wasnt the Witch looking for one of these?"
						O.dir=WEST
						sleep(15)
						del N
						usr.icon_state="run"
						usr.movable=0
						usr.menuable=0
						sleep(35)
						O.dir=SOUTH
					else
						usr<<"Youve already got one of these!"
				if(O.name=="daily news")
					switch(alert(usr,"The current news posted is ::[news]:: would you like to change it?","News","Yes","No"))
						if("Yes")
							if(usr.GM>=1)
								news=input(usr,"Input new News","News","[news]")
							else
								usr<<"You need to be a GM to edit this message"
				if(O.name=="Flag")
					if(capturetime==0)
						if(usr.key!=castleowner&&usr.guild!=castleguild)
							switch(alert(usr,"Capture the castle?","Castle Capture","Yes","No"))
								if("Yes")
									switch(alert(usr,"Capture the castle in the name of your guild?","Castle Capture","Yes","No"))
										if("Yes")
											if(usr.guild!="")
												castleowner=usr.key
												castleguild=usr.guild
												world<<"[usr] has captured Hyrule Castle in the name of [usr.guild]!"
												capturetime=60
												capturecountdown()
											else
												alert(usr,"You arent in a guild!")
												castleguild="Owner"
										if("No")
											castleowner=usr.key
											castleguild="Owner"
											world<<"[usr] has captured Hyrule Castle!"
											capturetime=60
											capturecountdown()
									for(var/mob/M in world)
										if(M.z==2)
											if(M.key)
												sleep(1)
											else
												del M
									var/obj/N=new/mob/Guard
									N.loc=locate(95,95,2)
						else
							usr<<"You already control the castle"
					else
						usr<<"You must wait before the castle can be captured again!"
				if(O.name=="VillageFlag")
					if(Villagecapturetime==0)
						if(usr.key!=Villageowner&&usr.guild!=Villageguild)
							switch(alert(usr,"Capture Kokiri Village?","Village Capture","Yes","No"))
								if("Yes")
									switch(alert(usr,"Capture Kokiri Village in the name of your guild?","Village Capture","Yes","No"))
										if("Yes")
											if(usr.guild!="")
												Villageowner=usr.key
												Villageguild=usr.guild
												world<<"[usr] has captured Kokiri Village in the name of [usr.guild]!"
												Villagecapturetime=60
												Villagecapturecountdown()
											else
												alert(usr,"You arent in a guild!")
												Villageguild="Owner"
										if("No")
											Villageowner=usr.key
											Villageguild="Owner"
											world<<"[usr] has captured Kokiri Village!"
											Villagecapturetime=60
											Villagecapturecountdown()
						else
							usr<<"You already control Kokiri Village"
					else
						usr<<"You must wait before the castle can be captured again!"
				if(O.name=="lock")
					if(usr.keys>=1)
						usr.keys-=1
						usr.loc=locate(O.sendx,O.sendy,O.sendz)
						usr.client.view="11x11"
						usr.client.eye = locate(O.camcentx,O.camcenty,O.camcentz)
						if(O.newsong!=0)
							if(usr.song!=O.newsong)
								usr<<sound(O.newsong,1,0,1)
								usr.song=O.newsong
					else
						usr<<"You need a key"
				if(O.name=="masterlock")
					if(usr.masterkeys>=1)
						usr.masterkeys-=1
						usr.loc=locate(O.sendx,O.sendy,O.sendz)
						usr.client.view="11x11"
						usr.client.eye = locate(O.camcentx,O.camcenty,O.camcentz)
						if(O.newsong!=0)
							if(usr.song!=O.newsong)
								usr<<sound(O.newsong,1,0,1)
								usr.song=O.newsong
					else
						usr<<"You need the master key"
				if(O.name=="enemylock")
					var/enemies=0
					if(usr.key==castleowner)
						usr.loc=locate(O.sendx,O.sendy,O.sendz)
						usr.client.view="11x11"
						usr.client.eye = locate(O.camcentx,O.camcenty,O.camcentz)
						return
					if(usr.guild==castleguild)
						usr.loc=locate(O.sendx,O.sendy,O.sendz)
						usr.client.view="11x11"
						usr.client.eye = locate(O.camcentx,O.camcenty,O.camcentz)
						return
					for(var/mob/M in view())
						if(M.key)
							sleep(1)
						else
							enemies+=1
					if(enemies>0)
						usr<<"You must kill all enemies in this room to go on!"
						usr<<"[enemies] enemies left!"
						return
					else
						usr.loc=locate(O.sendx,O.sendy,O.sendz)
						usr.client.view="11x11"
						usr.client.eye = locate(O.camcentx,O.camcenty,O.camcentz)
				if(O.name=="Flute Boy")
					if(usr.flute!=1)
						alert(usr,"Hello there [usr.name]","Flute Boy","Hello")
						switch(alert(usr,"Are you interested in my music?","Flute Boy","Yes","No"))
							if("Yes")
								switch(alert(usr,"Would you like a flute?","Flute Boy","Yes","No"))
									if("Yes")
										var/obj/N=new/obj/nullitem
										usr.menuable=1
										usr.movable=1
										usr<<sound('find.wav')
										new/obj/flute(usr)
										usr.flute=1
										usr.icon_state="find2"
										N.icon='items.dmi'
										N.icon_state="findflute"
										N.loc=locate(usr.x,usr.y+1,usr.z)
										usr<<"You received a flute from the Flute Boy!"
										sleep(15)
										del N
										usr.icon_state="run"
										alert(usr,"To use your Flute select it from the menu...","Flute Boy","OK")
										alert(usr,"Then press the S button to pull it out","Flute Boy","OK")
										alert(usr,"Once you have it out, notes will appear in the bottom left corner of your screen","Flute Boy","OK")
										alert(usr,"One note will be displayed for each song you know","Flute Boy","OK")
										alert(usr,"Click on the note for the song you wish to play","Flute Boy","OK")
										alert(usr,"Now pay close attention as I play this song","Flute Boy","OK")
										usr<<sound('flute.mid')
										sleep(130)
										var/obj/K=new/obj/nullitem
										usr.menuable=1
										usr.movable=1
										usr<<sound('find.wav')
										usr.icon_state="find2"
										K.icon='items.dmi'
										K.icon_state="findsong1"
										K.loc=locate(usr.x,usr.y+1,usr.z)
										sleep(15)
										del K
										usr.icon_state="run"
										usr.menuable=0
										usr.movable=0
										usr<<"You learned the Sonata of the Start House, use it any time you want to go home."
										usr<<sound('world.mid')
										alert(usr,"There, now you know the Sonata of Start House","Flute Boy","Thanks")
										alert(usr,"If you play this song it will return you to the start house from anywhere in the world!","Flute Boy","Bye")
										usr.menuable=0
										usr.movable=0
										usr.flute=1
					else
						usr<<"You can hear a beautiful melody coming from his flute"
				if(O.name=="Old Man")
					if(usr.sword>=1)
						alert("Use your father's sword well, [usr.name].","Old Man")
					else
						alert(usr,"Hello, [usr]","Old Man")
						alert(usr,"Now that your father has passed away I shall be watching over you","Old Man")
						alert(usr,"Here, He wanted me to give you this...","Old Man")
						var/obj/N=new/obj/nullitem
						usr.menuable=1
						usr.movable=1
						usr<<sound('find.wav')
						new/obj/Fathers_Sword(usr)
						usr.sword=1
						usr.icon_state="find2"
						N.icon='items.dmi'
						N.icon_state="findsword1"
						N.loc=locate(usr.x,usr.y+1,usr.z)
						sleep(15)
						del N
						usr.icon_state="run"
						usr.menuable=0
						usr.movable=0
						alert(usr,"You got your father's sword!")
				if(O.name=="Malon")
					if(usr.eponassong!=1)
						switch(alert("I see you like the horses, if you do some chores for me I'll give you one","Malon","OK","No Thanks"))
							if("OK")
								alert("Alright then, Bring me 10 bottles of milk and ill give you a horse","Malon")
								alert("So far youve brought me [usr.broughtmilk] bottles","Malon")
					else
						usr<<"How do you like the horse?"
				if(O.name=="Dying Zora")
					if(usr.zoramask!=1)
						alert(usr,"Water...","Dying Zora","Hold on buddy!")
					else
						alert(usr,"Theres nothing you can do now, hes already dead")
				if(O.name=="Castle Sign")
					usr<<"Hyrule Castle"
					usr<<"Ruling Player: [castleowner]"
					usr<<"Ruling Guild: [castleguild]"
				if(O.name=="Kokiri Village Sign")
					usr<<"Kokiri Village: Still Under Construction"
					usr<<"Ruling Player: [Villageowner]"
					usr<<"Ruling Guild: [Villageguild]"
				if(O.name=="Banker")
					switch(input("How may I help you today?","Banker")in list("Deposit","Withdraw","Balance","Cancel"))
						if("Deposit")
							var/deposit=input("You have [usr.rupees] rupees how many would you like to deposit?","Banker")as num
							if(deposit<0)
								usr<<alert(usr,"You cant deposit negative rupees!","Banker","Ok")
							else
								if(deposit<=usr.rupees)
									usr.rupees-=deposit
									usr.banked+=deposit
									rupeecounter()
									usr<<alert(usr,"Your rupees have been deposited","Banker","Ok")
								else
									usr<<alert(usr,"Sorry, you dont have that many rupees","Banker","Ok")
						if("Withdraw")
							var/withdraw=input("You have [usr.banked] rupees how many would you like to withdraw?","Banker")as num
							if(withdraw<0)
								usr<<alert(usr,"You cant withdraw negative rupees!","Banker","Ok")
							else
								if(withdraw<=usr.banked)
									usr.banked-=withdraw
									usr.rupees+=withdraw
									rupeecounter()
									usr<<alert(usr,"Heres your rupees","Banker","Ok")
								else
									usr<<alert(usr,"Sorry, you dont have that many rupees","Banker","Ok")
						if("Balance")
							usr<<alert(usr,"You have [usr.banked] rupees in the bank","Banker","Ok")
				if(O.name=="statue")
					if(O.dir==4)
						if(usr.dir==3)
							if(usr.sword<2)
								var/obj/N=new/obj/nullitem
								usr.menuable=1
								usr.movable=1
								usr<<sound('find.wav')
								new/obj/Master_Sword(usr)
								usr.sword=3
								usr.icon_state="find2"
								N.icon='items.dmi'
								N.icon_state="findsword1"
								N.loc=locate(usr.x,usr.y+1,usr.z)
								usr<<"You found the Master Sword!"
								sleep(15)
								del N
								usr.icon_state="run"
								usr.menuable=0
								usr.movable=0
				if(O.name=="BuyArrow")
					if(usr.rupees>=10)
						if(usr.arrows<99)
							usr.rupees-=10
							usr.arrows+=10
							usr.rupeecounter()
							usr.arrowcounter()
							var/obj/N=new/obj/nullitem
							usr.menuable=1
							usr.movable=1
							usr<<sound('find.wav')
							usr.icon_state="find2"
							N.icon='items.dmi'
							N.icon_state="findarrow"
							N.loc=locate(usr.x,usr.y+1,usr.z)
							usr<<"You got 10 arrows!"
							sleep(15)
							del N
							usr.icon_state="run"
							usr.menuable=0
							usr.movable=0
							sleep(35)
						else
							usr<<"You cant carry any more arrows"
					else
						usr<<"You dont have enough"
				if(O.name=="BuyBomb")
					if(usr.rupees>=10)
						if(usr.bombs<99)
							usr.rupees-=10
							usr.bombs+=10
							usr.rupeecounter()
							usr.bombcounter()
							var/obj/N=new/obj/nullitem
							usr.movable=1
							usr.menuable=1
							usr<<sound('find.wav')
							usr.icon_state="find2"
							N.icon='items.dmi'
							N.icon_state="findbomb"
							N.loc=locate(usr.x,usr.y+1,usr.z)
							usr<<"You got 10 bombs!"
							sleep(15)
							del N
							usr.icon_state="run"
							usr.movable=0
							usr.menuable=0
							sleep(35)
						else
							usr<<"You cant carry any more bombs"
					else
						usr<<"You dont have enough"
				if(O.name=="BuyKey")
					if(usr.rupees>=100)
						if(usr.keys<99)
							usr.rupees-=100
							usr.keys+=1
							usr.rupeecounter()
							var/obj/N=new/obj/nullitem
							usr.movable=1
							usr.menuable=1
							usr<<sound('find.wav')
							usr.icon_state="find2"
							N.icon='items.dmi'
							N.icon_state="findkey"
							N.loc=locate(usr.x,usr.y+1,usr.z)
							usr<<"You got a key!"
							sleep(15)
							del N
							usr.icon_state="run"
							usr.movable=0
							usr.menuable=0
							sleep(35)
						else
							usr<<"You cant carry any more keys"
					else
						usr<<"You dont have enough"
				if(O.ridable!=0)
					if(usr.icon!='zora.dmi')
						usr.loc=O.loc
						O.putx=O.x
						O.puty=O.y
						O.putz=O.z
						O.loc=locate(1,1,1)
						if(O.name=="horse")
							usr.replace=1
						if(O.name=="horse_")
							usr.replace=0
						usr.icon_state="epona"
						usr.riding=1
						sleep(300)
						if(usr.replace==1)
							O.loc=locate(locate(O.putx,O.puty,O.putz))
						return
					else
						usr<<"You cant ride a horse right now!"
				if(O.info!=0)
					usr<<"[O.info]"
				if(O.contained!=0)
					if(O.contained=="heart4")
						if(usr.maxhearts==3)
							var/obj/N=new/obj/nullitem
							usr.menuable=1
							usr.movable=1
							usr<<sound('find.wav')
							usr.maxhearts=4
							usr.hearts=usr.maxhearts
							heartcheck()
							usr.icon_state="find2"
							N.icon='items.dmi'
							N.icon_state="findfullheart"
							N.loc=locate(usr.x,usr.y+1,usr.z)
							usr<<"You gained a heart!"
							O.dir=WEST
							sleep(15)
							del N
							usr.icon_state="run"
							usr.menuable=0
							usr.movable=0
						else
							usr<<"You cant get this heart now"
						usr.loc=locate(39,58,4)
						usr.client.view=5
						usr.client.eye = usr.client.mob
						O.dir=SOUTH
					if(O.contained=="heart5")
						if(usr.maxhearts==4)
							var/obj/N=new/obj/nullitem
							usr.menuable=1
							usr.movable=1
							usr<<sound('find.wav')
							usr.maxhearts=5
							usr.hearts=usr.maxhearts
							heartcheck()
							usr.icon_state="find2"
							N.icon='items.dmi'
							N.icon_state="findfullheart"
							N.loc=locate(usr.x,usr.y+1,usr.z)
							usr<<"You gained a heart!"
							O.dir=WEST
							sleep(15)
							del N
							usr.icon_state="run"
							usr.menuable=0
							usr.movable=0
						else
							usr<<"You cant get this heart now"
						usr.loc=locate(63,84,4)
						usr.client.view=5
						usr.client.eye = usr.client.mob
						O.dir=SOUTH
					if(O.contained=="heart6")
						if(usr.maxhearts==5)
							var/obj/N=new/obj/nullitem
							usr.menuable=1
							usr.movable=1
							usr<<sound('find.wav')
							usr.maxhearts=6
							usr.hearts=usr.maxhearts
							heartcheck()
							usr.icon_state="find2"
							N.icon='items.dmi'
							N.icon_state="findfullheart"
							N.loc=locate(usr.x,usr.y+1,usr.z)
							usr<<"You gained a heart!"
							O.dir=WEST
							sleep(15)
							del N
							usr.icon_state="run"
							usr.menuable=0
							usr.movable=0
						else
							usr<<"You cant get this heart now"
						usr.loc=locate(24,20,4)
						usr.client.view=5
						usr.client.eye = usr.client.mob
						O.dir=SOUTH
					if(O.contained=="key")
						if(usr.keys==0)
							var/obj/N=new/obj/nullitem
							usr.movable=1
							usr.menuable=1
							usr<<sound('find.wav')
							usr.keys+=1
							usr.icon_state="find2"
							N.icon='items.dmi'
							N.icon_state="findkey"
							N.loc=locate(usr.x,usr.y+1,usr.z)
							usr<<"You got a key"
							usr<<"These can be used to unlock doors!"
							O.dir=WEST
							sleep(15)
							del N
							usr.icon_state="run"
							usr.movable=0
							usr.menuable=0
							sleep(35)
							O.dir=SOUTH
						else
							usr<<"An empty chest"
							O.dir=WEST
							sleep(50)
							O.dir=SOUTH
					if(O.contained=="masterkey")
						if(usr.masterkeys==0)
							var/obj/N=new/obj/nullitem
							usr.movable=1
							usr.menuable=1
							usr<<sound('find.wav')
							usr.masterkeys+=1
							usr.icon_state="find2"
							N.icon='items.dmi'
							N.icon_state="findmasterkey"
							N.loc=locate(usr.x,usr.y+1,usr.z)
							usr<<"You got a masterkey"
							usr<<"Now head for the boss!"
							O.dir=WEST
							sleep(15)
							del N
							usr.icon_state="run"
							usr.movable=0
							usr.menuable=0
							sleep(35)
							O.dir=SOUTH
						else
							usr<<"An empty chest"
							O.dir=WEST
							sleep(50)
							O.dir=SOUTH
					if(O.contained=="bottle")
						if(usr.bottle1!=1)
							var/obj/N=new/obj/nullitem
							usr.movable=1
							usr.menuable=1
							usr<<sound('find.wav')
							new/obj/bottle(usr)
							usr.bottle1=1
							usr.icon_state="find2"
							N.icon='items.dmi'
							N.icon_state="findbottle"
							N.loc=locate(usr.x,usr.y+1,usr.z)
							usr<<"You got \a [O.contained]"
							usr<<"Press Esc and click the Bottle to select it"
							usr<<"Press S while the Bottle is selected to use it"
							O.dir=WEST
							sleep(15)
							del N
							usr.icon_state="run"
							usr.movable=0
							usr.menuable=0
							sleep(35)
							O.dir=SOUTH
						else
							usr<<"An empty chest"
							O.dir=WEST
							sleep(50)
							O.dir=SOUTH
					if(O.contained=="bombbag")
						if(usr.bombbag!=1)
							var/obj/N=new/obj/nullitem
							usr.movable=1
							usr.menuable=1
							usr<<sound('find.wav')
							new/obj/bombbag(usr)
							usr.bombbag=1
							usr.icon_state="find2"
							N.icon='items.dmi'
							N.icon_state="findbomb"
							N.loc=locate(usr.x,usr.y+1,usr.z)
							usr.bombs+=10
							usr.bombcounter()
							usr<<"You got the Bombs!"
							usr<<"Press Esc and click the Bomb Bag to select Bombs"
							usr<<"Press S while Bombs are selected to lay a Bomb"
							O.dir=WEST
							sleep(15)
							del N
							usr.icon_state="run"
							usr.movable=0
							usr.menuable=0
							sleep(35)
							O.dir=SOUTH
						else
							usr<<"An empty chest"
							O.dir=WEST
							sleep(50)
							O.dir=SOUTH
					if(O.contained=="hookshot")
						if(usr.hookshot!=1)
							var/obj/N=new/obj/nullitem
							usr.movable=1
							usr.menuable=1
							usr<<sound('find.wav')
							new/obj/hookshot(usr)
							usr.hookshot=1
							usr.icon_state="find2"
							N.icon='items.dmi'
							N.icon_state="findhookshot"
							N.loc=locate(usr.x,usr.y+1,usr.z)
							usr<<"You got the HookShot!"
							usr<<"Press Esc and click the HookShot to select it"
							usr<<"Press S while the HookShot is selected to pull certain objects and move yourself across holes!"
							O.dir=WEST
							sleep(15)
							del N
							usr.icon_state="run"
							usr.movable=0
							usr.menuable=0
							sleep(35)
							O.dir=SOUTH
						else
							usr<<"An empty chest"
							O.dir=WEST
							sleep(50)
							O.dir=SOUTH
					if(O.contained=="bombs")
						if(usr.bombs==0)
							var/obj/N=new/obj/nullitem
							usr.movable=1
							usr.menuable=1
							usr<<sound('find.wav')
							usr.icon_state="find2"
							N.icon='items.dmi'
							N.icon_state="findbomb"
							N.loc=locate(usr.x,usr.y+1,usr.z)
							usr.bombs+=10
							usr.bombcounter()
							usr<<"You got 10 Bombs!"
							O.dir=WEST
							sleep(15)
							del N
							usr.icon_state="run"
							usr.movable=0
							usr.menuable=0
							sleep(35)
							O.dir=SOUTH
						else
							usr<<"An empty chest"
							O.dir=WEST
							sleep(50)
							O.dir=SOUTH
					if(O.contained=="arrows")
						if(usr.arrows==0)
							var/obj/N=new/obj/nullitem
							usr.movable=1
							usr.menuable=1
							usr<<sound('find.wav')
							usr.icon_state="find2"
							N.icon='items.dmi'
							N.icon_state="findarrow"
							N.loc=locate(usr.x,usr.y+1,usr.z)
							usr.arrows+=10
							usr.arrowcounter()
							usr<<"You got 10 Arrows!"
							O.dir=WEST
							sleep(15)
							del N
							usr.icon_state="run"
							usr.movable=0
							usr.menuable=0
							sleep(35)
							O.dir=SOUTH
						else
							usr<<"An empty chest"
							O.dir=WEST
							sleep(50)
							O.dir=SOUTH
					if(O.contained=="bow")
						if(usr.bow!=1)
							var/obj/N=new/obj/nullitem
							usr.movable=1
							usr.menuable=1
							usr<<sound('find.wav')
							new/obj/bow(usr)
							usr.bow=1
							usr.icon_state="find2"
							N.icon='items.dmi'
							N.icon_state="findbow"
							N.loc=locate(usr.x,usr.y+1,usr.z)
							usr.arrows+=10
							usr.arrowcounter()
							usr<<"You got the Bow!"
							usr<<"Press Esc and click the Bow to select it"
							usr<<"Press S while the Bow is selected to shoot an arrow"
							O.dir=WEST
							sleep(15)
							del N
							usr.icon_state="run"
							usr.movable=0
							usr.menuable=0
							sleep(35)
							O.dir=SOUTH
						else
							usr<<"An empty chest"
							O.dir=WEST
							sleep(50)
							O.dir=SOUTH
					if(O.contained=="boomerang")
						if(usr.boomerang!=1)
							var/obj/N=new/obj/nullitem
							usr.movable=1
							usr.menuable=1
							usr<<sound('find.wav')
							new/obj/boomerangy(usr)
							usr.boomerang=1
							usr.icon_state="find2"
							N.icon='items.dmi'
							N.icon_state="findboomerang"
							N.loc=locate(usr.x,usr.y+1,usr.z)
							usr<<"You got the Boomerang!"
							usr<<"Press Esc and click the Boomerang to select it"
							usr<<"Press S while the Boomerang is selected to throw it"
							O.dir=WEST
							sleep(15)
							del N
							usr.icon_state="run"
							usr.movable=0
							usr.menuable=0
							sleep(35)
							O.dir=SOUTH
						else
							usr<<"An empty chest"
							O.dir=WEST
							sleep(50)
							O.dir=SOUTH
		Use()
			set hidden=1
			if(usr.icon_state!="swim")
				if(usr.icon_state!="epona"&&usr.icon_state!="carry")
					if(usr.selecteditem=="Net")
						usr.movable=1
						flick("net",usr)
						usr.icon_state="run"
						for(var/obj/O in view(1,usr))
							if(O.name=="fairy")
								if(usr.bottle1==1)
									if(usr.bottled==0)
										switch(alert(usr,"You caught a Fairy! What do you want to do with it?","Capture","Keep","Release"))
											if("Keep")
												usr<<"You put the Fairy in your bottle"
												usr.bottled="Fairy"
												del O
									else
										usr<<"Too bad you dont have a bottle to keep this in"
								else
									usr<<"Too bad you dont have a bottle to keep this in"
						sleep(10)
						usr.movable=0
					if(usr.selecteditem=="Magicpowder")
						usr.movable=1
						var/obj/N=new/obj/nullitem
						N.icon='items.dmi'
						N.icon_state="sprinkle"
						N.dir=usr.dir
						N.layer=MOB_LAYER+1
						N.loc=usr.loc
						sleep(5)
						del N
						usr.movable=0
					if(usr.selecteditem=="Hookshot")
						usr.movable=1
						var/obj/N=new/mob/hook
						N.loc=(get_step(usr,usr.dir))
						N.owner=usr.key
						walk(N,usr.dir,3.5)
						sleep(10)
						usr.movable=0
						del N
					if(usr.selecteditem=="Zoramask")
						if(usr.icon=='zora.dmi')
							flick('masks.dmi',usr)
							usr.icon=usr.micon
							if(usr.customcolor==1)
								var/clothesover = 'clothes.dmi'
								clothesover += rgb(usr.rclothes,usr.gclothes,usr.bclothes)
								usr.overlays += clothesover
							if(usr.customcolor==2)
								var/clothesover = 'dress.dmi'
								clothesover += rgb(usr.rclothes,usr.gclothes,usr.bclothes)
								usr.overlays += clothesover
						else
							flick('masks.dmi',usr)
							usr.micon=usr.icon
							usr.overlays=null
							usr.icon='zora.dmi'
					if(usr.selecteditem=="Mushroom")
						for(var/obj/O in get_step(usr,usr.dir))
							if(O.name=="Sik The Witch")
								switch(alert(usr,"Ohhhh! You have a Mushroom! If you give it to me I can make you something special","Sik The Witch","Give","Keep"))
									if("Give")
										var/obj/N=new/obj/nullitem
										usr.menuable=1
										usr.movable=1
										usr<<sound('find.wav')
										new/obj/magicpowder(usr)
										for(var/obj/M in usr.contents)
											if(M.name=="mushroom")
												del M
										usr.icon_state="find2"
										N.icon='items.dmi'
										N.icon_state="findmagicpowder"
										N.loc=locate(usr.x,usr.y+1,usr.z)
										usr.selecteditem="Magicpowder"
										heartcheck()
										usr<<"You received a bag of Magic Powder from the Witch!"
										sleep(15)
										del N
										usr.icon_state="run"
										usr.menuable=0
										usr.movable=0
										usr.magicpowder=1
							else
								usr<<"You cant use this here"
					if(usr.selecteditem=="Flute")
						if(usr.icon_state!="flute")
							usr.movable=1
							usr.icon_state="flute"
							songcheck()
						else
							usr.movable=0
							usr.icon_state="run"
							songclear()
					if(usr.selecteditem=="Bottle")
						if(usr.bottled=="Milk")
							for(var/obj/O in get_step(usr,usr.dir))
								if(O.name=="Malon")
									usr.broughtmilk+=1
									if(usr.broughtmilk==10)
										usr.bottled=0
										heartcheck()
										alert(usr,"OK, youve brought me enough now!","Malon")
										alert(usr,"Now I will teach you this song","Malon")
										alert(usr,"Just play it and your horse will come to you","Malon")
										usr.eponassong=1
										var/obj/N=new/obj/nullitem
										usr.menuable=1
										usr.movable=1
										usr<<sound('find.wav')
										usr.icon_state="find2"
										N.icon='items.dmi'
										N.icon_state="findsong2"
										N.loc=locate(usr.x,usr.y+1,usr.z)
										sleep(15)
										del N
										usr.icon_state="run"
										usr.menuable=0
										usr.movable=0
										usr<<"You learned Epona's Song, use it any time you want Epona to come to you."
									else
										usr.bottled=0
										heartcheck()
										alert(usr,"So far youve brought me [usr.broughtmilk] bottles","Malon")
									return
							usr.hearts+=5
							usr<<"You drink the milk"
							if(usr.hearts>usr.maxhearts)
								usr.hearts=usr.maxhearts
							usr.bottled=0
							usr<<sound('heart.wav')
							heartcheck()
						if(usr.bottled=="Fairy")
							usr.hearts=usr.maxhearts
							usr.bottled=0
							usr<<sound('heart.wav')
							heartcheck()
						if(usr.bottled=="Water")
							for(var/obj/O in get_step(usr,usr.dir))
								if(O.name=="Dying Zora")
									if(usr.zoramask!=1)
										usr.bottled=0
										statadd()
										usr.icon_state="drink"
										alert(usr,"Thanks, but its too late for me...","Dying Zora")
										alert(usr,"Here, take this mask, with it youll be able to become a Zora","Dying Zora")
										alert(usr,"Please, use it, and tell my people that I wont be coming back","Dying Zora","Dont worry, Ill tell them!")
										var/obj/N=new/obj/nullitem
										usr.menuable=1
										usr.movable=1
										usr<<sound('find.wav')
										new/obj/zoramask(usr)
										usr.zoramask=1
										usr.icon_state="find2"
										N.icon='masks.dmi'
										N.icon_state="findzoramask"
										N.loc=locate(usr.x,usr.y+1,usr.z)
										usr<<"You received the Zora Mask from the Dying Zora!"
										sleep(15)
										del N
										usr.icon_state="run"
										usr.menuable=0
										usr.movable=0
										return
									else
										usr<<"You dump the water on him but nothing happens"
										usr.bottled=0
										statadd()
										return
							usr<<"You dump out the water..."
							usr.bottled=0
							statadd()
						if(usr.bottled==0)
							for(var/mob/M in get_step(usr,usr.dir))
								if(M.name=="Cow")
									if(M.key)
										usr<<"lol wtf... no milking players! =P"
									else
										usr<<"You got some Milk from the Cow"
										usr.bottled="Milk"
										statadd()
							for(var/obj/O in get_step(usr,usr.dir))
								if(O.name=="WaterFall")
									usr<<"You got some Water from the Water Fall"
									usr.bottled="Water"
									statadd()
						usr.icon_state="drink"
						sleep(20)
						usr.icon_state="run"
					if(usr.selecteditem=="Bow")
						if(usr.arrows>=1)
							view()<<sound('arrow.wav')
							flick("firebow",usr)
							usr.icon_state="run"
							usr.arrows-=1
							arrowcounter()
							var/obj/A=new/obj/Arrow
							A.loc=usr.loc
							walk(A,usr.dir,2)
							sleep(5)
							sleep(15)
							del A
					if(usr.selecteditem=="Boomerang")
						if(usr.hasboomerang==0)
							usr.hasboomerang=1
							view()<<sound('boomerang.wav')
							var/obj/A=new/obj/Boomerang
							A.loc=usr.loc
							walk(A,usr.dir,2)
							sleep(10)
							walk(A,0,0)
							step_towards(A,usr)
							sleep(2)
							step_towards(A,usr)
							sleep(2)
							step_towards(A,usr)
							sleep(2)
							step_towards(A,usr)
							sleep(2)
							A.density=0
							step_towards(A,usr)
							sleep(2)
							del A
							usr.hasboomerang=0
					if(usr.selecteditem=="Bomb")
						if(usr.bombs>=1)
							view()<<sound('put.wav')
							usr.bombs-=1
							usr.bombcounter()
							var/obj/B=new/obj/Bomb
							B.loc=(get_step(usr,usr.dir))
							sleep(10)
							B.icon_state="bomb1"
							sleep(10)
							view()<<sound('explode.wav')
							B.icon_state="explosion"
							for(var/obj/O in get_step(usr,usr.dir))
								if(O.name=="pitcover")
									B.density=0
									pitcovermove(O)
									del B
							for(var/mob/M in oview(B,1))
								if(M.NPC==0)
									if(M.pkable==1)
										view()<<sound('oof.wav')
										if(M.icon_state=="epona")
											flick("eponadamage",M)
										else
											flick("damage",M)
										step_away(M,B,2)
										M.hearts-=1
										heartrespawn(M)
										deathcheck(M)
										sleep(5)
										del B
								else
									M.icon_state=copytext(M.name,1,0)+"damage"
									M.hearts-=1
									step_away(M,B,2)
									deathcheck(M)
									sleep(5)
									M.icon_state=M.name
									del B
							sleep(5)
							del B

		Setnick(t as text)
			if(usr.setnickcounter<=0)
				t=copytext(t,1,50)
				world<<"[usr.name] is now known as [t]!"
				usr.name=t
				usr.setnickcounter=10
				sleep(10)
				usr.setnickcounter-=1
				sleep(10)
				usr.setnickcounter-=1
				sleep(10)
				usr.setnickcounter-=1
				sleep(10)
				usr.setnickcounter-=1
				sleep(10)
				usr.setnickcounter-=1
				sleep(10)
				usr.setnickcounter-=1
				sleep(10)
				usr.setnickcounter-=1
				sleep(10)
				usr.setnickcounter-=1
				sleep(10)
				usr.setnickcounter-=1
				sleep(10)
				usr.setnickcounter-=1
			else
				usr<<"You must wait 10 seconds before changing your name again"
		Setdesc(d as text)
			d=copytext(d,1,500)
			usr.description=d
		Setcolor()
			switch(input("What color would you like?","Color Change")in list("Custom"))
				if("Custom")
					if(usr.icon=='link.dmi')
						customcolor()
					if(usr.icon=='zelda.dmi')
						customcolorzelda()
		Setchar()
			switch(input("Who do you wish to be?","Character")in list("Link","Zelda"))
				if("Link")
					usr.overlays=""
					usr.icon='link.dmi'
					var/clothesover = 'clothes.dmi'
					clothesover += rgb(usr.rclothes,usr.gclothes,usr.bclothes)
					usr.overlays += clothesover
					usr.customcolor=1
				if("Zelda")
					usr.overlays=""
					usr.icon='zelda.dmi'
					var/clothesover = 'dress.dmi'
					clothesover += rgb(usr.rclothes,usr.gclothes,usr.bclothes)
					usr.overlays += clothesover
					usr.customcolor=2
		Credits()
			usr<<"©redits"
			usr<<"Original Concepts and Designs belong to Nintendo"
			usr<<"Byond Scripting and Graphics by Strai"
			usr<<"Additional Graphics Provided by Mastephen"
			usr<<"Full Map Rips Provided by Kakashi"
		Forums()
			usr << link("http://straygames.forumer.com/")
		Help()
			usr<<browse(help)
		Stop_Music()
			usr<<sound(null)
		Toggle_PK()
			if(usr.pkable==0)
				usr.pkable=1
				usr<<"You can now be PKed!"
				return
			else
				if(usr.z!=2)
					if(usr.bounty<=0)
						usr.pkable=0
						usr<<"You can no longer be PKed"
						return
					else
						usr.pkable=1
						usr<<"You cant turn PK off when you have a bounty on you!"
						return
				else
					usr<<"You cant turn off your PK inside castles!"
		Drop1()
			set hidden=1
			if(usr.rupees>=1)
				view()<<sound('rupee.wav')
				usr.rupees-=1
				var/obj/R=new/obj/Rupee_
				R.loc=get_step(usr,usr.dir)
				usr.rupeecounter()
				sleep(300)
				del R
		Drop2()
			set hidden=1
			if(usr.rupees>=5)
				view()<<sound('rupee.wav')
				usr.rupees-=5
				var/obj/R=new/obj/Rupee5_
				R.loc=get_step(usr,usr.dir)
				usr.rupeecounter()
				sleep(300)
				del R
		Drop3()
			set hidden=1
			if(usr.rupees>=20)
				view()<<sound('rupee.wav')
				usr.rupees-=20
				var/obj/R=new/obj/Rupee20_
				R.loc=get_step(usr,usr.dir)
				usr.rupeecounter()
				sleep(300)
				del R
		Drop4()
			set hidden=1
			if(usr.rupees>=50)
				view()<<sound('rupee.wav')
				usr.rupees-=50
				var/obj/R=new/obj/Rupee50_
				R.loc=get_step(usr,usr.dir)
				usr.rupeecounter()
				sleep(300)
				del R
		Drop5()
			set hidden=1
			if(usr.rupees>=100)
				view()<<sound('rupee.wav')
				usr.rupees-=100
				var/obj/R=new/obj/Rupee100_
				R.loc=get_step(usr,usr.dir)
				usr.rupeecounter()
				sleep(300)
				del R
turf
	Entered()
		if(src.newsong!=0)
			if(usr.song!=src.newsong)
				usr<<sound(src.newsong,1,0,1)
				usr.song=src.newsong

//VARS
var/list/banned=new/list()
var/list/guilds=new/list()
var/proccounter=0
var/version=3
var/welcomemessage="NOTE: Zelda Online is still under construction"
var/host=""
var/news="No News Posted"
var/bountyname1="Thief"
var/bountyname2="Thief"
var/bountyname3="Thief"
var/bountyname4="Thief"
var/bountyname5="Thief"
var/bounty1=100
var/bounty2=100
var/bounty3=100
var/bounty4=100
var/bounty5=100
var/capturetime=0
var/Villagecapturetime=0
var/castleowner="Strai"
var/castleguild="Owner"
var/Villageowner="Strai"
var/Villageguild="Owner"
var/savecheck=0
mob/var/eponassong=0
mob/var/saycount=0
mob/var/rainx=1
mob/var/carrying=1
mob/var/rainy=1
mob/var/movable=0
mob/var/mobset=0
mob/var/incastle=0
mob/var/attacking=0
mob/var/menu=0
mob/var/save=0
mob/var/bounty=0
mob/var/customcolor=0
mob/var/lastx=0
mob/var/lasty=0
mob/var/lastz=0
mob/var/lift=0
mob/var/rclothes=0
mob/var/gclothes=0
mob/var/bclothes=0
mob/var/broughtmilk=0
mob/var/riding=0
mob/var/BP=0
mob/var/picon='link.dmi'
mob/var/picon_state="run"
mob/var/peye=0
mob/var/pview=5
mob/var/guild=""
mob/var/selecteditem=0
mob/var/hearts=3
mob/var/banked=0
mob/var/bottled=0
mob/var/invitable=0
mob/var/maxhearts=3
mob/var/mp=50
mob/var/maxmp=50
mob/var/sword=1/2
mob/var/shield=0
mob/var/mail=0
mob/var/mute=0
mob/var/micon=0
mob/var/rupees=0
mob/var/bombs=0
mob/var/description="No info provided"
mob/var/hasboomerang=0
mob/var/arrows=0
mob/var/menuable=0
mob/var/kills=0
mob/var/deaths=0
mob/var/keys=0
mob/var/masterkeys=0
mob/var/owner=null
mob/var/pkable=0
mob/var/NPC=0
mob/var/replace=0
mob/var/hookable=0
mob/var/GM=0
mob/var/messagecounter=0
mob/var/messagetime=0
mob/var/setnickcounter=0
mob/var/song='world.mid'
obj/var/hookable=0
obj/var/liftable=0
obj/var/info=0
obj/var/owner=null
obj/var/lastdir=2
obj/var/contained=0
obj/var/ridable=0
obj/var/sendx=5
obj/var/sendy=5
obj/var/sendz=3
obj/var/camcentx=6
obj/var/camcenty=6
obj/var/camcentz=3
obj/var/putx=0
obj/var/puty=0
obj/var/putz=0
obj/var/NPC=2
obj/var/newsong=0
turf/var/hookable=0
turf/var/newsong=0
turf/var/enterdir=0
turf/var/lastdir=0
turf/var/NPC=2
//itemvars
mob/var/bottle1=0
mob/var/bombbag=0
mob/var/bow=0
mob/var/boomerang=0
mob/var/flute=0
mob/var/hookshot=0
mob/var/shovel=0
mob/var/magicpowder=0
mob/var/torch=0
mob/var/net=0
mob/var/zoramask=0
mob/var/shield1=0
mob/var/mushroom=0
//turf areas
turf
	areas
		zorasdomain
			icon='zorasdomain.bmp'
			icon_state="0,0"
			density=0
		zorasdomainentrance
			icon='zorasdomainentrance.bmp'
			icon_state="0,0"
			density=0
		dungeonland
			icon='dungeonland.bmp'
			icon_state="0,0"
			density=0
		kakirovillage
			icon='kakirovillage.bmp'
			icon_state="0,0"
			density=0
		underbridge
			icon='underbridge.bmp'
			icon_state="0,0"
			density=0
		entrance
			icon='entrance.bmp'
			icon_state="0,0"
			density=0
//TURFS
turf
	icon='turf.dmi'
	layer=TURF_LAYER
	hole
		icon_state="black"
		density=0
		layer=TURF_LAYER+1
		Enter(var/mob/M)
			if(M.key)
				usr.movable=1
				view()<<sound('falling.wav')
				flick("fall",M)
				M.lastx=usr.x
				M.lasty=usr.y
				M.lastz=usr.z
				M.loc=(get_step(M,M.dir))
				sleep(10)
				if(M.icon_state=="epona")
					flick("eponadamage",M)
				else
					flick("damage",M)
				usr.loc=locate(usr.lastx,usr.lasty,usr.lastz)
				usr.hearts-=1/4
				view()<<sound('oof.wav')
				heartrespawn(M)
				pitdeathcheck(M)
				sleep(5)
				usr.movable=0
				return 1
			else
				if(M.name=="hook")
					return 1
				else
					return

	black
		icon_state="black"
		density=1
	Throne
		icon_state="throne"
		density=0
		Entered()
			usr.icon_state="sit"
			usr.pixel_y=-8
			usr.dir=2
		Exited()
			usr.pixel_y=0
			usr.icon_state="run"
	treepipe
		icon_state="treepipe"
		density=0
	grass
		icon_state="grass"
		density=0
	dirt
		icon_state="dirt"
		density=0
	moss
		layer=TURF_LAYER+1
		icon_state="moss"
		density=1
	tall_grass
		icon_state="tallgrass"
		density=0
	wall
		icon_state="walln"
		density=1
	prison
		icon_state="prison"
		density=1
	stump
		icon_state="stump"
		density=1
	floor
		icon_state="floor"
		density=0
	castle
		icon_state="castle"
		density=1
	big_bush
		icon_state="bush"
		density=1
	deep_water
		icon_state="deepwater"
		density=0
		Enter(var/mob/M)
			if(M.key)
				if(M.icon=='zora.dmi'&&src.icon_state=="deepwater")
					return 1
				else
					usr.movable=1
					view()<<sound('falling.wav')
					flick("fall",M)
					M.lastx=usr.x
					M.lasty=usr.y
					M.lastz=usr.z
					M.loc=(get_step(M,M.dir))
					sleep(10)
					if(M.icon_state=="epona")
						flick("eponadamage",M)
					else
						flick("damage",M)
					usr.loc=locate(usr.lastx,usr.lasty,usr.lastz)
					usr.hearts-=1/4
					view()<<sound('oof.wav')
					heartrespawn(M)
					pitdeathcheck(M)
					sleep(5)
					usr.movable=0
					return
			else
				if(M.name=="hook")
					return 1
				else
					return
		Entered()
			if(usr.key)
				if(usr.icon=='zora.dmi'&&src.icon_state=="deepwater")
					usr.icon_state="swim"
		Exited()
			if(usr.key)
				usr.icon_state="run"
	door
		icon_state="wallbc"
		density=0
		var/sendx=5
		var/sendy=5
		var/sendz=3
		var/camcentx=6
		var/camcenty=6
		var/camcentz=3
		Enter()
			if(src.density==0)
				if(usr.key)
					if(src.enterdir==0)
						return 1
					else
						if(usr.dir==src.enterdir)
							return 1
		Entered()
			if(usr.key)
				if(src.enterdir!=0)
					if(usr.dir==src.enterdir)
						sleep(5)
						usr.loc=locate(src.sendx,src.sendy,src.sendz)
						usr.client.view="11x11"
						usr.client.eye = locate(src.camcentx,src.camcenty,src.camcentz)
						if(src.newsong!=0)
							if(usr.song!=src.newsong)
								usr<<sound(null)
								usr<<sound(src.newsong,1,0,1)
								usr.song=src.newsong
				else
					sleep(5)
					usr.loc=locate(src.sendx,src.sendy,src.sendz)
					usr.client.view="11x11"
					usr.client.eye = locate(src.camcentx,src.camcenty,src.camcentz)
					if(src.newsong!=0)
						if(usr.song!=src.newsong)
							usr<<sound(null)
							usr<<sound(src.newsong,1,0,1)
							usr.song=src.newsong
				pkcheck()
	door_
		icon_state="doorn"
		density=0
		var/sendx=6
		var/sendy=2
		var/sendz=3
		Enter()
			if(src.density==0)
				if(usr.key)
					if(src.enterdir==0)
						return 1
					else
						if(usr.dir==src.enterdir)
							return 1
		Entered()
			if(usr.key)
				if(src.enterdir!=0)
					if(usr.dir==src.enterdir)
						sleep(5)
						usr.loc=locate(src.sendx,src.sendy,src.sendz)
						usr.client.view=5
						usr.client.eye = usr.client.mob
						if(src.newsong!=0)
							if(usr.song!=src.newsong)
								usr<<sound(null)
								usr<<sound(src.newsong,1,0,1)
								usr.song=src.newsong
				else
					sleep(5)
					usr.loc=locate(src.sendx,src.sendy,src.sendz)
					usr.client.view=5
					usr.client.eye = usr.client.mob
					if(src.newsong!=0)
						if(usr.song!=src.newsong)
							usr<<sound(null)
							usr<<sound(src.newsong,1,0,1)
							usr.song=src.newsong
				pkcheck()
	pit
		icon_state="black"
		layer=OBJ_LAYER-2
		density=0
		var/sendx=5
		var/sendy=5
		var/sendz=3
		var/camcentx=6
		var/camcenty=6
		var/camcentz=3
		Entered()
			sleep(5)
			usr.loc=locate(src.sendx,src.sendy,src.sendz)
			usr.client.view="11x11"
			usr.client.eye = locate(src.camcentx,src.camcenty,src.camcentz)
			if(src.newsong!=0)
				if(usr.song!=src.newsong)
					usr<<sound(null)
					usr<<sound(src.newsong,1,0,1)
					usr.song=src.newsong
	dungeon
		icon_state="dungeon"
		density=1
	roof
		icon_state="roofac"
		density=1
	shelves
		icon_state="shelf"
		density=1
	table
		icon_state="table"
		density=1
		hookable=1
	chair
		layer=TURF_LAYER+1
		icon_state="chair"
		density=0
		Entered()
			if(usr.icon_state!="carry")
				usr.icon_state="sit"
		Exited()
			if(usr.icon_state!="carry")
				usr.icon_state="run"
	bench
		icon_state="bench"
		density=0
		Entered()
			usr.icon_state="sit"
		Exited()
			usr.icon_state="run"
	path
		icon_state="path"
		density=0
	path_
		icon_state="path1"
		density=0
	cliff
		icon_state="cliffr"
		density=1
	stonehouse
		icon_state="stonehouse"
		density=1
	stairs
		icon_state="stairs"
		density=0
	gardenwall
		icon_state="gardenwall"
		density=1
	doorstones
		icon_state="doorstones"
		density=0
	dirt_path
		icon_state="dirtpath"
		density=0
	compass
		icon_state="S"
		density=0
	villagesign
		icon_state="villagesign"
		density=1
		layer=MOB_LAYER+1
		hookable=1
	water
		icon_state="water"
		density=0
		Entered()
			if(usr.key)
				view()<<sound('Splash.wav')
				usr.icon_state="swim"
		Exited()
			if(usr.key)
				usr.icon_state="run"
	shallow_water
		icon_state="shallowwater"
		density=0
		Entered()
			if(usr.key)
				view()<<sound('Splish.wav')
				usr.icon_state="waterwalk"
		Exited()
			if(usr.key)
				usr.icon_state="run"
	bed
		icon_state="bedtop"
		density=1
	bed_
		icon_state="bedbottom"
		density=0
		layer=MOB_LAYER+1
		Entered()
			usr.icon_state="sleep"
		Enter()
			if(usr.dir!=1)
				return 1
			else
				return
		Exit()
			if(usr.dir!=2)
				return 1
			else
				return
		Exited()
			usr.icon_state="run"
//Areas
area/block
	density=1
area/blackout
	icon='turf.dmi'
	icon_state="black"
	opacity=1
	density=1
	layer=TURF_LAYER+1
//LINKS
turf/link_vert
	var/newy=7
	var/newz=6
	layer=5
	Entered()
		sleep(5)
		usr.loc=locate(usr.x,src.newy,src.newz)

turf/link_hor
	var/newx=3
	var/newz=6
	layer=5
	Entered()
		sleep(5)
		usr.loc=locate(src.newx,usr.y,src.newz)
//OBJS
obj
	shrub
		icon='turf.dmi'
		icon_state="shrub"
		density=1
	table
		icon='items.dmi'
		icon_state="table"
		density=1
		hookable=1
	chair
		icon='items.dmi'
		icon_state="chair"
		density=0
		Entered()
			if(usr.icon_state!="carry")
				usr.icon_state="sit"
		Exited()
			if(usr.icon_state!="carry")
				usr.icon_state="run"
	VillageFence
		icon='items.dmi'
		icon_state="invis"
		density=0
		dir=4
	carrypot
		icon='items.dmi'
		icon_state="carrypot"
		layer=MOB_LAYER+2
		density=1
		Bump()
			src.density=1
			view()<<('crash.wav')
			flick("break",src)
			sleep(8)
			del src
	carrybush
		icon='items.dmi'
		icon_state="carrybush"
		layer=MOB_LAYER+2
		density=1
		Bump()
			src.density=1
			view()<<('bush.wav')
			flick("leaves",src)
			sleep(10)
			del src
obj
	Gate
		icon='turf.dmi'
		icon_state="gate"
		density=1
		layer=MOB_LAYER+5
obj
	WaterFall
		icon='turf.dmi'
		icon_state="waterfall"
		density=0
obj
	Castle
		icon='turf.dmi'
		icon_state="castle2"
		dir=9
		density=1

obj/magic_bridge
	icon='turf.dmi'
	icon_state="stairs"
	density=1
	New()
		spawn(50)
		del src
obj/Gate_Controls
	icon='turf.dmi'
	icon_state="gateopen"
	density=1
obj/Guard_Hire
	icon='turf.dmi'
	icon_state="guardhire"
	density=1
obj/Flag
	icon='turf.dmi'
	icon_state="flag"
	density=1
obj/jump
	icon='turf.dmi'
	icon_state="invis"
	density=1
	layer=TURF_LAYER-1
mob/hook
	icon='items.dmi'
	icon_state="hook"
	layer=MOB_LAYER+6
	density=1
	Bump(var/obj/O)
		if(O.hookable==1)
			for(var/mob/M in world)
				if(M.key==src.owner)
					M.loc=src.loc
					del src
		else
			del src
obj/fairy
	icon='enemy.dmi'
	icon_state="fairy"
	density=1
	New()
		wander()
	proc/wander()
		set background=1
		while(src)
			walk_rand(src,rand(5,30))
			sleep(5)
obj/Rupee_
	icon='items.dmi'
	icon_state="getrupee"
	density=1
obj/Rupee5_
	icon='items.dmi'
	icon_state="get5rupee"
	density=1
obj/Rupee20_
	icon='items.dmi'
	icon_state="get20rupee"
	density=1
obj/Rupee50_
	icon='items.dmi'
	icon_state="get50rupee"
	density=1
obj/Rupee100_
	icon='items.dmi'
	icon_state="get100rupee"
	density=1
obj/Heart_
	icon='items.dmi'
	icon_state="getheart"
	density=1
obj/Bomb_
	icon='items.dmi'
	icon_state="getbomb"
	density=1
obj/Arrow_
	icon='items.dmi'
	icon_state="getarrow"
	density=1
obj/Bomb
	icon='enemy.dmi'
	icon_state="bomb"
	density=1
obj/mushroom
	icon='items.dmi'
	icon_state="mushroom"
	density=1
obj/Boomerang
	icon='enemy.dmi'
	icon_state="boomerang"
	density=1
obj/Arrow
	icon='enemy.dmi'
	icon_state="arrow"
	density=1
	Bump(var/mob/M)
		if(M.name=="target")
			view()<<sound('arrowhit.wav')
			var/obj/A=new/obj/magic_bridge
			var/obj/B=new/obj/magic_bridge
			var/obj/C=new/obj/magic_bridge
			A.loc=locate(M.x-1,M.y+1,M.z)
			B.loc=locate(M.x-1,M.y,M.z)
			C.loc=locate(M.x-1,M.y-1,M.z)
			del src
		if(M.NPC==0)
			if(M.pkable==1)
				view()<<sound('arrowhit.wav')
				view()<<sound('oof.wav')
				if(M.icon_state=="epona")
					flick("eponadamage",M)
				else
					flick("damage",M)
				M.hearts-=1
				step_away(M,usr,2)
				heartrespawn(M)
				deathcheck(M)
				del src
				sleep(10)
				del src
		if(M.NPC==1)
			view()<<sound('arrowhit.wav')
			M.icon_state=copytext(M.name,1,0)+"damage"
			M.hearts-=1
			step_away(M,usr,2)
			deathcheck(M)
			del src
			sleep(10)
			M.icon_state=M.name
			del src
		if(M.NPC==2)
			view()<<sound('arrowhit.wav')
			del src
		view()<<sound('arrowhit.wav')
		del src
obj/Master_Sword
	layer=MOB_LAYER+99
	icon='items.dmi'
	icon_state="mastersword1"
	density=1
obj/Fathers_Sword
	layer=MOB_LAYER+99
	icon='items.dmi'
	icon_state="fatherssword"
	density=1
obj/flowers
	icon='turf.dmi'
	icon_state="flowers"
	density=0
obj/explosion
	icon='enemy.dmi'
	icon_state="explosion"
obj/prison
	icon='turf.dmi'
	icon_state="prison"
	density=1
obj/lock
	icon='turf.dmi'
	icon_state="locks"
	density=1
obj/target
	icon='items.dmi'
	icon_state="target"
	density=1
obj/statue
	layer=MOB_LAYER+5
	icon='turf.dmi'
	icon_state="statue"
	density=1
obj/sign
	info="Home Sweet Home"
	icon='turf.dmi'
	icon_state="sign"
	hookable=1
	density=1
obj/Castle_Sign
	icon='turf.dmi'
	icon_state="sign"
	hookable=1
	density=1
obj/daily_news
	info=0
	icon='turf.dmi'
	icon_state="sign"
	density=1
obj/Well
	info="Cant see the bottom"
	icon='turf.dmi'
	icon_state="extras"
	density=1
obj/Assistant
	info="Press A to buy an item"
	icon='enemy.dmi'
	icon_state="assistant"
	density=1
obj/Witch
	info="If you bring a mushroom I can make you some Magic Powder"
	icon='enemy.dmi'
	icon_state="witch"
	density=1
obj/Net_Kid
	icon='enemy.dmi'
	icon_state="netkid"
	density=1
obj/trough
	info="A feeding trough for animals"
	icon='items.dmi'
	icon_state="trough"
	density=1
obj/mailbox
	info="No mail today"
	icon='items.dmi'
	icon_state="mailbox"
	density=1
	hookable=1
obj/horse
	ridable=1
	icon='epona.dmi'
	icon_state="alone"
	dir=8
	density=1
obj/big_rock
	icon='items.dmi'
	icon_state="bigrock"
	density=1
	liftable=1
obj/rock
	icon='items.dmi'
	icon_state="rock"
	density=1
	liftable=1
obj/tree
	icon='items.dmi'
	icon_state="treebl"
	density=1
	hookable=1
	layer=MOB_LAYER+1
obj/bush
	icon='items.dmi'
	icon_state="bush"
	density=1
	liftable=1
obj/pot
	icon='items.dmi'
	icon_state="pot"
	density=1
	liftable=1
obj/bridge
	icon='turf.dmi'
	icon_state="bridge"
	density=1
obj/chest
	contained="bottle"
	icon='items.dmi'
	icon_state="chest"
	density=1
	hookable=1
obj/bigchest
	icon='items.dmi'
	icon_state="bigchest"
	density=1
	hookable=1
obj/fence
	icon='items.dmi'
	icon_state="fence"
	density=1
	hookable=1
obj/title
	icon='title.dmi'
	icon_state="1"
	density=1
	layer=MOB_LAYER+1
obj/menu
	icon='menu.dmi'
	icon_state="1"
	layer=MOB_LAYER-1
obj/crystal
	icon='items.dmi'
	icon_state="crystal"
obj/nullitem
	icon='items.dmi'
	icon_state=""
obj/Login
	icon='title.dmi'
	icon_state="login"
	density=1
	layer=MOB_LAYER+1
	Click()
		alert(usr,"Please note that the information that you are about to input can be changed at any time during gameplay","Helpful Hint","Ok")
		usr.name=input(usr,"Select a name for your character","Name","[usr.key]")
		usr.description=input(usr,"Input a description for your character","Character Description","[usr.description]")
		switch(alert(usr,"Choose your characters appearance","Appearance","Link 	 Male","Zelda 	 Female"))
			if("Link 	 Male")
				switch(input("Choose your characters color","Color")in list("Custom"))
					if("Custom")
						customcolor()
			if("Zelda 	 Female")
				usr.icon='zelda.dmi'
				customcolorzelda()
		usr.loc=locate(6,7,3)
		usr.client.view="11x11"
		usr.pview=usr.client.view
		usr.client.eye = locate(6,6,3)
		usr.peye=usr.client.eye
		usr<<"<font color = darkgreen>Welcome, [usr.name], to the land of Hyrule"
		usr<<sound(null)
		usr<<sound('world.mid',1,0,1)
		heartcheck()
		usr.menuable=0
		usr.movable=0
		alert(usr,"The enter key will bring up the save menu","Helpful Hint","Ok")
		alert(usr,"Dont forget to save your character","Helpful Hint","Start")
obj/Continue
	icon='menu.dmi'
	icon_state="continue"
	density=1
	layer=MOB_LAYER+1
	Click()
		continuegame()
obj/savemenu
	icon='menu.dmi'
	icon_state = "23"
	layer=MOB_LAYER-2
obj/savequit
	icon='menu.dmi'
	icon_state = "savequit"
	layer=MOB_LAYER-1
	Click()
		if(usr.lastz==3)
			switch(alert("Save and Logout?","Save/Quit Check","Yes","No"))
				if("Yes")
					exitsave()
					save()
					world<<"<b><i><font color = darkgreen>[usr.name] has logged out"
					del usr
		else
			usr<<"You must be in a building to save"
obj/quit
	icon='menu.dmi'
	icon_state = "quit"
	layer=MOB_LAYER-1
	Click()
		world<<"<b><i><font color = darkgreen>[usr.name] has logged out"
		del usr
obj/saveplay
	icon='menu.dmi'
	icon_state = "saveplay"
	layer=MOB_LAYER-1
	Click()
		if(usr.lastz==3)
			exitsave()
			save()
		else
			usr<<"You must be in a building to save"
obj/loadgame
	icon='menu.dmi'
	icon_state = "load"
	layer=MOB_LAYER-1
	Click()
		exitsave()
		load()
		heartcheck()
		usr.menuable=0
		usr.movable=0
		if(usr.customcolor==1)
			var/clothesover = 'clothes.dmi'
			clothesover += rgb(usr.rclothes,usr.gclothes,usr.bclothes)
			usr.overlays += clothesover
		if(usr.customcolor==2)
			var/clothesover = 'dress.dmi'
			clothesover += rgb(usr.rclothes,usr.gclothes,usr.bclothes)
			usr.overlays += clothesover
		usr<<"game loaded"
obj/play
	icon='menu.dmi'
	icon_state = "play"
	layer=MOB_LAYER-1
	Click()
		switch(alert("Continue without saving?","To Game","Yes","No"))
			if("Yes")
				exitsave()
obj/totitle
	icon='menu.dmi'
	icon_state = "play"
	layer=MOB_LAYER-1
	Click()
		switch(alert("Any unsaved data will be lost!","WARNING!!!","Continue To Title","Cancel"))
			if("Continue To Title")
				exitsave()
				for(var/obj/hud/menus/S in usr.client.screen)
					del(S)
				usr.menuable=1
				usr.NPC=0
				usr.pkable=0
				usr.loc=locate(6,7,1)
				usr.client.view="10x9"
				usr.client.eye = locate(6,6,1)
				usr.icon='link.dmi'
				usr.icon_state="run"
				usr<<sound(null)
				usr<<sound('intro.mid',0,0,1)
//SHOP ITEMS
obj/BuyKey
	icon='items.dmi'
	icon_state = "buykey"
	density=1
obj/BuyBomb
	icon='items.dmi'
	icon_state = "buybomb"
	density=1
obj/BuyArrow
	icon='items.dmi'
	icon_state = "buyarrow"
	density=1
//ITEMS
obj/flute
	icon='items.dmi'
	icon_state="flute"
	density=0
obj/bottle
	icon='items.dmi'
	icon_state="bottle"
	density=0
obj/bombbag
	icon='items.dmi'
	icon_state="bag"
	density=0
obj/boomerangy
	icon='enemy.dmi'
	icon_state="boomerang"
	density=1
obj/bow
	icon='items.dmi'
	icon_state="bow"
	density=0
obj/magicpowder
	icon='items.dmi'
	icon_state="magicpowder"
	density=0
obj/hookshot
	icon='items.dmi'
	icon_state="hookshot"
	density=0
obj/zoramask
	icon='masks.dmi'
	icon_state="zoramask"
	density=0
obj/shovel
	icon='items.dmi'
	icon_state="shovel"
	density=0
obj/torch
	icon='items.dmi'
	icon_state="torch"
	density=0
obj/net
	icon='items.dmi'
	icon_state="net"
	density=0
obj/shield1
	icon='items.dmi'
	icon_state="shield1"
	density=0
obj/greenmail
	icon='items.dmi'
	icon_state="greenmail"
	density=0
obj/bountycard
	icon='items.dmi'
	icon_state="bountycard1"
	density=0

var/const/help = {"
<html>
<head><title>Game Manual</title></head><body>
<body bgcolor="lightgreen" text="green">
<center><B><H1>The Legend of Zelda:<br>Online<br>Help Page</H1></B><p>
</center><H2>
<B>Key Commands:</B><br>
<h3><center>
To use these-<br>
Either turn macros on<br>
or hold alt when you press the key</center>
Arrow Keys: Movement<br>
A: Check<br>
F: Attack<br>
D: Dash<br>
S: Use Item<br>
J: Jump<br>
T: Lift/Throw<br>
E: RolePlay<br>
V: View Say<br>
G: GM Say<br>
H: View Help<br>
J: View News<br>
F1-F5: Drop Rupees<br>
Space: World Say<br>
Esc/Q: Item Menu<br>
Enter: Save Menu<br>
W: Player List<br>
<p><h2>
<B>Text Commands:</B><br><h3>
<center>
To use these-<br>
Turn macros and say off<br>
or delete (macro)/Say' out of the text box</center>
Setnick: Changes your name<br>
Setdesc: Changes description<br>
Setcolor: Changes your color<br>
Setchar: Changes your character<br>
Credits: View Credits<br>
Forums: Visit Forums<br>
Stop Music: Turn Music Off<br>
Toggle PK: Toggle PK<br>
<p>
~If you click on a player it will display their Stats~
</body></html>"}
mob/Stat()
	statpanel("Keys")
	stat("Arrow Keys:","Movement")
	stat("H:","Show Help")
	stat("A:","Check/Talk")
	stat("S:","Use Item")
	stat("D:","Dash")
	stat("F:","Attack")
	stat("J:","Jump")
	stat("T:","Lift/Throw")
	stat("E:","RolePlay")
	stat("V:","View Say")
	stat("G:","GM Say")
	stat("N:","View News")
	stat("W:","Player List")
	stat("F1-F5:","Drop Rupees")
	stat("Esc/Q:","Item Menu")
	stat("Enter:","Save Menu")
	stat("Space:","World Say")
client.Move()
	if(mob.movable==0)
		return..()
	else
		return
//ENEMIES
mob
	player
		icon='link.dmi'
		icon_state="run"
mob
	icon='enemy.dmi'
	NPC=1
	pkable=1
	Guard
		icon_state="Guard"
		hearts=3
		maxhearts=3
		sword=1/2
		New()
			. = ..()
			spawn()
				Wander()
		proc/Wander(var/mob/player/M)
			while(src)
				if(M in oview(5))
					if(M.NPC==0)
						step_towards(src,M)
					for(M in oview(1))
						break
					for(M in oview(2))
						break
					for(M in oview(3))
						break
					for(M in oview(4))
						break
				else
					sleep(5)
					for(M in oview(5))
						break
				sleep(5)
			spawn(5)
				Wander()
		Bump(mob/M)
			if(M.NPC == 0)
				Fight(M)
			else
				return
		proc/Fight()
			for(var/mob/M in get_step(usr,usr.dir))
				if(M.NPC==0)
					if(M.icon_state=="damage")
						sleep(1)
					else
						view()<<sound('oof.wav')
						M.picon_state=M.icon_state
						if(M.icon_state=="epona")
							flick("eponadamage",M)
						else
							flick("damage",M)
						M.hearts-=usr.sword
						heartrespawn(M)
						deathcheck(M)
						sleep(10)
						step_away(src,M,2)
mob
	icon='enemy.dmi'
	NPC=1
	pkable=1
	Dagger
		icon_state="Dagger"
		hearts=2
		maxhearts=2
		sword=1/4
		New()
			. = ..()
			spawn()
				Wander()
		proc/Wander(var/mob/player/M)
			while(src)
				if(M in oview(5))
					if(M.NPC==0)
						step_towards(src,M)
					for(M in oview(1))
						break
					for(M in oview(2))
						break
					for(M in oview(3))
						break
					for(M in oview(4))
						break
				else
					sleep(5)
					for(M in oview(5))
						break
				sleep(5)
			spawn(5)
				Wander()
		Bump(mob/M)
			if(M.NPC == 0)
				Fight(M)
			else
				return
		proc/Fight()
			for(var/mob/M in get_step(usr,usr.dir))
				if(M.NPC==0)
					if(M.icon_state=="damage")
						sleep(1)
					else
						view()<<sound('oof.wav')
						M.picon_state=M.icon_state
						if(M.icon_state=="epona")
							flick("eponadamage",M)
						else
							flick("damage",M)
						M.hearts-=usr.sword
						heartrespawn(M)
						deathcheck(M)
						sleep(10)
						step_away(src,M,2)
mob
	icon='enemy.dmi'
	NPC=1
	pkable=1
	knightboss
		icon_state="knightboss"
		name="knightboss"
		hearts=10
		maxhearts=10
		sword=1/2
		New()
			. = ..()
			spawn()
				Wander()
		proc/Wander(var/mob/player/M)
			while(src)
				if(M in oview(5))
					step_rand(src)
					for(M in oview(1))
						var/obj/B=new/obj/Bomb
						B.loc=src.loc
						sleep(5)
						B.icon_state="bomb1"
						sleep(5)
						view()<<sound('explode.wav')
						B.icon_state="explosion"
						for(M in oview(B,1))
							if(M.NPC==0)
								view()<<sound('oof.wav')
								if(M.icon_state=="epona")
									flick("eponadamage",M)
								else
									flick("damage",M)
								step_away(M,B,2)
								M.hearts-=1
								heartrespawn(M)
								deathcheck(M)
								sleep(5)
								del B
						sleep(5)
						del B
						break
					for(M in oview(2))
						break
					for(M in oview(3))
						break
					for(M in oview(4))
						break
				else
					sleep(1)
					for(M in oview(5))
						break
				sleep(4)
			spawn(2)
				Wander()
		Bump(mob/M)
			if(M.NPC == 0)
				Fight(M)
			else
				return
		proc/Fight()
			for(var/mob/player/M in get_step(usr,usr.dir))
				if(M.NPC==0)
					if(M.icon_state=="damage")
						sleep(1)
					else
						M.picon_state=M.icon_state
						if(M.icon_state=="epona")
							flick("eponadamage",M)
						else
							flick("damage",M)
						M.hearts-=usr.sword
						heartrespawn(M)
						deathcheck(M)
						step_away(usr,M,2)
						sleep(10)



mob/Chicken
	icon='chicken.dmi'
	icon_state="Chicken"
	NPC=1
	hearts=9
	maxhearts=9
	New()
		wander()
	proc/wander()
		set background=1
		while(src)
			walk_rand(src,rand(5,30))
			sleep(5)
obj/pitcover
	icon='turf.dmi'
	icon_state="crackerfloor"
	density=1
	layer=OBJ_LAYER-1
mob/Cow
	icon='enemy.dmi'
	icon_state="Cow"
	NPC=1
	hearts=9
	maxhearts=9
	New()
		wander()
	proc/wander()
		set background=1
		while(src)
			walk_rand(src,rand(5,30))
			sleep(5)
mob/Click()
	if(src.NPC==0)
		usr<<browse({"
			<html><title>[src.key]'s Profile</title><body bgcolor="green" text="darkgreen">
			<B><center>
			[src.name] {[src.guild]}
			<TABLE BORDER=1 CELLSPACING=1 CELLPADDING=1>
			<TR>
			<td align="center"><b>Hearts: [src.hearts]/[src.maxhearts]</TD>
			<td align="center"><b>Sword: [src.sword]</TD>
			<td align="center"><b>Shield: [src.shield]</TD>
			</TR>
			</table><br>
			<TABLE BORDER=1 CELLSPACING=1 CELLPADDING=1>
			<tr>
			<td align="center"><b>Sex:[src.gender]</TD>
			<td align="center"><b>Kills:[src.kills]</TD></tr>
			<tr>
			<td align="center"><b>Bounty:[src.bounty]</TD>
			<td align="center"><b>Deaths:[src.deaths]</TD>
			</tr>
			</table><br>
			<TABLE BORDER=1 CELLSPACING=1 CELLPADDING=1>
			<TR>
			<td align="center"><b>Rupees: [src.rupees]</TD>
			<td align="center"><b>Bombs: [src.bombs]</TD>
			<td align="center"><b>Arrows: [src.arrows]</TD>
			</TR>
			</table><br>
			<TABLE BORDER=1 CELLSPACING=1 CELLPADDING=1>
			<tr>
			<td align="center"><b>Description:</TD>
			</tr>
			<tr>
			<td align="center"><b>[src.description]</TD>
			</tr>
			</table>
			"},"window=Player Profile;file=Player Profile;display=1;clear=0;size=300x300;border=0;can_close=1;can_resize=1;can_minimize=1;titlebar=1")