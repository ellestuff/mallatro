return {
	descriptions = {
		mall_Resident = {
			-- Bio stuff :)
			undiscovered = {
				name="Not Discovered",
				res_bio = {
					"Purchase or obtain this Resident",
					"in an unseeded run to learn more",
			}},
			undiscovered_plural = {
				name="Not Discovered",
				res_bio = {
					"Purchase or obtain these Residents",
					"in an unseeded run to learn more",
			}},
			shame = {
				name = "{C:red}Lazy ass.",
				res_bio = {
					"Pls add a bio.",
					" ",
					"Poke elle. with a pointy stick if",
					"this appears in a release build"
			}},
			res_mall_chloe = {
				name = 'Chloe',
				text = {
					"No effect. The standard",
					"{C:attention}Balatro{} experience.",
				},
				res_bio = {
					"A completely average {C:mall_Resident}Resident{}.",
					"Didn't have the best home life",
					"and ran away after having a",
					"falling out with her {C:green}sister{}...",
					" ",
					"When she discovered {C:res_set_canon}The Mall",
					"it didn't take long for her to",
					"make up her mind"
			}},
			res_mall_furry = {
				name = "Furry",
				text = {
					"Destroy a {C:attention}random{} held",
					"card before scoring",
					"and gain {X:mult,C:white}X#1#{} Mult",
					"{C:inactive}(Currently {X:mult,C:white}X#3#{C:inactive} Mult)",
					"{s:.75}Scores after everything else"
				},
				res_bio = {
					"A birthday gift gone wrong.",
					"Months of prototyping to",
					"create a tail for {C:res_mall_chloe}Chloe{}...",
					" ",
					"...It just turned out a little",
					"more {C:red}sentient{} than intended."
			}},
			res_mall_furry_admin = {
				name = "Furry",
				text = {
					"Destroy the {C:attention}leftmost{} held",
					"card before scoring",
					"and gain {X:mult,C:white}X#1#{} Mult",
					"{C:inactive}(Currently {X:mult,C:white}X#3#{C:inactive} Mult)",
					"{s:.75}Scores after everything else"
			}},

			res_mall_cheshire = {
				name = "Cheshire",
				text = {
					"Spend {C:green}charges{} to {C:red}destroy",
					"selected cards and",
					"draw from your {C:attention}Deck",
					"{C:red}#1#{} discard"
				},
				res_bio = {
					"After being forced out of",
					"{C:res_mall_chloe}Chloe{}'s body and destroying",
					"the mind of her {C:res_mall_sarah}creator{},",
					"{C:res_mall_chloe}Chloe{}'s tail eventually made",
					"a return, with her own full",
					"body and the freedom to",
					"be unapologetically herself."
				},
				unlock = {
					"Win a {T:res_mall_furry,C:res_mall_furry}Furry{} run",
					"with at least {E:1,C:attention}#1#",
					"cards in your deck"
			}},
			res_mall_cheshire_admin = {
				name = "Cheshire",
				text = {
					"Spend {C:green}charges{} to {C:red}destroy",
					"selected cards and",
					"draw from your {C:attention}Deck{},",
					"{X:mult,C:white}X#2#{} per card destroyed",
					"{C:inactive}(Currently {C:white,X:mult}X#3#{C:inactive} Mult)",
					"{C:red}#1#{} discard"
			}},

			res_mall_sarah = {
				name = 'Sarah',
				text = {{
						"{C:attention}#1#s{} and {V:1}#2#{} act",
						"as each other instead",
						"of their usual rank/suit",
						"{C:attention}during{} scoring",
						"{C:red}#3#{} hand size"
					},{
						"Use to {C:attention}edit{}, charge",
						"refills at end of round"
				}},
				res_bio = {
					"{C:res_set_canon}The Mall{}'s smartest mind and",
					"{C:res_mall_chloe}Chloe{}'s girlfriend. Repurposed",
					"experiments involving {C:attention}artificial",
					"{C:attention}life{} to create a {C:attention}tail{} for her.",
					"By the time she realised that",
					"this was a mistake...",
					" ",
					"{C:res_mall_cheshire}It was already too late."
			}},
			res_mall_sarah_admin = {
				name = 'Sarah',
				text = {{
						"{C:attention}#1#s{} and {V:1}#2#{} act",
						"as each other instead",
						"of their usual rank/suit",
						"{C:attention}during{} scoring, actual",
						"#1#s of {V:1}#2#{} give",
						"{C:white,X:mult}X#4#{} Mult when scored",
						"{C:red}#3#{} hand size"
					},{
						"Use to {C:attention}edit{}, charge",
						"refills at end of round"
			}}},
			res_mall_sophie = {
				name = 'Sophie',
				text = {
					"There is a {C:attention}#1#{} second",
					"{C:red}time limit{} while you",
					"select your {C:attention}Hand{},",
					"{C:attention}Use{} to apply {C:red}Burnt",
					"to a random held card",
					"but {C:red}speed up{} the {attention}timer",
					"{C:red}X#2#{} base Blind size"
				},
				res_bio = {
					"An early food {C:mall_Resident}Resident{}. Found out about",
					"{C:res_mall_furry}Furry{} possessing {C:res_mall_chloe}Chloe{} and promised to",
					"keep the {C:attention}secret{}, only to reveal the",
					"truth a little too late and blame",
					"herself forever for not stopping her",
					"sooner...",
					" ",
					"Now spends her days drinking her",
					"sorrows away as she believes everyone",
					"hates her for helping hide a {C:red}murderer{}."
				},
				unlock = {
					"Win a run in",
					"under {E:1,C:attention}#1#{} minutes"
			}},
			res_mall_sophie_admin = {
				name = 'Sophie',
				text = {
					"There is a {C:attention}#1#{} second",
					"{C:red}time limit{} while you",
					"select your {C:attention}Hand{},",
					"{C:attention}Use{} to apply {C:red}Burnt",
					"to a random held card",
					"{C:red}X#2#{} base Blind size"
			}},
			res_mall_p41 = {
				name = 'Prototype #1#41',
				text = {
					"Copy abilities of {C:attention}#2#{} random",
					"{C:attention}copyable{} Jokers, changes",
					"when {C:attention}Blind{} is selected",
					"{C:red}#3#{} Joker slots"
				},
				res_bio = {
					"The experiments to create {C:res_mall_chloe}Chloe{}'s tail",
					"were repurposed from experiments",
					"aiming to create artificial {C:mall_Resident}Residents{}.",
					" ",
					"This {C:res_mall_p41}Prototype{} marks the point when",
					"the experiments pivoted towards",
					"making a tail.",
					" ",
					"...Also, {C:res_mall_chloe}Chloe{} eventually adopted her",
					"as her daughter."
			}},
			res_mall_p41_admin = {
				name = 'Prototype #1#41',
				text = {
					"Copy abilities of {C:attention}#2#{} random",
					"{C:attention}copyable{} Jokers, changes",
					"when {C:attention}Blind{} is selected,",
					"copies abilities {C:attention}twice",
					"{C:red}#3#{} Joker slots"
			}},

			res_mall_feri = {
				name = 'Feri',
				text = {{
						"Use to gain {C:white,X:attention}X#1#{} scoring",
						"values for the suit of",
						"the cards selected and",
						"{C:red}debuff{} selected cards"
					},{
						"All suits start with",
						"{C:red}low{} scoring values",
						"{element:1}",
				}},
				res_bio = {
					"This energetic {C:res_mall_feri}Pop Star{} is all",
					"over {C:green}Plantoid{} society, and her",
					"songs are real earworms!",
					"Some have said that she can",
					"be rather moody at home,",
					"though when you have so",
					"much on your plate, a little",
					"tenseness should be expected."
				},
				unlock = {
					"Have a deck containing",
					"cards of only {C:attention}one{} suit",
					"{s:.8,C:attention}Erratic{s:.8} and {s:.8,C:attention}Checkered{s:.8} excluded"
			}},
			res_mall_feri_admin = {
				name = 'Feri',
				text = {{
						"Use to gain {C:white,X:attention}X#1#{} scoring",
						"values for the suit of",
						"the cards selected,",
						"with a {C:green}#2# in #3#{} chance",
						"to {C:red}debuff{} each card"
					},{
						"All suits start with",
						"{C:red}low{} scoring values",
						"{element:1}",
			}}},
			res_mall_drago = {
				name = 'Drago',
				text = {
					"Use to {C:green}reroll{} all held",
					"{C:attention}consumables{} into other",
					"cards of the same {C:attention}set",
					"{C:attention}#1#{} consumable slot",
					"{C:red}#2#{} Joker slot"
				},
				res_bio = {
					"The owner of a alleged {C:attention}magic",
					"shop known as {C:attention}Mageporium{}, {C:res_mall_drago}Drago",
					"isn't looking to do much in life,",
					"just make a profit and live.",
					" ",
					"Lately though, her dreams have",
					"gotten {C:res_set_canon}weirder{}. It's probably not",
					"much to worry about though..."
				},
				unlock = {
					"Use {C:attention,E:1}#1#{} consumables",
					"in a single run"
			}},
			res_mall_drago_admin = {
				name = 'Drago',
				text = {
					"Use to {C:green}reroll{} all {C:attention}visible",
					"{C:attention}consumables{} into other",
					"cards of the same {C:attention}set",
					"{C:attention}#1#{} consumable slot",
					"{C:red}#2#{} Joker slot"
			}},

			res_mall_marie = {
				name = 'Marie',
				text = {
					"Jokers and Consumables in",
					"the Shop {C:attention}cycle{} between",
					"{C:attention}#1#{} different cards",
					"Rerolls cost {C:money}$#2#{} more"
				},
				res_bio = {
					"When you fall asleep at night, there's a",
					"chance you may wake up in {C:res_set_canon}The Mall{}, a",
					"place run by {C:res_mall_marie}Marie{}. As {C:res_set_canon}The Mall{}'s {C:attention}Admin{},",
					"she has the ability to let people live",
					"forever there via a verbal contract.",
					" ",
					"{C:res_set_canon}The Mall{} is free from capitalism, taxes,",
					"and other woes of normal life. As a bonus,",
					"these {C:mall_Resident}Residents{} also become colourful",
					"Slime/Food people in the process."
				},
				unlock = {
					"Reroll {C:attention,E:1}#1#{} times",
					"in a single run"
			}},
			res_mall_riqa = {
				name = 'Riqa',
				text = {
					"There is a {C:attention}#1#{} second",
					"{C:red}time limit{} while you",
					"are in the {C:attention}Shop{},",
					"{C:green}Rerolls{} cost time",
					"instead of {C:money}money"
				},
				res_bio = {
					"One day, {C:res_mall_riqa}Riqa{} decided to set her sights",
					"on a single goal: become a robotgirl.",
					"This led it and its girlfriend, {V:1}Tsen{},",
					"to design her {C:attention}visor{}. It allows a",
					"computer to interface with her {C:attention}brain{},",
					"effectively becoming a part of it.",
					" ",
					"She also has a {C:attention}massive hammer{}. And 4",
					"arms. And a snake tail instead of legs.",
					"It's a lot of things."
				},
				unlock = {
					"Win a run in",
					"under {E:1,C:attention}#1#{} minutes"
			}},
			res_mall_riqa_admin = {
				name = 'Riqa',
				text = {
					"There is a {C:attention}#1#{} second",
					"{C:red}time limit{} while you",
					"are in the {C:attention}Shop{},",
					"{C:green}Rerolls{} cost time",
					"and give {C:money}$#2#"
			}}
		},
		mall_Admins = {
			error = {
				name = "#-1#",
				text = {
					"No effect"
			}},
			res_mall_furry = {
				name = "#-1#",
				text = {
					"Always {C:red}destroy{} the",
					"{C:attention}leftmost{} held card"
			}},
			res_mall_cheshire = {
				name = "#-1#",
				text = {
					"Gives {C:white,X:mult}X#2#{} per",
					"card {C:red}destroyed"
			}},
			res_mall_sarah = {
				name = "#-1#",
				text = {
					"Cards that match the",
					"selected rank/suit",
					"give {C:white,X:mult}X#4#{} Mult"
			}},
			res_mall_p41 = {
				name = "#-1#",
				text = {
					"Targeted Jokers",
					"are copied {C:attention}twice"
			}},
			res_mall_marie = {
				name = "#-1#",
				text = {
					"Cycle quickly",
					"through {C:attention}5{} cards"
			}},
			res_mall_sophie = {
				name = "#-1#",
				text = {
					"{C:red}Burning{} cards no",
					"longer speeds up",
			}},
			res_mall_feri = {
				name = "#-1#",
				text = {
					"Cards only have a",
					"{C:green}#2# in #3#{} chance to",
					"be {C:red}destroyed"
			}},
			res_mall_drago = {
				name = "#-1#",
				text = {
					"All {C:attention}visible{} cards",
					"are rerolled"
			}},
			res_mall_riqa = {
				name = "#-1#",
				text = {
					"Gain {C:money}$#2#",
					"on reroll"
			}}
		},
		Joker = {
			j_mall_charging_cable = {
				name = 'Charging Cable',
				text = {
					"{C:mall_Resident}Residents{} gain {C:attention}+#1#{} full",
					"bar of {C:green}max charge"
			}}
		},
		Edition = {
			e_mall_burnt = {
				name = "Burnt",
				text = {
					"{X:mult,C:white}X#1#{} Mult",
					"{X:mult,C:white}X#2#{} Mult when",
					"held or unscoring",
					"{C:red}#3#{} seconds on {C:attention}discard",
					"{C:inactive}(lasts only 1 hand)"
			}}
		},
		Tarot = {
			c_mall_battery = {
				name = 'The Battery',
				text = {
					"Fully {C:green}charge",
					"held {C:mall_Resident}Residents"
			}}
		},
		Spectral = {
			c_mall_rejuvenation = {
				name = "Rejuvenation",
				text = {
					"{C:mall_Resident}Residents{} permanently",
					"gain {C:attention}#1#{} max {C:green}charge",
					"{C:red}#2#{} hand size"
			}},
			c_mall_administrator = {
				name = "Administrator",
				text = {
					"The selected {C:mall_Resident}Resident",
					"permanently becomes",
					"more {C:legendary,E:1}powerful"
				},
				unlock = {
					"Win a {T:res_mall_furry,C:res_mall_furry}Marie{} run"
			}}
		},
		Back = {
			b_mall_mall = {
				name="Mall Deck",
				text={
					"Start with {C:attention}2{} Residents",
					"{C:red}#1#{} Joker Slot",
				},
				unlock = {
					"Win runs with {C:attention}#1#",
					"different Residents",
					"({C:res_mall_chloe,T:res_mall_chloe}Chloe{} excluded)"
			}}
		},
		Other = {
			undiscovered_mall_resident = {
				name="Not Discovered",
				text={
					"Purchase or obtain",
					"this Resident in an",
					"unseeded run to",
					"learn more",
			}},

			mall_feri_suitx = {
				text={"{C:white,B:1}X#1#"}
			},

			mall_chloe_wikipedia = {
				name="Balatro",
				text={
					"{C:attention}Balatro{C:blue,s:.6}[a]{} is a 2024 {C:blue}poker{}-themed {C:blue}roguelike deck-building game{} developed by solo",
					"developer LocalThunk and published by Playstack. It was released for {C:blue}Nintendo",
					"{C:blue}Switch{}, {C:blue}PlayStation 4{}, {C:blue}PlayStation 5{}, {C:blue}Windows{}, {C:blue}Xbox One{}, and {C:blue}Xbox Series X/S{} on",
					"February 20, 2024, with a port to {C:blue}macOS{} on March 1. Ports for {C:blue}Android{} and {C:blue}iOS",
					"were released on September 26, 2024. A dedicated {C:blue}Nintendo Switch 2{} version was",
					"released on February 25, 2026. In the game, the player must score points by",
					"playing {C:blue}poker hands{} from a starting {C:blue}52-card deck{}, with a limited number of hands",
					"and discards each round."
			}},

			mall_artist = {
				name = 'Artist',
				text = {
					"Art by {C:attention}#1#",
					"{C:inactive,s:0.7}#2#"
			}},

			mall_unlock_all_disclaimer = {
				name = 'Disclaimer',
				text = {
					"{C:res_set_canon}Mallatro{} is best experienced with unlock",
					"progression {C:attention}enabled{}, as to not overwhelm",
					"new players with too many choices for",
					"{C:mall_Resident}Residents{} at the beginning. The mod is",
					"intended to be experienced over the",
					"course of several runs and the progession",
					"reflects this.",
					" ",
					"Please keep this in mind before",
					"pressing {C:attention,E:1}Unlock All{}.",
					"- elle."
				}
			}
		},
	},
	misc = {
		dictionary = {
			k_mall_resident = "Resident",
			k_mall_visitor = "Visitor",
			k_mall_admin = "Admin",
			b_mall_residents = "Residents",

			b_mall_continue = "Continue",
			mall_disclaimer_silly = "Unlock my",

			mall_res_set_all = "All Cards",
			mall_res_set_canon = "The Mall",
			mall_res_set_cameo = "Friends/Extras",

			mall_prototype_activate = "Yeah~!",

			run_select_mall_residents = "Select Resident",
			run_select_mall_residents_random = "Random Resident",
			run_select_mall_residents_plural = "Select Residents",
			run_select_mall_residents_plural_random = "Random Residents",

			mall_minus = "-",
			mall_s = "s"
		},
		v_dictionary = {
			a_mall_x = "X#1#"
		}
	}
}

