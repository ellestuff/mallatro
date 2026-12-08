Mallatro = {
	data = SMODS.current_mod,
	card_obscured = function(card)
		return not card.config.center.discovered and (card.ability.consumeable or card.config.center.unlocked) and not card.bypass_discovery_center
	end,
	custom_card_areas = {},
	custom_collection_tabs = {},
	resident_sets = {},
	resident_sets_ordered = {},
	
	get_by_sortid = function(id) -- copied from entropy lol
		for i, v in pairs(G.jokers.cards) do
			if v.sort_id == id then return v end
		end
	end,
	should_skip_shop = function()
		return #SMODS.find_card('res_mall_rebecca')>0 -- becca's currently shelved but this is for when she gets into the game properly
	end
}

for _, v in ipairs{ -- Lib
	"assets",
	"resident",
	--"status", -- once there are more cards that need statuses
	--"overlay_shop" -- once becca is being worked on
} do
	assert(SMODS.load_file("lib/"..v..".lua"))()
end

for _, v in ipairs{ -- Residents
	"chloe",
	"furry",
	"cheshire",
	"sarah",
	"sophie",
	"41",
	"feri",
	"drago",
} do
	assert(SMODS.load_file("content/residents/"..v..".lua"))()
end

for _, v in ipairs{ -- Other content
	"consumables",
	"jokers",
} do
	assert(SMODS.load_file("content/"..v..".lua"))()
end

function Mallatro.data.custom_card_areas(game)
	for _,v in pairs(Mallatro.custom_card_areas) do
		v(game)
	end
end

function Mallatro.data.custom_collection_tabs()
	local tabs = {}
	for _,v in pairs(Mallatro.custom_collection_tabs) do
		tabs[#tabs+1] = v()
	end
	return tabs
end

function Mallatro.data.calculate(self,context)
	for _, card in ipairs(G.mall_resident_area.cards) do
		if card.ability.res_active and (card.ability.res_active.round and (context.main_eval and context.end_of_round) or (not card.ability.res_active.round and context.after)) then
			Mallatro.ease_charges(card,card.ability.res_active.gain)
		end
	end
end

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