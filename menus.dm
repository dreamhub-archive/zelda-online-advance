//HUDS-save menu
obj/hud/menus
	layer = FLY_LAYER
	menu
		icon = 'menu.dmi'
		Rain
			icon_state = "rain"
			New(client/C)
				screen_loc = "[usr.rainx],[usr.rainy]"
				C.screen+=src
		Night
			icon_state = "night"
			New(client/C)
				screen_loc = "[usr.rainx],[usr.rainy]"
				C.screen+=src
		Selected_Item
			icon_state = "selected"
			Click()
				usr<<"Press the S button to use this item"
			New(client/C)
				screen_loc = "2,10"
				C.screen+=src
		MP_Bar
			icon_state = "mp1"
			Click()
				usr<<"How much MP you have left"
			New(client/C)
				screen_loc = "1,10"
				C.screen+=src
		MP_Bar_
			icon_state = "mp2"
			Click()
				usr<<"How much MP you have left"
			New(client/C)
				screen_loc = "1,9"
				C.screen+=src
		Rupees
			icon_state = "rupee"
			Click()
				usr<<"How many Rupees you have"
			New(client/C)
				screen_loc = "5,10"
				C.screen+=src
		Bombs
			icon_state = "bomb"
			Click()
				usr<<"How many Bombs you have"
			New(client/C)
				screen_loc = "3,10"
				C.screen+=src
		Arrows
			icon_state = "arrow"
			Click()
				usr<<"How many Arrows you have"
			New(client/C)
				screen_loc = "4,10"
				C.screen+=src
		Life
			icon_state = "life"
			Click()
				usr<<"How many Hearts you have left"
			New(client/C)
				screen_loc = "7,10"
				C.screen+=src
		Life_
			icon_state = "life1"
			Click()
				usr<<"How many Hearts you have left"
			New(client/C)
				screen_loc = "8,10"
				C.screen+=src
		Bottle
			icon_state = "bottle"
			Click()
				usr.selecteditem="Bottle"
				menuexit()
			New(client/C)
				screen_loc = "10,10"
				C.screen+=src
		Milk_Bottle
			icon_state = "milk"
			Click()
				usr.selecteditem="Bottle"
				menuexit()
			New(client/C)
				screen_loc = "10,10"
				C.screen+=src
		Water_Bottle
			icon_state = "bottledwater"
			Click()
				usr.selecteditem="Bottle"
				menuexit()
			New(client/C)
				screen_loc = "10,10"
				C.screen+=src
		Fairy_Bottle
			icon_state = "bottledfairy"
			Click()
				usr.selecteditem="Bottle"
				menuexit()
			New(client/C)
				screen_loc = "10,10"
				C.screen+=src
		Menu_Bomb
			icon_state = "bombbag"
			Click()
				usr.selecteditem="Bomb"
				menuexit()
			New(client/C)
				screen_loc = "2,10"
				C.screen+=src
		Menu_Bountycard
			icon_state = "bountycard"
			Click()
				switch(alert(usr,"Bounty Options","Bounty Card","Bounty Points","View Bounties","Cancel"))
					if("Bounty Points")
						alert(usr,"You currently have [usr.BP] Bounty Points","Bounty Points","OK")
					if("View Bounties")
						usr<<"<b>Top 5 Bounties:"
						usr<<"[bountyname1]-[bounty1] Rupees"
						usr<<"[bountyname2]-[bounty2] Rupees"
						usr<<"[bountyname3]-[bounty3] Rupees"
						usr<<"[bountyname4]-[bounty4] Rupees"
						usr<<"[bountyname5]-[bounty5] Rupees"
			New(client/C)
				screen_loc = "10,2"
				C.screen+=src
		Menu_Zoramask
			icon='masks.dmi'
			icon_state = "zoramask"
			layer=6
			Click()
				usr.selecteditem="Zoramask"
				menuexit()
			New(client/C)
				screen_loc = "2,3"
				C.screen+=src
		Menu_Bow
			icon_state = "bow"
			Click()
				usr.selecteditem="Bow"
				menuexit()
			New(client/C)
				screen_loc = "3,10"
				C.screen+=src
		Menu_Boomerang
			icon_state = "boomerang"
			Click()
				usr.selecteditem="Boomerang"
				menuexit()
			New(client/C)
				screen_loc = "4,10"
				C.screen+=src
		Menu_Flute
			icon_state = "flute"
			Click()
				usr.selecteditem="Flute"
				menuexit()
			New(client/C)
				screen_loc = "5,10"
				C.screen+=src
		Menu_Mushroom
			icon_state = "mushroom"
			Click()
				usr.selecteditem="Mushroom"
				menuexit()
			New(client/C)
				screen_loc = "9,10"
				C.screen+=src
		Menu_Hookshot
			icon_state = "hookshot"
			Click()
				usr.selecteditem="Hookshot"
				menuexit()
			New(client/C)
				screen_loc = "2,9"
				C.screen+=src
		Menu_Shovel
			icon_state = "shovel"
			Click()
				usr.selecteditem="Shovel"
				menuexit()
			New(client/C)
				screen_loc = "3,9"
				C.screen+=src
		Menu_Shield1
			icon_state = "shield1"
			Click()
				usr.selecteditem="Shield1"
				menuexit()
			New(client/C)
				screen_loc = "8,2"
				C.screen+=src
		Menu_Net
			icon_state = "net"
			Click()
				usr.selecteditem="Net"
				menuexit()
			New(client/C)
				screen_loc = "4,9"
				C.screen+=src
		Menu_Magicpowder
			icon_state = "magicpowder"
			Click()
				usr.selecteditem="Magicpowder"
				menuexit()
			New(client/C)
				screen_loc = "5,9"
				C.screen+=src
		Menu_Torch
			icon_state = "torch"
			Click()
				usr.selecteditem="Torch"
				menuexit()
			New(client/C)
				screen_loc = "2,7"
				C.screen+=src
		Green_Mail
			icon_state = "greenmail"
			Click()
				usr<<"Green Mail from the elves"
			New(client/C)
				screen_loc = "10,3"
				C.screen+=src
		Keys
			icon_state = "key"
			Click()
				usr<<"Small keys for locked doors"
			New(client/C)
				screen_loc = "9,5"
				C.screen+=src
		Master_Keys
			icon_state = "masterkey"
			Click()
				usr<<"Keys for unlocking boss chambers"
			New(client/C)
				screen_loc = "10,5"
				C.screen+=src
		Master_Sword
			icon_state = "mastersword"
			Click()
				usr<<"The Master Sword"
			New(client/C)
				screen_loc = "9,2"
				C.screen+=src
		Fathers_Sword
			icon_state = "fatherssword"
			Click()
				usr<<"Your Father's Sword"
			New(client/C)
				screen_loc = "9,2"
				C.screen+=src
		Selected_Bottle
			icon='items.dmi'
			icon_state = "bottle"
			New(client/C)
				screen_loc = "2,10"
				C.screen+=src
		Milk
			icon='items.dmi'
			icon_state = "milk"
			New(client/C)
				screen_loc = "2,10"
				C.screen+=src
		Water
			icon='items.dmi'
			icon_state = "bottledwater"
			New(client/C)
				screen_loc = "2,10"
				C.screen+=src
		Fairy
			icon='items.dmi'
			icon_state = "bottledfairy"
			New(client/C)
				screen_loc = "2,10"
				C.screen+=src
		Selected_Bomb
			icon='items.dmi'
			icon_state = "selectedbomb"
			New(client/C)
				screen_loc = "2,10"
				C.screen+=src
		Selected_Zoramask
			icon='masks.dmi'
			icon_state = "selectedzoramask"
			New(client/C)
				screen_loc = "2,10"
				C.screen+=src
		Selected_Bow
			icon='items.dmi'
			icon_state = "selectedbow"
			New(client/C)
				screen_loc = "2,10"
				C.screen+=src
		Selected_Boomerang
			icon='items.dmi'
			icon_state = "selectedboomerang"
			New(client/C)
				screen_loc = "2,10"
				C.screen+=src
		Selected_Flute
			icon='items.dmi'
			icon_state = "selectedflute"
			New(client/C)
				screen_loc = "2,10"
				C.screen+=src
		Selected_Hookshot
			icon='items.dmi'
			icon_state = "selectedhookshot"
			New(client/C)
				screen_loc = "2,10"
				C.screen+=src
		Selected_Shovel
			icon='items.dmi'
			icon_state = "selectedshovel"
			New(client/C)
				screen_loc = "2,10"
				C.screen+=src
		Selected_Magicpowder
			icon='items.dmi'
			icon_state = "selectedmagicpowder"
			New(client/C)
				screen_loc = "2,10"
				C.screen+=src
		Selected_Torch
			icon='items.dmi'
			icon_state = "selectedtorch"
			New(client/C)
				screen_loc = "2,10"
				C.screen+=src
		Selected_Net
			icon='items.dmi'
			icon_state = "selectednet"
			New(client/C)
				screen_loc = "2,10"
				C.screen+=src
		Selected_Shield1
			icon='items.dmi'
			icon_state = "selectedshield1"
			New(client/C)
				screen_loc = "2,10"
				C.screen+=src
		Selected_Mushroom
			icon='items.dmi'
			icon_state = "selectedmushroom"
			New(client/C)
				screen_loc = "2,10"
				C.screen+=src
		songs/song1
			icon_state = "song1"
			Click()
				switch(alert(usr,"Play the Sonata of Start House?","","Yes","No"))
					if("Yes")
						usr<<sound('flute.mid')
						sleep(130)
						usr.loc=locate(6,6,3)
						usr.client.view="11x11"
						usr.client.eye = locate(6,6,3)
						usr.icon_state="run"
						usr.movable=0
						usr<<sound('world.mid')
						usr.song='world.mid'
						usr.songclear()
			New(client/C)
				screen_loc = "1,1"
				C.screen+=src
		songs/song2
			icon_state = "song2"
			Click()
				switch(alert(usr,"Play Eponas Song?","","Yes","No"))
					if("Yes")
						usr<<sound('flute.mid')
						sleep(130)
						usr.icon_state="run"
						usr.movable=0
						usr<<sound(usr.song)
						var/obj/H=new/obj/horse
						H.dir=usr.dir
						H.loc=locate(usr.x,usr.y,usr.z)
						H.name="horse_"
						sleep(150)
						del H
						usr.songclear()
			New(client/C)
				screen_loc = "2,1"
				C.screen+=src
