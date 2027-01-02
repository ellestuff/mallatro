Mallatro.feri_unlock_exclude = {
	b_checkered=true,
	b_erratic=true
}

Mallatro.Resident{
	key="feri",
	colour = HEX("ff6cf4"),
	res_set = "cameo",
	pos = {x=1,y=2},
	config = {res_active = {max=3,cost=1}, extra = {basex = .5,xmod=.25,suitx={},odds=2}},
	loc_vars = function(self, info_queue, card) -- code by @eremel_ tyyy
		local suit_elements = {}
		for _, suit in ipairs(SMODS.Suit.obj_buffer) do
			localize({type='descriptions', set='Other', key='mall_feri_suitx', nodes=suit_elements, vars={card.ability.extra.suitx[suit], colours = {G.C.SUITS[suit]}}})
		end
		local out = {n=G.UIT.R, config = {padding = 0.1}, nodes = {}}
		for _, suit_nodes in ipairs(suit_elements) do
			out.nodes[#out.nodes+1] = {n=G.UIT.C, nodes = suit_nodes}
		end
		local num,den = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, 'mall_feri_admin')
		return {vars = {card.ability.extra.xmod,num,den,elements = {out}}, key = card.ability.mall_administrator and self.key.."_admin" or nil}
	end,
	set_ability = function(self,card,initial,delay_sprites)
		for i, v in ipairs(SMODS.Suit.obj_buffer) do
			card.ability.extra.suitx[v] = card.ability.extra.basex
		end
	end,
	res_can_active = function(self,card)
		local count = 0
		for i, v in ipairs(G.hand.highlighted) do
			if not v.debuff then count = count+1 end
		end

		return count > 0
	end,
	res_active = function(self, card)
		local targets = {}
		for i, v in ipairs(G.hand.highlighted) do
			if not v.debuff then targets[#targets+1] = v end
		end
		
		for _, v in ipairs(targets) do
			card.ability.extra.suitx[v.config.card.suit] = card.ability.extra.suitx[v.config.card.suit] + card.ability.extra.xmod
		end
		if card.ability.mall_administrator then
			for i = #targets, 1, -1 do
				if not SMODS.pseudorandom_probability(card,'mall_feri_admin',1,card.ability.extra.odds) then
					table.remove(targets,i)
				end
			end
		end
		for _, v in ipairs(targets) do
			G.E_MANAGER:add_event(Event{trigger='after',delay=.1,func=function()
				SMODS.debuff_card(v,true,'mall_feri',true)
				v:juice_up()
				play_sound('tarot2')
				SMODS.calculate_effect({
					message = localize { type = 'variable', key = 'a_mall_x', vars = { card.ability.extra.xmod } },
                    colour = G.C.SUITS[v.config.card.suit],
                    delay = 0.2},v)
			return true end})
		end
		card:juice_up()
	end,
	update = function(self,card,dt)
		if G.hand then
			
			local count = 0
			for i, v in ipairs(G.hand.highlighted) do
				if not v.debuff then count = count+1 end
			end
			card.ability.res_active.cost = count
			
		end
	end,
	check_for_unlock = function(self, args)
		if not args.type == 'min_hand_size' then print(args.type) end
		if args.type == 'modify_deck' and G.GAME.round and G.GAME.round>0 and #G.playing_cards>0 and not Mallatro.feri_unlock_exclude[G.GAME.selected_back.effect.center.key] then
			local suit = G.playing_cards[1].config.card.suit
			for _, playing_card in ipairs(G.playing_cards or {}) do
				if not playing_card:is_suit(suit,true) or playing_card.config.card.suit ~= suit then -- Checks actual suit whilst checking for stuff like stone cards
					print(("found %s when looking for %s"):format(playing_card.config.card.suit,suit))
					return false
				end
			end
			return true
		end
		return false
	end,
	unlocked = false
}