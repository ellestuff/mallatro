Mallatro.marie_areas = {
	"shop_jokers"
}
Mallatro.marie_set_exclude = {
	Default = true,
	Enhanced = true
}
Mallatro.Resident{
	key="marie",
	res_set = "canon",
	config = {extra = {reroll_cost=5,timer=0,timer_base=1.5,cycle_count=2}},
	loc_vars = function(self,info_queue,card)
		return {vars={card.ability.extra.cycle_count,card.ability.extra.reroll_cost}}
	end,
	pos = {x=0,y=1},
	update = function(self,card,dt) -- todo maybe: move to separate system in case i wanna use this elsewhere
		card.ability.extra.timer = card.ability.extra.timer - G.real_dt
		if card.ability.extra.timer <= 0 then
			card.ability.extra.timer = card.ability.extra.timer + card.ability.extra.timer_base
			for _, a in ipairs(Mallatro.marie_areas) do
				if G[a] then
					for _, c in ipairs(G[a].cards) do
						if not Mallatro.marie_set_exclude[c.config.center.set] then
							-- add cycle table if there is none
							if not c.mall_marie_cycle then
								c.mall_marie_cycle = {c.config.center_key}
								for i=1,card.ability.extra.cycle_count-1 do
									c.mall_marie_cycle[#c.mall_marie_cycle+1] = SMODS.poll_object{set=c.config.center.set}
							end end

							-- cycle between keys
							c.mall_marie_cycle_pos = ((c.mall_marie_cycle_pos or 0) + 1)%#c.mall_marie_cycle

							c:set_ability(c.mall_marie_cycle[c.mall_marie_cycle_pos+1])
							c:set_cost()
							create_shop_card_ui(c)
							c:juice_up(.3,.3)
							if c.states.hover.is then
								c:stop_hover()
								c:hover()
	end end end end end end end,
	add_to_deck = function(self, card, from_debuff)
		G.GAME.round_resets.reroll_cost = G.GAME.round_resets.reroll_cost + card.ability.extra.reroll_cost
	end,
	remove_from_deck = function(self, card, from_debuff)
		G.GAME.round_resets.reroll_cost = G.GAME.round_resets.reroll_cost - card.ability.extra.reroll_cost
	end,
	
}