obj/hud
	menus
		rupeecount
			icon = 'numbers.dmi'
			screen_loc = "5,10"
			pixel_y = 16
			var/position = 0
			New(client/C,num_position)
				position = num_position
				screen_loc = "5:[(position-1)*8],10"
				C.screen+=src
obj/text
	characters
		icon = 'alphabet.dmi'
		pixel_y = 24
		var/position = 0
		New(client/C,num_position)
			position = num_position
			screen_loc = "5:[(position-1)*8],10"
			C.screen+=src
obj/hud
	menus
		bombcount
			icon = 'numbers.dmi'
			screen_loc = "3,10"
			pixel_y = 16
			var/position = 0
			New(client/C,num_position)
				position = num_position
				screen_loc = "3:[(position-1)*8],10"
				C.screen+=src
obj/hud
	menus
		arrowcount
			icon = 'numbers.dmi'
			screen_loc = "4,10"
			pixel_y = 16
			var/position = 0
			New(client/C,num_position)
				position = num_position
				screen_loc = "4:[(position-1)*8],10"
				C.screen+=src
obj/hud
	menus
		keycount
			layer = FLY_LAYER+1
			icon = 'numbers.dmi'
			screen_loc = "9,5"
			pixel_y = 16
			var/position = 0
			New(client/C,num_position)
				position = num_position
				screen_loc = "9:[(position-1)*8],5"
				C.screen+=src
		masterkeycount
			layer = FLY_LAYER+1
			icon = 'numbers.dmi'
			screen_loc = "10,5"
			pixel_y = 16
			var/position = 0
			New(client/C,num_position)
				position = num_position
				screen_loc = "10:[(position-1)*8],5"
				C.screen+=src

