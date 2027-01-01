function Mallatro.create_UIbox_sarah(card)
	local key = SMODS.Suits[card.ability.extra.suit].card_key.."_"..SMODS.Ranks[tostring(card.ability.extra.rank)].card_key

	local c = SMODS.create_card({ key = "c_base", front = key })
	c.no_ui = true
	c.states.drag.can = false

	local suit_o
	for i, v in ipairs(SMODS.Suit.obj_buffer) do
		suit_o = v == card.ability.extra.suit and i or suit_o
	end

	local rank_o
	for i, v in ipairs(SMODS.Rank.obj_buffer) do
		rank_o = v == card.ability.extra.rank and i or rank_o
	end

	local t = {
		{ n = G.UIT.R, config = { minw=4, padding=-.1 }, nodes = {
			{ n = G.UIT.C, config = {padding = .1}, nodes = {
				{ n = G.UIT.C, config = { align = "cm" }, nodes = {{ n=G.UIT.O, config = {object = c} }}},
				{ n = G.UIT.C, config = { padding = -.1}, nodes = {
					{ n = G.UIT.C, config = { padding = .2 }, nodes = {
						{ n = G.UIT.R, config = { colour= G.C.WHITE, r = 0.1, minh=.5, align = 'cm', padding = .1 }, nodes = {
							{ n = G.UIT.R, config = {}, nodes = {
								{ n = G.UIT.T, config = {ref_table = card.ability.extra, ref_value = "suit", scale = .3, colour = G.C.UI.TEXT_DARK, func='mall_sarah_uitext' }},
								{ n = G.UIT.T, config = {text = ' act as ', scale = .3, colour = G.C.UI.TEXT_DARK }},
								{ n = G.UIT.T, config = {ref_table = card.ability.extra, ref_value = "rank", scale = .3, colour = G.C.IMPORTANT }},
								{ n = G.UIT.T, config = {text = 's', scale = .3, colour = G.C.IMPORTANT }}
							}},
							{ n = G.UIT.R, config = {}, nodes = {
								{ n = G.UIT.T, config = {ref_table = card.ability.extra, ref_value = "rank", scale = .3, colour = G.C.IMPORTANT }},
								{ n = G.UIT.T, config = {text = 's', scale = .3, colour = G.C.IMPORTANT }},
								{ n = G.UIT.T, config = {text = ' act as ', scale = .3, colour = G.C.UI.TEXT_DARK }},
								{ n = G.UIT.T, config = {ref_table = card.ability.extra, ref_value = "suit", scale = .3, colour = G.C.UI.TEXT_DARK, func='mall_sarah_uitext' }}
							}},
						}},
						-- create_option_cycle({opt_callback = "mall_sarah_uisuit",
						-- 	options = SMODS.Suit.obj_buffer,
						-- 	current_option = suit_o,
						-- 	w = 3,
						-- 	no_pips = true,
						-- 	scale = 0.8,

						-- 	card = card,
						-- 	display_card = c
						-- }),
						SMODS.GUI.dropdown_select({
							options = SMODS.Suit.obj_buffer,
							close_on_select = true,
							max_menu_h = 4,
							callback = "mall_sarah_uisuit",
							minw = 2,
							display_card = c,
							ref_table = card.ability.extra,
							ref_value = "suit",
							align = "cl",
						}),
						SMODS.GUI.dropdown_select({
							options = SMODS.Rank.obj_buffer,
							close_on_select = true,
							max_menu_h = 4,
							callback = "mall_sarah_uirank",
							minw = 2,
							display_card = c,
							ref_table = card.ability.extra,
							ref_value = "rank",
							align = "cl",
						}),
						-- create_option_cycle({opt_callback = "mall_sarah_uirank",
						-- 	options = SMODS.Rank.obj_buffer,
						-- 	current_option = rank_o,
						-- 	w = 3,
						-- 	no_pips = true,
						-- 	scale = 0.8,

						-- 	card = card,
						-- 	display_card = c
						-- })
						{ n=G.UIT.R, config={align = "cm", minw = 2.5, padding = 0.1, r = 0.1, hover = true, colour = G.C.ORANGE, button = "exit_overlay_menu", shadow = true}, nodes={
							{ n=G.UIT.R, config={align = "cm", padding = 0, no_fill = true}, nodes={
								{ n=G.UIT.T, config={text = "Back", scale = 0.5, colour = G.C.UI.TEXT_LIGHT} }
	}}}}}}}}}}}}}
	return create_UIBox_generic_options({
		no_back = true,
		contents = t
	})
