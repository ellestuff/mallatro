local target = 20
Mallatro.Resident{
	key="drago",
	colour = HEX("c287d1"),
	res_set = "cameo",
	pos = {x=2,y=2},
	config = {res_active = {max=5}, extra={cons=1,joker_slots=-1}},
	loc_vars = function(self,info_queue,card)
		return {vars={
			SMODS.signed(card.ability.extra.cons),
			SMODS.signed(card.ability.extra.joker_slots),
	}}end,
	locked_loc_vars = function(self,info_queue,card)
		return {vars={target}}end,
	res_can_active = function(self,card)
		return #G.consumeables.cards > 0
	end,
	add_to_deck = function(self, card, from_debuff)
        G.jokers.config.card_limit = G.jokers.config.card_limit + card.ability.extra.joker_slots
        G.consumeables.config.card_limit = G.consumeables.config.card_limit + card.ability.extra.cons
    end,
    remove_from_deck = function(self, card, from_debuff)
        G.jokers.config.card_limit = G.jokers.config.card_limit - card.ability.extra.joker_slots
        G.consumeables.config.card_limit = G.consumeables.config.card_limit - card.ability.extra.cons
    end,
	res_active = function(self, card)
		for i, v in ipairs(G.consumeables.cards) do
			G.E_MANAGER:add_event(Event{trigger="after",delay=.2,func=function()
				v:set_ability(SMODS.poll_object{set=v.config.center.set,allow_duplicates=true})
				v:juice_up()
				play_sound('tarot1')
			return true end})
		end
		card:juice_up()
	end,
	check_for_unlock = function(self,args)
		if args.type ~= 'mall_use_consumable' then
			local count = 0
			for _,v in pairs(G.GAME.consumeable_usage) do
				count = count + v.count
			end
			return count >= target
		end
		return false
	end,
	unlocked = false
}