mob/verb/Clear()
	set hidden=1
	for(var/obj/hud/menus/S in usr.client.screen)
		del(S)
proc/customcolor()
	usr.icon='link.dmi'
	alert("This will set the color of your clothes, all 0s will be black and all 255s will be white")
	var/clothesred = input("How much red do you want to put into your clothes?","Red","[usr.rclothes]") as num
	var/clothesgreen = input("How much green do you want to put into your clothes?","Green","[usr.gclothes]") as num
	var/clothesblue = input("How much blue do you want to put into your clothes?","Blue","[usr.bclothes]") as num
	var/clothesover = 'clothes.dmi'
	clothesover += rgb(clothesred,clothesgreen,clothesblue)
	usr.rclothes = clothesred
	usr.gclothes = clothesgreen
	usr.bclothes = clothesblue
	usr.overlays += clothesover
	usr.customcolor=1
proc/customcolorzelda()
	usr.icon='zelda.dmi'
	alert("This will set the color of your dress, all 0s will be black and all 255s will be white")
	var/clothesred = input("How much red do you want to put into your dress?","Red","[usr.rclothes]") as num
	var/clothesgreen = input("How much green do you want to put into your dress?","Green","[usr.gclothes]") as num
	var/clothesblue = input("How much blue do you want to put into your dress?","Blue","[usr.bclothes]") as num
	var/clothesover = 'dress.dmi'
	clothesover += rgb(clothesred,clothesgreen,clothesblue)
	usr.rclothes = clothesred
	usr.gclothes = clothesgreen
	usr.bclothes = clothesblue
	usr.overlays += clothesover
	usr.customcolor=2
