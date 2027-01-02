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
	end,
	unlock_timer = 30, -- time needed to unlock sophie and riqa
	UIDEF = {}
}

for _, v in ipairs{ -- Lib
	"assets",
	"resident",
	"common_hooks",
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
	"41",
	"marie",
	"sophie",
	"feri",
	"drago",
	"riqa",
} do
	assert(SMODS.load_file("content/residents/"..v..".lua"))()
end

for _, v in ipairs{ -- Other content
	"consumables",
	"jokers",
	"deck",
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
	if G.mall_resident_area then
		for _, card in ipairs(G.mall_resident_area.cards) do
			if card.ability.res_active and (card.ability.res_active.round and (context.main_eval and context.end_of_round) or (not card.ability.res_active.round and context.after)) then
				Mallatro.ease_charges(card,card.ability.res_active.gain)
			end
		end
	end
	
	if context.after then
		for i,v in ipairs(G.playing_cards) do
			if v.edition and v.edition.key == 'e_mall_burnt' then
				G.E_MANAGER:add_event(Event{func=function()
					v:set_edition(nil,false,true)
					v:juice_up()
				return true end})
			end
		end
	end
end
