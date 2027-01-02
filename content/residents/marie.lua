local unlock_count = 20
Mallatro.marie_areas = {
	"shop_jokers",
	"pack_cards"
}
Mallatro.marie_set_exclude = {
	Default = true,
	Enhanced = true
}
Mallatro.shop_areas = {
	shop_jokers = true
}
Mallatro.Resident{
	key="marie",
	res_set = "canon",
	colour = HEX('bb85ce'),
	config = {extra = {reroll_cost=5,timer=0,timer_base=1.5,cycle_count=2}},
	loc_vars = function(self,info_queue,card)
		return {vars={card.ability.extra.cycle_count,card.ability.extra.reroll_cost}}
	end,
	locked_loc_vars = function(self,info_queue,card)
		return {vars={unlock_count}}
	end,
	pos = {x=0,y=1},
	update = function(self,card,dt) -- todo maybe: move to separate system in case i wanna use this elsewhere
		card.ability.extra.timer = card.ability.extra.timer - G.real_dt
		if card.ability.extra.timer <= 0 then
			card.ability.extra.timer = card.ability.extra.timer + card.ability.extra.timer_base
			for _, a in ipairs(Mallatro.marie_areas) do
				if G[a] and G[a].cards then
					for _, c in ipairs(G[a].cards) do
						if not Mallatro.marie_set_exclude[c.config.center.set] then
							-- add cycle table if there is none
							if not c.mall_marie_cycle or #c.mall_marie_cycle<card.ability.extra.cycle_count then
								c.mall_marie_cycle = c.mall_marie_cycle or {c.config.center_key}
								for i=1,card.ability.extra.cycle_count-#c.mall_marie_cycle do
									c.mall_marie_cycle[#c.mall_marie_cycle+1] = SMODS.poll_object{set=c.config.center.set}
							end end

							-- cycle between keys
							c.mall_marie_cycle_pos = ((c.mall_marie_cycle_pos or 0) + 1)%#c.mall_marie_cycle

							local cb = not not c.children.buy_button
							c:set_ability(c.mall_marie_cycle[c.mall_marie_cycle_pos+1])
							c:set_cost()
							if cb then
								Mallatro.quick_create_shop_card_ui(c)
							elseif c.highlighted then 
								--c:highlight(false)
								c:highlight(true)
							end
							--c:juice_up(.1,.1)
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
	check_for_unlock = function(self,args)
		if not args.type=='min_hand_size' then
			print(args.type)
		end
		
		return args.type == 'mall_reroll' and G.GAME.mall_rerolls>=unlock_count
	end,
	unlocked=false,
	res_badge_key = 'k_mall_admin',
	on_admin = function(self,card)
		card.ability.extra.cycle_count = 5
		card.ability.extra.timer_base = .3
	end
}

function Mallatro.quick_create_shop_card_ui(card)
	local a = card.area
	G.E_MANAGER:add_event(Event({
		func = (function()
			if card.opening or card.area ~= a then return true end
			local t1 = {
				n=G.UIT.ROOT, config = {minw = 0.6, align = 'tm', colour = darken(G.C.BLACK, 0.2), shadow = true, r = 0.05, padding = 0.05, minh = 1}, nodes={
					{n=G.UIT.R, config={align = "cm", colour = lighten(G.C.BLACK, 0.1), r = 0.1, minw = 1, minh = 0.55, emboss = 0.05, padding = 0.03}, nodes={
						{n=G.UIT.O, config={object = DynaText({string = {{prefix = localize('$'), ref_table = card, ref_value = 'cost'}}, colours = {G.C.MONEY},shadow = true, silent = true, bump = true, scale = 0.5})}},
					}}
				}}
			local t2 = card.ability.set == 'Voucher' and {
				n=G.UIT.ROOT, config = {ref_table = card, minw = 1.1, maxw = 1.3, padding = 0.1, align = 'bm', colour = G.C.GREEN, shadow = true, r = 0.08, minh = 0.94, func = 'can_redeem', one_press = true, button = 'redeem_from_shop', hover = true}, nodes={
					{n=G.UIT.T, config={text = localize('b_redeem'),colour = G.C.WHITE, scale = 0.4}}
				}} or card.ability.set == 'Booster' and {
				n=G.UIT.ROOT, config = {ref_table = card, minw = 1.1, maxw = 1.3, padding = 0.1, align = 'bm', colour = G.C.GREEN, shadow = true, r = 0.08, minh = 0.94, func = 'can_open', one_press = true, button = 'open_booster', hover = true}, nodes={
					{n=G.UIT.T, config={text = localize('b_open'),colour = G.C.WHITE, scale = 0.5}}
				}} or {
				n=G.UIT.ROOT, config = {ref_table = card, minw = 1.1, maxw = 1.3, padding = 0.1, align = 'bm', colour = G.C.GOLD, shadow = true, r = 0.08, minh = 0.94, func = 'can_buy', one_press = true, button = 'buy_from_shop', hover = true}, nodes={
					{n=G.UIT.T, config={text = localize('b_buy'),colour = G.C.WHITE, scale = 0.5}}
				}}
			local t3 = {
				n=G.UIT.ROOT, config = {id = 'buy_and_use', ref_table = card, minh = 1.1, padding = 0.1, align = 'cr', colour = G.C.RED, shadow = true, r = 0.08, minw = 1.1, func = 'can_buy_and_use', one_press = true, button = 'buy_from_shop', hover = true, focus_args = {type = 'none'}}, nodes={
					{n=G.UIT.B, config = {w=0.1,h=0.6}},
					{n=G.UIT.C, config = {align = 'cm'}, nodes={
						{n=G.UIT.R, config = {align = 'cm', maxw = 1}, nodes={
							{n=G.UIT.T, config={text = localize('b_buy'),colour = G.C.WHITE, scale = 0.5}}
						}},
						{n=G.UIT.R, config = {align = 'cm', maxw = 1}, nodes={
							{n=G.UIT.T, config={text = localize('b_and_use'),colour = G.C.WHITE, scale = 0.3}}
						}},
					}} 
				}}
				

			card.children.price = UIBox{
				definition = t1,
				config = {
					align="tm",
					offset = {x=0,y=card.ability.set == 'Booster' and 0.5 or 0.38},
					major = card,
					bond = 'Strong',
					parent = card
				}
			}

			card.children.buy_button = UIBox{
				definition = t2,
				config = {
					align="bm",
					offset = {x=0,y=-0.3},
					major = card,
					bond = 'Strong',
					parent = card
				}
			}

			if card.ability.consumeable then --and card:can_use_consumeable(true, true)
				card.children.buy_and_use_button = UIBox{
					definition = t3,
					config = {
						align="cr",
						offset = {x=-0.3,y=0},
						major = card,
						bond = 'Strong',
						parent = card
					}
				}
			end
			
			return true
		end)
	}))
end