end

function G.FUNCS.mall_sarah_uitext(e)
	e.config.colour = G.C.SUITS[e.config.ref_table[e.config.ref_value]]
end

function G.FUNCS.mall_sarah_uisuit(e)
	G.E_MANAGER:add_event(Event({func = function()
		e.config.args_table.display_card:juice_up(.3,.3)
		SMODS.change_base(e.config.args_table.display_card, e.config.args_table.ref_table.suit)
	return true end}))
end

function G.FUNCS.mall_sarah_uirank(e)
	G.E_MANAGER:add_event(Event({func = function()
		e.config.args_table.display_card:juice_up(.3,.3)
		SMODS.change_base(e.config.args_table.display_card, nil, e.config.args_table.ref_table.rank)
	return true end}))
end

Mallatro.Resident {
	key = 'sarah',
	pos = {x=1,y=1},
	config = { res_active = {max=1,round=true}, extra = { suit = 'Spades', rank = 'Ace', h_size = -1, xmult = 2 } },
	loc_vars = function(self, info_queue, card)
		return { vars = {
			card.ability.extra.rank,
			card.ability.extra.suit,
			SMODS.signed(card.ability.extra.h_size),
			card.ability.extra.xmult,
			colours = {
				G.C.SUITS[card.ability.extra.suit]
			}
		}, key = card.ability.mall_administrator and self.key.."_admin" or nil}
	end,
	res_active = function(self,card) G.FUNCS.overlay_menu({ definition = Mallatro.create_UIbox_sarah(card) }) end,
	colour = HEX("81cefd"),
	add_to_deck = function(self, card, from_debuff)
        G.hand:change_size(card.ability.extra.h_size)
    end,
	calculate = function(self, card, context)
		if card.ability.mall_administrator and context.individual and context.cardarea == G.play and Mallatro.sarah_is_suit(context.other_card,card.ability.extra.suit) and Mallatro.sarah_get_id(context.other_card) == SMODS.Ranks[card.ability.extra.rank].id then
			return { xmult = card.ability.extra.xmult }
		end
	end,
    remove_from_deck = function(self, card, from_debuff)
        G.hand:change_size(-card.ability.extra.h_size)
    end
}

-- Get actual ID, for use in admin ability
Mallatro.sarah_bypass = false
function Mallatro.sarah_get_id(card)
	local a = Mallatro.sarah_bypass
	Mallatro.sarah_bypass = true
	local r = card:get_id()
	Mallatro.sarah_bypass = a
	return r
end

function Mallatro.sarah_is_suit(card,suit)
	local a = Mallatro.sarah_bypass
	Mallatro.sarah_bypass = true
	local r = card:is_suit(suit)
	Mallatro.sarah_bypass = a
	return r
end

-- Prevents Flush Fives
local during_hand_calc = false
local eph_hook = evaluate_poker_hand
function evaluate_poker_hand(_cards)
	during_hand_calc = true
	local text, loc_disp_text, poker_hands, scoring_hand, disp_text = eph_hook(_cards)
	during_hand_calc = false
	return text, loc_disp_text, poker_hands, scoring_hand, disp_text
end

local gid_hook = Card.get_id
function Card:get_id()
	if not Mallatro.sarah_bypass and not during_hand_calc then
		local r
		-- Sarah
		for i,v in ipairs(SMODS.find_card('res_mall_sarah')) do
			if self:is_suit(v.ability.extra.suit) then
				r = SMODS.Ranks[v.ability.extra.rank].id
			end
		end
		
		return r or gid_hook(self)
	end
	return gid_hook(self)
end

local is_hook = Card.is_suit
function Card:is_suit(suit,...)
	if not Mallatro.sarah_bypass and not during_hand_calc then
		-- Sarah
		for i,v in ipairs(SMODS.find_card('res_mall_sarah')) do
			if SMODS.Ranks[v.ability.extra.rank].id==Mallatro.sarah_get_id(self) then
				return v.ability.extra.suit == suit
			end
		end
		
		return is_hook(self,suit,...)
	end
	return is_hook(self,suit,...)
end