proc/statadd()
	new/obj/hud/menus/menu/Selected_Item(usr.client)
	new/obj/hud/menus/menu/MP_Bar(usr.client)
	new/obj/hud/menus/menu/MP_Bar_(usr.client)
	new/obj/hud/menus/menu/Rupees(usr.client)
	new/obj/hud/menus/menu/Bombs(usr.client)
	new/obj/hud/menus/menu/Arrows(usr.client)
	new/obj/hud/menus/menu/Life(usr.client)
	new/obj/hud/menus/menu/Life_(usr.client)
	var/rupeespot = 1
	while(rupeespot<=15)
		new/obj/hud/menus/rupeecount(usr.client,rupeespot)
		rupeespot ++
		usr.rupeecounter()
	if(usr.selecteditem=="Bottle")
		new/obj/hud/menus/menu/Selected_Bottle(usr.client)
		if(usr.bottled=="Milk")
			new/obj/hud/menus/menu/Milk(usr.client)
		if(usr.bottled=="Water")
			new/obj/hud/menus/menu/Water(usr.client)
		if(usr.bottled=="Fairy")
			new/obj/hud/menus/menu/Fairy(usr.client)
	if(usr.selecteditem=="Bomb")
		new/obj/hud/menus/menu/Selected_Bomb(usr.client)
	if(usr.selecteditem=="Bow")
		new/obj/hud/menus/menu/Selected_Bow(usr.client)
	if(usr.selecteditem=="Boomerang")
		new/obj/hud/menus/menu/Selected_Boomerang(usr.client)
	if(usr.selecteditem=="Flute")
		new/obj/hud/menus/menu/Selected_Flute(usr.client)
	if(usr.selecteditem=="Hookshot")
		new/obj/hud/menus/menu/Selected_Hookshot(usr.client)
	if(usr.selecteditem=="Shovel")
		new/obj/hud/menus/menu/Selected_Shovel(usr.client)
	if(usr.selecteditem=="Magicpowder")
		new/obj/hud/menus/menu/Selected_Magicpowder(usr.client)
	if(usr.selecteditem=="Torch")
		new/obj/hud/menus/menu/Selected_Torch(usr.client)
	if(usr.selecteditem=="Net")
		new/obj/hud/menus/menu/Selected_Net(usr.client)
	if(usr.selecteditem=="Shield1")
		new/obj/hud/menus/menu/Selected_Shield1(usr.client)
	if(usr.selecteditem=="Mushroom")
		new/obj/hud/menus/menu/Selected_Mushroom(usr.client)
	if(usr.selecteditem=="Zoramask")
		new/obj/hud/menus/menu/Selected_Zoramask(usr.client)
	var/bombspot = 1
	while(bombspot<=15)
		new/obj/hud/menus/bombcount(usr.client,bombspot)
		bombspot ++
		usr.bombcounter()
	var/arrowspot = 1
	while(arrowspot<=15)
		new/obj/hud/menus/arrowcount(usr.client,arrowspot)
		arrowspot ++
		usr.arrowcounter()
proc/itemcheck()
	for(var/obj/O in usr.contents)
		if(O.name=="bottle")
			new/obj/hud/menus/menu/Bottle(usr.client)
			if(usr.bottled=="Milk")
				new/obj/hud/menus/menu/Milk_Bottle(usr.client)
			if(usr.bottled=="Water")
				new/obj/hud/menus/menu/Water_Bottle(usr.client)
			if(usr.bottled=="Fairy")
				new/obj/hud/menus/menu/Fairy_Bottle(usr.client)
		if(O.name=="bombbag")
			new/obj/hud/menus/menu/Menu_Bomb(usr.client)
		if(O.name=="bow")
			new/obj/hud/menus/menu/Menu_Bow(usr.client)
		if(O.name=="greenmail")
			new/obj/hud/menus/menu/Green_Mail(usr.client)
		if(O.name=="boomerangy")
			new/obj/hud/menus/menu/Menu_Boomerang(usr.client)
		if(O.name=="flute")
			new/obj/hud/menus/menu/Menu_Flute(usr.client)
		if(O.name=="hookshot")
			new/obj/hud/menus/menu/Menu_Hookshot(usr.client)
		if(O.name=="shovel")
			new/obj/hud/menus/menu/Menu_Shovel(usr.client)
		if(O.name=="magicpowder")
			new/obj/hud/menus/menu/Menu_Magicpowder(usr.client)
		if(O.name=="torch")
			new/obj/hud/menus/menu/Menu_Torch(usr.client)
		if(O.name=="net")
			new/obj/hud/menus/menu/Menu_Net(usr.client)
		if(O.name=="shield1")
			new/obj/hud/menus/menu/Menu_Shield1(usr.client)
		if(O.name=="mushroom")
			new/obj/hud/menus/menu/Menu_Mushroom(usr.client)
		if(O.name=="zoramask")
			new/obj/hud/menus/menu/Menu_Zoramask(usr.client)
		if(O.name=="bountycard")
			new/obj/hud/menus/menu/Menu_Bountycard(usr.client)
	if(usr.sword==1)
		new/obj/hud/menus/menu/Fathers_Sword(usr.client)
	if(usr.sword==3)
		new/obj/hud/menus/menu/Master_Sword(usr.client)
	new/obj/hud/menus/menu/Keys(usr.client)
	new/obj/hud/menus/menu/Master_Keys(usr.client)
proc/menuexit()
	usr.loc=locate(usr.lastx,usr.lasty,usr.lastz)
	for(var/obj/hud/menus/S in usr.client.screen)
		del(S)
	usr<<sound('Menu Down.wav')
	heartcheck()
	usr.icon=usr.picon
	usr.icon_state=usr.picon_state
	usr.menu=0
	usr.movable=0
	usr.client.view=usr.pview
	usr.client.eye=usr.peye
	usr.menuable=0
proc/continuegame()
	usr.loc=locate(6,7,3)
	usr.client.view="11x11"
	usr.icon_state="run"
	usr.pview=usr.client.view
	usr.client.eye = locate(6,6,3)
	usr.peye=usr.client.eye
	usr.overlays-=/obj/carrypot
	usr.overlays-=/obj/carrybush
	usr<<sound(null)
	usr<<sound('world.mid',1,0,1)
	heartcheck()
	usr.menuable=0
	usr.movable=0
proc/continuegame1()
	usr.loc=locate(usr.lastx,usr.lasty,usr.lastz)
	for(var/obj/hud/menus/S in usr.client.screen)
		del(S)
	heartcheck()
	usr.icon=usr.picon
	usr.icon_state=usr.picon_state
	usr.menu=0
	usr.movable=0
	usr.client.view=usr.pview
	usr.client.eye=usr.peye
	usr.menuable=0
