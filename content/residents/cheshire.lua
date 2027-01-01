local unlock_cards = 30
Mallatro.Resident{
	key="cheshire",
	colour = HEX("a57abf"),
	res_set = "canon",
	pos = {x=3,y=0},
	config = {res_active = {max=3,charges=0,cost=0}, extra={discards=-1, count = 0, xmult_mod = .1}},
	loc_vars = function(self,info_queue,card)
		return {vars={SMODS.signed(card.ability.extra.discards), card.ability.extra.xmult_mod, card.ability.extra.count*card.ability.extra.xmult_mod+1}, key = card.ability.mall_administrator and self.key.."_admin" or nil}
	end,
	locked_loc_vars = function(self,info_queue,card)
		return {vars={unlock_cards}}
	end,
	res_can_active = function(self,card)
		return #G.hand.highlighted > 0
	end,
	res_active = function(self, card)
		local targets = G.hand.highlighted
		SMODS.destroy_cards(targets)
		card:juice_up()
		play_sound('slice1')
		SMODS.draw_cards(#targets)
		card.ability.extra.count = card.ability.extra.count + #targets
	end,
	add_to_deck = function(self, card, from_debuff)
		G.GAME.round_resets.discards = G.GAME.round_resets.discards + card.ability.extra.discards
		ease_discard(card.ability.extra.discards)
	end,
	remove_from_deck = function(self, card, from_debuff)
		G.GAME.round_resets.discards = G.GAME.round_resets.discards - card.ability.extra.discards
		ease_discard(-card.ability.extra.discards)
	end,
	update = function(self,card,dt)
		if G.hand then card.ability.res_active.cost = #G.hand.highlighted end
	end,
	check_for_unlock = function(self, args)
		return args.type == "win" and #SMODS.find_card('res_mall_furry')>0 and #G.playing_cards>=unlock_cards
	end,
	calculate = function(self, card, context)
		if context.joker_main and card.ability.mall_administrator and card.ability.extra.count ~= 0 then
			return {
				xmult = card.ability.extra.count*card.ability.extra.xmult_mod+1,
			}
		end
	end,
	unlocked = false,
}

