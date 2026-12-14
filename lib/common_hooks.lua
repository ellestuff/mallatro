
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