proc/exitsave()
	usr.loc=locate(usr.lastx,usr.lasty,usr.lastz)
	usr.icon=usr.picon
	usr.icon_state=usr.picon_state
	heartcheck()
	usr.save=0
	usr.movable=0
	usr.client.view=usr.pview
	usr.client.eye=usr.peye
	usr.menuable=0
proc/heartcheck()
	for(var/obj/hud/menus/S in usr.client.screen)
		del(S)
	statadd()
	if(usr.hearts>=1/4)
		new/obj/hud/menus/menu/Heartquarter(usr.client)
	if(usr.hearts>=1/2)
		new/obj/hud/menus/menu/Hearthalf(usr.client)
	if(usr.hearts>=3/4)
		new/obj/hud/menus/menu/Heartquarters(usr.client)
	if(usr.hearts>=1)
		new/obj/hud/menus/menu/Heart(usr.client)
	if(usr.hearts>=1.25)
		new/obj/hud/menus/menu/Heart1quarter(usr.client)
	if(usr.hearts>=1.5)
		new/obj/hud/menus/menu/Heart1half(usr.client)
	if(usr.hearts>=1.75)
		new/obj/hud/menus/menu/Heart1quarters(usr.client)
	if(usr.hearts>=2)
		new/obj/hud/menus/menu/Heart1(usr.client)
	if(usr.hearts>=2.25)
		new/obj/hud/menus/menu/Heart2quarter(usr.client)
	if(usr.hearts>=2.5)
		new/obj/hud/menus/menu/Heart2half(usr.client)
	if(usr.hearts>=2.75)
		new/obj/hud/menus/menu/Heart2quarters(usr.client)
	if(usr.hearts>=3)
		new/obj/hud/menus/menu/Heart2(usr.client)
	if(usr.hearts>=3.25)
		new/obj/hud/menus/menu/Heart3quarter(usr.client)
	if(usr.hearts>=3.5)
		new/obj/hud/menus/menu/Heart3half(usr.client)
	if(usr.hearts>=3.75)
		new/obj/hud/menus/menu/Heart3quarters(usr.client)
	if(usr.hearts>=4)
		new/obj/hud/menus/menu/Heart3(usr.client)
	if(usr.hearts>=4.25)
		new/obj/hud/menus/menu/Heart4quarter(usr.client)
	if(usr.hearts>=4.5)
		new/obj/hud/menus/menu/Heart4half(usr.client)
	if(usr.hearts>=4.75)
		new/obj/hud/menus/menu/Heart4quarters(usr.client)
	if(usr.hearts>=5)
		new/obj/hud/menus/menu/Heart4(usr.client)
	if(usr.hearts>=5.25)
		new/obj/hud/menus/menu/Heart5quarter(usr.client)
	if(usr.hearts>=5.5)
		new/obj/hud/menus/menu/Heart5half(usr.client)
	if(usr.hearts>=5.75)
		new/obj/hud/menus/menu/Heart5quarters(usr.client)
	if(usr.hearts>=6)
		new/obj/hud/menus/menu/Heart5(usr.client)

