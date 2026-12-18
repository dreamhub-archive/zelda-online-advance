mob/verb
	Create_Guild()
		set category="Guild"
		if(usr.guild=="")
			if(usr.rupees>=5)
				var/newguild=input("What is the name of your new guild","Create Guild","Type Guild Name Here")as text
				newguild=copytext(newguild,1,50)
				switch(alert(usr,"Create [newguild]?","Guild Notice","Yes","No"))
					if("Yes")
						for(var/T in guilds)
							if(newguild==T)
								alert(usr,"Sorry that name is already taken","Guild Notice","Darn")
								return
						usr.guild=newguild
						usr.invitable=1
						guilds+=newguild
						usr.rupees-=5
						rupeecounter()
						alert(usr,"Successful Guild Creation! Dont forget to save your game","Guild Notice","Done")
						return
			else
				alert(usr,"It costs 5 rupees to create a guild!","Guild Notice")
		else
			usr<<"Youre already in a guild"

	List_Guilds()
		set category="Guild"
		usr<<"<b>Guilds:"
		var/online=0
		for(var/T in guilds)
			for(var/mob/M in world)
				if(M.guild==T)
					online+=1
			usr<<"[T] - Members Online:[online]"
			online=0
	Leave_Guild()
		set category="Guild"
		if(usr.guild=="")
			alert(usr,"You arent in a guild","Guild Notice","Oh")
		else
			switch(alert(usr,"Leave [usr.guild]?","Leave Guild","Yes","No"))
				if("Yes")
					if(usr.invitable==1)
						if(usr.guild=="GM")
							usr<<"The GM guild must stay on the Guild List!!"
						else
							guilds-=usr.guild
							alert(usr,"Guild Removed From List","Remove Guild","OK")
					usr.guild=""
					usr.invitable=0
					alert(usr,"Guild Left! Dont forget to save your game","Leave Guild","OK")
	Invite(var/mob/player/M in world)
		set category="Guild"
		if(M.key)
			if(usr.invitable==1)
				if(M.guild=="")
					usr<<"invite sent to [M]"
					switch(alert(M,"[usr] has invited you to join [usr.guild]","Guild Invite","Join","Decline"))
						if("Join")
							M.guild=usr.guild
							alert(usr,"[M] has joined your guild","Guild Notice","OK")
						if("Decline")
							alert(usr,"[M] declined your invite","Guild Notice","Darn")
				else
					usr<<"[M] is already in [M.guild]"
					M<<"[usr] tried to invite you to join [usr.guild] but you are already in [M.guild]"
			else
				usr<<"You dont have authorization to use this command"
				usr<<"This command is reserved for Guild Leaders"
		else
			usr<<"You cant invite NPCs to join your guild!"
	Remove(var/mob/player/M in world)
		set category="Guild"
		if(M.key)
			if(usr.invitable==1)
				if(M.guild==usr.guild)
					M.guild=""
					usr<<"You have removed [M] from your guild"
					M<<"[usr] has removed you from their guild"
				else
					usr<<"[M] isnt in your guild!"
			else
				usr<<"You dont have authorization to use this command"
				usr<<"This command is reserved for Guild Leaders"
		else
			usr<<"You cant remove NPCs from your guild!"
	Guild_Chat(t as text)
		set category="Guild"
		var/sentto=0
		if(usr.guild=="")
			usr<<"You arent in a guild!"
		else
			for(var/mob/M in world)
				if(M.key)
					if(M.guild==usr.guild)
						sentto+=1
						t=copytext(t,1,500)
						M<<"<b>Guild Message From [usr]:</b> [html_encode(t)]"
			usr<<"Message sent to [sentto] guild members"




