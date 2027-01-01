
-- Get base scoring values
Mallatro.scoring_bases = {}
local gmm_hook = Game.main_menu
function Game:main_menu(cc)
	local card = Card(0,0,0,0,nil, G.P_CENTERS.c_base)
	Mallatro.scoring_bases = SMODS.shallow_copy(card.ability)
	card:remove()
	
	return gmm_hook(self,cc)
end

function Mallatro.get_scoring_val_base(amount,card,effect,key)
	return amount
end

function Mallatro.get_scoring_val_mult(amount,card,effect,key)
	local feris = SMODS.find_card("res_mall_feri")
	local a = 1
	for _, feri in ipairs(feris) do
		a = a * feri.ability.extra.suitx[card.config.card.suit]
	end
	return a
end

local cie_hook = SMODS.calculate_individual_effect
function SMODS.calculate_individual_effect(effect, scored_card, key, amount, from_edition)
	if scored_card and (scored_card.config.center.set == "Default" or scored_card.config.center.set == "Enhanced") and key~= "message" then
		local base = Mallatro.scoring_bases[key] or 0

		local add = type(amount)=="number" and Mallatro.get_scoring_val_base(amount,scored_card,effect,key) or amount
		local mult = type(amount)=="number" and ((add or 0)-base)*Mallatro.get_scoring_val_mult(add,scored_card,effect,key)+base or add
		
		pcall(function ()	
			if effect.message then
				effect.message = effect.message:gsub(amount,mult)
			end
		end)
		
		amount = mult
	end

	return cie_hook(effect, scored_card, key, amount, from_edition)
end

-- use consumable check_for_unlock type
local uc_hook = G.FUNCS.use_card
function G.FUNCS.use_card(e)
	uc_hook(e)
	check_for_unlock{type='mall_use_consumable',card=e.config.ref_table}
end

-- add certain unlock-related variables to the run
local igo_hook = Game.init_game_object
function Game:init_game_object()
	local g = igo_hook(self)

	g.mall_timer = 0
	g.mall_rerolls = 0
	return g
end

local rs_hook = G.FUNCS.reroll_shop
function G.FUNCS.reroll_shop(e)
	rs_hook(e)
	G.GAME.mall_rerolls = G.GAME.mall_rerolls + 1
	check_for_unlock{type='mall_reroll'}
end

local cu_hook = Card.update
function Card:update(dt)
	if self.ability.set == 'mall_Resident' and not self.sticker_run then 
        self.sticker_run = get_joker_win_sticker(self.config.center) or 'NONE'
    end

	cu_hook(self, dt)
end

local ps_hook = G.FUNCS.profile_select
function G.FUNCS.profile_select(e)
	if Mallatro.data.config.first_time_disclaimer then
		Mallatro.data.config.first_time_disclaimer = false
		G.FUNCS.overlay_menu{ definition = Mallatro.UIDEF.unlock_all_disclaimer() }
	else
		ps_hook(e)
	end
end

function Mallatro.UIDEF.unlock_all_disclaimer()
	local text = {}
	local text_lines = {}
	localize({type="descriptions", set="Other", key='mall_unlock_all_disclaimer', nodes=text, default_col=G.C.UI.TEXT_LIGHT})
	for i, line in ipairs(text) do text_lines[#text_lines+1] = {n = G.UIT.R, config = {align = i==#text and "cr" or "cl", padding = -0.05}, nodes = line} end

	local card = Card(G.ROOM.T.x,G.ROOM.T.y,G.CARD_W,G.CARD_H,nil,G.P_CENTERS.j_joker, { bypass_discovery_center = true, bypass_discovery_ui = true })
	card.no_ui = true
	card.states.drag.can = false
	card.children.center.atlas = G.ASSET_ATLAS.mall_res_locked
	card.children.center:set_sprite_pos{x=0,y=0}

	local t = {{n=G.UIT.R,config={padding = -0.2},nodes = {
		{n=G.UIT.R,config={align='cm'},nodes={
			{ n=G.UIT.R, config={align = "cm"}, nodes={
				{ n=G.UIT.R, config={align = "cl", padding = 0.2, r=.1,colour=G.C.BLACK}, nodes={
					{n=G.UIT.T,config={text=localize{set='Other',key='mall_unlock_all_disclaimer',type='name_text'},colour=G.C.UI.TEXT_LIGHT,scale=.6}}}}}},
			{ n=G.UIT.R, config={align = "cm", padding = 0.2}, nodes={
				{ n=G.UIT.C, config={align = "cm", padding = 0.2, r=.1,colour=G.C.BLACK}, nodes=text_lines},
				{ n=G.UIT.C, config={align = "cm"}, nodes={
					{ n=G.UIT.R, config={align = "cm", padding = 0.1}, nodes={
						{ n=G.UIT.R, config={align = "cm"}, nodes={{n=G.UIT.O,config={object=card}}}},
						{ n=G.UIT.R, config={align = "cm"}, nodes={{n=G.UIT.T,config={text=localize('mall_disclaimer_silly'),colour=G.C.UI.TEXT_LIGHT,scale=.4}}}},
						{ n=G.UIT.R, config={align = "cm"}, nodes={{n=G.UIT.T,config={text=localize('b_mall_residents'),colour=G.C.UI.TEXT_LIGHT,scale=.4}}}},
		}}}}}}}},
		{ n=G.UIT.R, config={align = "cm", padding = 0.3}, nodes={
			{ n=G.UIT.C, config={align = "cm", minw = 3.5, padding = 0.1, r = 0.1, hover = true, colour = G.C.BLUE, button = "profile_select", shadow = true}, nodes={
				{ n=G.UIT.R, config={align = "cm", padding = 0, no_fill = true}, nodes={
					{ n=G.UIT.T, config={text = localize('b_mall_continue'), scale = 0.5, colour = G.C.UI.TEXT_LIGHT} }}}}},
			{ n=G.UIT.C, config={align = "cm", minw = 3.5, padding = 0.1, r = 0.1, hover = true, colour = G.C.ORANGE, button = "exit_overlay_menu", shadow = true}, nodes={
				{ n=G.UIT.R, config={align = "cm", padding = 0, no_fill = true}, nodes={
					{ n=G.UIT.T, config={text = localize('b_back'), scale = 0.5, colour = G.C.UI.TEXT_LIGHT}}
	}}}}}}}}}
 
	return create_UIBox_generic_options{contents = t, no_back = true}
end