proc/heartrespawn(var/mob/M)
	for(var/obj/hud/menus/menu/Heartquarter/HQ in M.client.screen)
		del(HQ)
	for(var/obj/hud/menus/menu/Hearthalf/HH in M.client.screen)
		del(HH)
	for(var/obj/hud/menus/menu/Heartquarters/HQS in M.client.screen)
		del(HQS)
	for(var/obj/hud/menus/menu/Heart/H in M.client.screen)
		del(H)
	for(var/obj/hud/menus/menu/Heart1quarter/H1Q in M.client.screen)
		del(H1Q)
	for(var/obj/hud/menus/menu/Heart1half/H1H in M.client.screen)
		del(H1H)
	for(var/obj/hud/menus/menu/Heart1quarters/H1QS in M.client.screen)
		del(H1QS)
	for(var/obj/hud/menus/menu/Heart1/H1 in M.client.screen)
		del(H1)
	for(var/obj/hud/menus/menu/Heart2quarter/H2Q in M.client.screen)
		del(H2Q)
	for(var/obj/hud/menus/menu/Heart2half/H2H in M.client.screen)
		del(H2H)
	for(var/obj/hud/menus/menu/Heart2quarters/H2QS in M.client.screen)
		del(H2QS)
	for(var/obj/hud/menus/menu/Heart2/H2 in M.client.screen)
		del(H2)
	for(var/obj/hud/menus/menu/Heart3quarter/H3Q in M.client.screen)
		del(H3Q)
	for(var/obj/hud/menus/menu/Heart3half/H3H in M.client.screen)
		del(H3H)
	for(var/obj/hud/menus/menu/Heart3quarters/H3QS in M.client.screen)
		del(H3QS)
	for(var/obj/hud/menus/menu/Heart3/H3 in M.client.screen)
		del(H3)
	for(var/obj/hud/menus/menu/Heart4quarter/H4Q in M.client.screen)
		del(H4Q)
	for(var/obj/hud/menus/menu/Heart4half/H4H in M.client.screen)
		del(H4H)
	for(var/obj/hud/menus/menu/Heart4quarters/H4QS in M.client.screen)
		del(H4QS)
	for(var/obj/hud/menus/menu/Heart4/H4 in M.client.screen)
		del(H4)
	for(var/obj/hud/menus/menu/Heart5quarter/H5Q in M.client.screen)
		del(H5Q)
	for(var/obj/hud/menus/menu/Heart5half/H5H in M.client.screen)
		del(H5H)
	for(var/obj/hud/menus/menu/Heart5quarters/H5QS in M.client.screen)
		del(H5QS)
	for(var/obj/hud/menus/menu/Heart5/H5 in M.client.screen)
		del(H5)
	if(M.hearts>=1/4)
		new/obj/hud/menus/menu/Heartquarter(M.client)
	if(M.hearts>=1/2)
		new/obj/hud/menus/menu/Hearthalf(M.client)
	if(M.hearts>=3/4)
		new/obj/hud/menus/menu/Heartquarters(M.client)
	if(M.hearts>=1)
		new/obj/hud/menus/menu/Heart(M.client)
	if(M.hearts>=1.25)
		new/obj/hud/menus/menu/Heart1quarter(M.client)
	if(M.hearts>=1.5)
		new/obj/hud/menus/menu/Heart1half(M.client)
	if(M.hearts>=1.75)
		new/obj/hud/menus/menu/Heart1quarters(M.client)
	if(M.hearts>=2)
		new/obj/hud/menus/menu/Heart1(M.client)
	if(M.hearts>=2.25)
		new/obj/hud/menus/menu/Heart2quarter(M.client)
	if(M.hearts>=2.5)
		new/obj/hud/menus/menu/Heart2half(M.client)
	if(M.hearts>=2.75)
		new/obj/hud/menus/menu/Heart2quarters(M.client)
	if(M.hearts>=3)
		new/obj/hud/menus/menu/Heart2(M.client)
	if(M.hearts>=3.25)
		new/obj/hud/menus/menu/Heart3quarter(M.client)
	if(M.hearts>=3.5)
		new/obj/hud/menus/menu/Heart3half(M.client)
	if(M.hearts>=3.75)
		new/obj/hud/menus/menu/Heart3quarters(M.client)
	if(M.hearts>=4)
		new/obj/hud/menus/menu/Heart3(M.client)
	if(M.hearts>=4.25)
		new/obj/hud/menus/menu/Heart4quarter(M.client)
	if(M.hearts>=4.5)
		new/obj/hud/menus/menu/Heart4half(M.client)
	if(M.hearts>=4.75)
		new/obj/hud/menus/menu/Heart4quarters(M.client)
	if(M.hearts>=5)
		new/obj/hud/menus/menu/Heart4(M.client)
	if(M.hearts>=5.25)
		new/obj/hud/menus/menu/Heart5quarter(M.client)
	if(M.hearts>=5.5)
		new/obj/hud/menus/menu/Heart5half(M.client)
	if(M.hearts>=5.75)
		new/obj/hud/menus/menu/Heart5quarters(M.client)
	if(M.hearts>=6)
		new/obj/hud/menus/menu/Heart5(M.client)
proc/deathcheck(var/mob/M)
	if(M.hearts<=0)
		if(M.NPC==1)
			view()<<sound('killenemy.wav')
			M.lastx=M.x
			M.lasty=M.y
			M.lastz=M.z
			if(M.bounty>=1)
				usr.BP+=M.bounty
				usr<<"You got [M.bounty] Bounty Points for killing the [M.name]"
			var/drop=rand(1,20)
			if(drop==1)
				var/obj/N=new/obj/Rupee_
				N.loc=M.loc
				spawn(300)
				del N
			if(drop==2)
				var/obj/N=new/obj/Rupee_
				N.loc=M.loc
				sleep(300)
				del N
			if(drop==3)
				var/obj/N=new/obj/Arrow_
				N.loc=M.loc
				sleep(300)
				del N
			if(drop==4)
				var/obj/N=new/obj/Bomb_
				N.loc=M.loc
				sleep(300)
				del N
			if(drop==5)
				var/obj/N=new/obj/Rupee5_
				N.loc=M.loc
				sleep(300)
				del N
			if(drop==6)
				var/obj/N=new/obj/Heart_
				N.loc=M.loc
				sleep(300)
				del N
			if(drop==7)
				var/obj/N=new/obj/Heart_
				N.loc=M.loc
				sleep(300)
				del N
			M.loc=locate(1,1,1)
			if(M.name=="knightboss")
				usr.loc=locate(39,46,3)
				usr.client.view="11x11"
				usr.client.eye = locate(39,50,3)
				usr<<sound(null)
				usr<<sound('world.mid',1,0,1)
				usr.song='world.mid'
			if(M.name=="eyeboss")
				usr.loc=locate(83,46,3)
				usr.client.view="11x11"
				usr.client.eye = locate(83,50,3)
				usr<<sound(null)
				usr<<sound('world.mid',1,0,1)
				usr.song='world.mid'
			if(M.name=="fishboss")
				usr.loc=locate(94,46,3)
				usr.client.view="11x11"
				usr.client.eye = locate(94,50,3)
				usr<<sound(null)
				usr<<sound('world.mid',1,0,1)
				usr.song='world.mid'
			sleep(300)
			M.hearts=M.maxhearts
			M.loc=locate(M.lastx,M.lasty,M.lastz)
		else
			if(usr.NPC==0)
				world<<"<font face=vrinda><font color=red>[M.name] was killed by [usr.name]!</font>"
				usr.kills+=1
				if(M.bounty>0)
					usr.bounty+=100
					usr.BP+=M.bounty
					var/both=M.bounty+100
					usr<<"You got [M.bounty] Bounty Points for killing [M.name]"
					usr<<"Your bounty has increased by [both] rupees"
					world<<"<font face=vrinda><font color=red>There is now a [usr.bounty] rupee bounty on [usr.name]!</font>"
					M.bounty=0
					M<<"Your bounty has returned to 0 rupees"
					bountyclear()
				else
					usr.bounty+=100
					usr<<"Your bounty just increased by 100 rupees!"
					world<<"<font face=vrinda><font color=red>There is now a [usr.bounty] rupee bounty on [usr.name]!</font>"
					bountycheck()
			M.pixel_x=0
			M.pixel_y=0
			M.deaths+=1
			M.menuable=1
			M.pkable=0
			M.icon_state="run"
			for(var/obj/hud/menus/S in M.client.screen)
				del(S)
			M.lastx=M.x
			M.lasty=M.y
			M.lastz=M.z
			M.peye=M.client.eye
			M.pview=M.client.view
			M.picon=M.icon
			M.picon_state=M.icon_state
			M.loc=locate(17,6,1)
			M.icon_state="invis"
			M.client.view="11x11"
			M.client.eye = locate(17,6,1)
			M.hearts=M.maxhearts
