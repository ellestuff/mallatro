local thingy = Mallatro.do_riqa_timer()
Mallatro.Resident{
	key="riqa",
	colour = HEX("15eafc"),
	res_set = "cameo",
	pos = {x=2,y=2},
	mall_credits = { -- Implement later :)
		artist = "invalidOS"
	},
	loc_vars = function(self,info_queue,card)
		info_queue[#info_queue+1] = {
			set = "Other", key = "mall_artist", specific_vars = {"Alexi","@invalidos.bsky.social"}
		}
		return {vars={card.ability.extra.timer_def,card.ability.extra.money,colours={HEX("8d88ff")}}, key = card.ability.mall_administrator and self.key.."_admin" or nil}
	end,
	locked_loc_vars = function(self,info_queue,card)
		return {vars={Mallatro.unlock_timer}}
	end,
	config = {extra={timer_def = 60, timer = 60, timer_rate = 1, reroll_cost = 5, reroll_mod = 0,money=2}},
	update = function(self,card,dt)
		local rdt = G.real_dt

		card.ability.extra.timer_formatted = Mallatro.format_timer_text(card.ability.extra.timer)
		if Mallatro.do_riqa_timer() and not Mallatro.riqa_timer_block then
			if not thingy then
				card.ability.extra.timer = card.ability.extra.timer_def
				card.ability.extra.timer_rate = 1
			end
			card.ability.extra.timer = math.max(card.ability.extra.timer - rdt*card.ability.extra.timer_rate,0)
			if card.ability.extra.timer == 0 then
				Mallatro.riqa_timer_block = true
				
				if G.STATE == G.STATES.SHOP then
					--print("Toggling Shop (no event)")
					G.FUNCS.toggle_shop()
				else
					G.E_MANAGER:add_event(Event{trigger="after",func=function()
						--print("Skipping Booster")
						if G.STATE == G.STATES.SMODS_BOOSTER_OPENED then
							G.FUNCS.skip_booster()
						end
					return true end})
					G.E_MANAGER:add_event(Event{trigger="after",func=function()
						--print("Toggling Shop")
						print(G.STATE)
						if Mallatro.do_riqa_timer() then
							G.FUNCS.toggle_shop()
						end
					return true end})
				end
			end
		end

		thingy = Mallatro.do_riqa_timer()
	end,
	calculate = function(self,card,context)
		if context.starting_shop then
			card.ability.extra.timer = card.ability.extra.timer_def
			card.ability.extra.timer_rate = 1
			Mallatro.riqa_timer_block = true
			--print("TEST")
			--print(card.ability.extra.timer)
			--print(Mallatro.do_riqa_timer())
			G.E_MANAGER:add_event(Event{blocking=false,trigger="after",delay=.2,func=function()
				--if not G.GAME.blind.in_blind then return true end
				if Mallatro.do_riqa_timer() then
					local c = card.children.mall_timer.definition.nodes[1].config.colour
					Mallatro.riqa_timer_block = false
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
	add_to_deck = function(self, card, from_debuff)
		G.GAME.round_resets.reroll_cost = G.GAME.round_resets.reroll_cost + card.ability.extra.reroll_cost
	end,
	remove_from_deck = function(self, card, from_debuff)
		G.GAME.round_resets.reroll_cost = G.GAME.round_resets.reroll_cost - card.ability.extra.reroll_cost
	end,
	check_for_unlock = function(self, args)
		return args.type == "win" and G.GAME.mall_timer<Mallatro.unlock_timer*60
	end,
	unlocked = false
}

local crc_hook = calculate_reroll_cost
function calculate_reroll_cost(skip_increment)
	local riqa = SMODS.find_card('res_mall_riqa')[1]
	if not riqa then return crc_hook(skip_increment) end

    G.GAME.current_round.reroll_cost_increase = G.GAME.current_round.reroll_cost_increase or 0
    if not skip_increment then G.GAME.current_round.reroll_cost_increase = G.GAME.current_round.reroll_cost_increase + riqa.ability.extra.reroll_mod end
	return crc_hook(true)
end

local cr_hook = G.FUNCS.can_reroll
function G.FUNCS.can_reroll(e)
	local riqa = SMODS.find_card('res_mall_riqa')[1]
	if not riqa then return cr_hook(e) end

	if (riqa.ability.extra.timer - G.GAME.current_round.reroll_cost < 0) and G.GAME.current_round.reroll_cost ~= 0 then 
		e.config.colour = G.C.UI.BACKGROUND_INACTIVE
		e.config.button = nil
	else
		e.config.colour = G.C.GREEN
		e.config.button = 'reroll_shop'
	end
end

local rs_hook = G.FUNCS.reroll_shop
function G.FUNCS.reroll_shop(e)
	local riqa = SMODS.find_card('res_mall_riqa')[1]
	if not riqa then return rs_hook(e) end

	local rc = G.GAME.current_round.reroll_cost
	G.GAME.current_round.reroll_cost = 0
	if G.GAME.current_round.free_rerolls == 0 then
		riqa.ability.extra.timer = riqa.ability.extra.timer - rc
	end
	rs_hook(e)
	G.GAME.current_round.reroll_cost = rc
	if riqa.ability.mall_administrator then
		ease_dollars(riqa.ability.extra.money)
	end
end

