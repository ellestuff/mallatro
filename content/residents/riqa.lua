Mallatro.Resident{
	key="riqa",
	colour = HEX("15eafc"),
	res_set = "cameo",
	pos = {x=2,y=2},
	mall_credits = { -- Implement later :)
		artist = "invalidOS"
	},
	loc_vars = function(self,info_queue,card)
		return {vars={colours={HEX("8d88ff")}}}
	end,
	config = {extra={timer_def = 60, timer = 60, timer_rate = 1}},
	update = function(self,card,dt)
		local rdt = G.real_dt
		card.ability.extra.timer_formatted = Mallatro.format_timer_text(card.ability.extra.timer)
		if Mallatro.do_riqa_timer() and not Mallatro.timer_block then
			card.ability.extra.timer = math.max(card.ability.extra.timer - rdt*card.ability.extra.timer_rate,0)
			if card.ability.extra.timer == 0 then
				Mallatro.timer_block = true
				
				if G.STATE == G.STATES.SMODS_BOOSTER_OPENED then
					G.E_MANAGER:add_event(Event{trigger="after",func=function()
						print("Skipping Booster")
						G.FUNCS.skip_booster()
					return true end})
				end
				G.E_MANAGER:add_event(Event{trigger="after",func=function()
						print("Toggling Shop")
					G.FUNCS.toggle_shop()
				return true end})
			end
		end
	end,
	calculate = function(self,card,context)
		if context.starting_shop then
			print("TEST")
			G.E_MANAGER:add_event(Event{blocking=false,trigger="after",delay=.2,func=function()
				--if not G.GAME.blind.in_blind then return true end
				if Mallatro.do_riqa_timer() then
					local c = card.children.mall_timer.definition.nodes[1].config.colour
					Mallatro.timer_block = false
					card.ability.extra.timer = card.ability.extra.timer_def
					card.ability.extra.timer_rate = 1
					G.E_MANAGER:add_event(Event({
						trigger = 'ease',
						blockable = false,
						ref_table = c,
						ref_value = 4,
						ease_to = 1,
						delay = 0.2,
						timer = "REAL",
						ease = "outquad"
					}))
				return true end
			end})
		end
		if context.ending_shop then
			G.E_MANAGER:add_event(Event({
				trigger = 'ease',
				blockable = false,
				ref_table = card.children.mall_timer.definition.nodes[1].config.colour,
				ref_value = 4,
				ease_to = 0,
				delay = 0.2,
				timer = "REAL",
				ease = "outquad"
			}))
		end
	end,
}