proc/pitdeathcheck(var/mob/M)
	if(M.hearts<=0)
		if(usr.NPC==1)
			view()<<"[M] has killed themself by falling in a hole!"
		else
			if(usr.NPC==0)
				world<<"<font color=red><b><i>[M.name] has killed themself!"
			M.pixel_x=0
			M.pixel_y=0
			M.deaths+=1
			M.menuable=1
			M.pkable=0
			M.icon_state="run"
			for(var/obj/hud/menus/S in M.client.screen)
				del(S)
			M.lastx=M.x
			M.lasty=M.y
			M.lastz=M.z
			M.peye=M.client.eye
			M.pview=M.client.view
			M.picon=M.icon
			M.picon_state=M.icon_state
			M.loc=locate(17,6,1)
			M.icon_state="invis"
			M.client.view="11x11"
			M.client.eye = locate(17,6,1)
			M.hearts=M.maxhearts
proc/pkcheck()
	if(usr.z==2)
		usr.pkable=1
proc/capturecountdown()
	if(capturetime>0)
		capturetime-=1
		sleep(10)
		capturecountdown()
	if(capturetime<0)
		capturetime=0
proc/Villagecapturecountdown()
	if(Villagecapturetime>0)
		Villagecapturetime-=1
		sleep(10)
		Villagecapturecountdown()
	if(Villagecapturetime<0)
		Villagecapturetime=0
proc/bountycheck()
	if(usr.bounty>=bounty1)
		bounty5=bounty4
		bountyname5=bountyname4
		bounty4=bounty3
		bountyname4=bountyname3
		bounty3=bounty2
		bountyname3=bountyname2
		bounty2=bounty1
		bountyname2=bountyname1
		bounty3=usr.bounty
		bountyname3=usr.ckey
		return
	if(usr.bounty>=bounty2)
		bounty5=bounty4
		bountyname5=bountyname4
		bounty4=bounty3
		bountyname4=bountyname3
		bounty3=bounty2
		bountyname3=bountyname2
		bounty2=usr.bounty
		bountyname2=usr.ckey
		return
	if(usr.bounty>=bounty3)
		bounty5=bounty4
		bountyname5=bountyname4
		bounty4=bounty3
		bountyname4=bountyname3
		bounty3=usr.bounty
		bountyname3=usr.ckey
		return
	if(usr.bounty>=bounty4)
		bounty5=bounty4
		bountyname5=bountyname4
		bounty4=usr.bounty
		bountyname4=usr.ckey
		return
	if(usr.bounty>=bounty5)
		bounty5=usr.bounty
		bountyname5=usr.ckey
		return
proc/bountyclear()
	if(usr.bounty>=bounty1)
		bounty1=bounty2
		bountyname1=bountyname2
		bounty2=bounty3
		bountyname2=bountyname3
		bounty3=bounty4
		bountyname3=bountyname4
		bounty4=bounty5
		bountyname4=bountyname5
		bounty5=100
		bountyname5="Thief"
		return
	if(usr.bounty>=bounty2)
		bounty2=bounty3
		bountyname2=bountyname3
		bounty3=bounty4
		bountyname3=bountyname4
		bounty4=bounty5
		bountyname4=bountyname5
		bounty5=100
		bountyname5="Thief"
		return
	if(usr.bounty>=bounty3)
		bounty3=bounty4
		bountyname3=bountyname4
		bounty4=bounty5
		bountyname4=bountyname5
		bounty5=100
		bountyname5="Thief"
		return
	if(usr.bounty>=bounty4)
		bounty4=bounty5
		bountyname4=bountyname5
		bounty5=100
		bountyname5="Thief"
		return
	if(usr.bounty>=bounty5)
		bounty5=100
		bountyname5="Thief"
		return
mob/verb
	bountychecker()
		set hidden=1
		bountycheck()
mob/proc
	rupeecounter()
		for(var/obj/hud/menus/rupeecount/R in client.screen)
			R.icon_state = "[copytext(num2text(round(rupees),100),R.position,R.position+1)]"
mob/proc
	bombcounter()
		for(var/obj/hud/menus/bombcount/B in client.screen)
			B.icon_state = "[copytext(num2text(round(bombs),100),B.position,B.position+1)]"
mob/proc
	arrowcounter()
		for(var/obj/hud/menus/arrowcount/A in client.screen)
			A.icon_state = "[copytext(num2text(round(arrows),100),A.position,A.position+1)]"
mob/proc
	keycounter()
		for(var/obj/hud/menus/keycount/A in client.screen)
			A.icon_state = "[copytext(num2text(round(keys),100),A.position,A.position+1)]"
mob/proc
	masterkeycounter()
		for(var/obj/hud/menus/masterkeycount/A in client.screen)
			A.icon_state = "[copytext(num2text(round(masterkeys),100),A.position,A.position+1)]"
mob/proc/raincall()
	if(usr.rainx<=11)
		usr.rainx++
		new/obj/hud/menus/menu/Rain(usr.client)
		if(usr.rainx==11)
			usr.rainx=0
			usr.rainy++
		if(usr.rainy==12)
			return
		raincall()
mob/verb/Rain()
	set hidden=1
	usr.rainx=0
	usr.rainy=1
	raincall()
mob/proc/nightcall()
	if(usr.rainx<=11)
		usr.rainx++
		new/obj/hud/menus/menu/Night(usr.client)
		if(usr.rainx==11)
			usr.rainx=0
			usr.rainy++
		if(usr.rainy==12)
			return
		nightcall()
mob/verb/Night()
	set hidden=1
	usr.rainx=0
	usr.rainy=1
	nightcall()
mob/proc/songcheck()
	new/obj/hud/menus/menu/songs/song1(usr.client)
	if(usr.eponassong==1)
		new/obj/hud/menus/menu/songs/song2(usr.client)
mob/proc/songclear()
	for(var/obj/hud/menus/menu/songs/O in usr.client.screen)
		del O
proc/pitcovermove(var/obj/O)
	O.density=0
	O.icon_state="invis"
	sleep(50)
	O.density=1
	O.icon_state="crackedfloor"

mob
	verb
		Talk(t as text)
			set desc="Limit of 34 characters..."
			for(var/O in usr.overlays)
				if(O:name=="character")
					usr.overlays-=O
			var/number=0
			var/monkey=-68
			var/firstpos=1
			var/beaver=34
			usr.overlays+=new/obj/text/tl
			usr.overlays+=new/obj/text/tm1
			usr.overlays+=new/obj/text/tm2
			usr.overlays+=new/obj/text/tm3
			usr.overlays+=new/obj/text/tr
			usr.overlays+=new/obj/text/talk
			thingerstart
			var/obj/N=new/obj/text/character
			N.icon_state=copytext(t,firstpos,firstpos+1)
			firstpos+=1
			monkey+=8
			N.pixel_x=monkey
			N.pixel_y=beaver
			usr.overlays+=N
			number+=1
			if(number<=16)
				sleep(1)
				goto thingerstart
			else
				if(number<=33)
					if(monkey==68)
						monkey=-68
					beaver=20
					sleep(1)
					goto thingerstart
			sleep(100)
			for(var/O in usr.overlays)
				if(O:name=="character")
					usr.overlays-=O


obj/text/character
		name="character"
		icon='alphabet.dmi'
		icon_state=""
		layer=MOB_LAYER+6
obj/text
	tl
		name="character"
		icon='alphabet.dmi'
		icon_state="tl"
		pixel_x=-60
		pixel_y=19
		layer=MOB_LAYER+5
	tm1
		name="character"
		icon='alphabet.dmi'
		icon_state="tm"
		pixel_x=-28
		pixel_y=19
		layer=MOB_LAYER+5
	tm2
		name="character"
		icon='alphabet.dmi'
		icon_state="tm"
		pixel_x=4
		pixel_y=19
		layer=MOB_LAYER+5
	tm3
		name="character"
		icon='alphabet.dmi'
		icon_state="tm"
		pixel_x=36
		pixel_y=19
		layer=MOB_LAYER+5
	tr
		name="character"
		icon='alphabet.dmi'
		icon_state="tr"
		pixel_x=68
		pixel_y=19
		layer=MOB_LAYER+5
	talk
		name="character"
		icon='alphabet.dmi'
		icon_state="talk"
		pixel_x=28
		pixel_y=-4
		layer=MOB_LAYER+4

