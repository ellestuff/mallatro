local req = 5
SMODS.Back{
	key="mall",
	atlas="backs",
	config = { joker_slot = -1 },
    --unlocked = false,
    loc_vars = function(self, info_queue, back)
        return { vars = { self.config.joker_slot } }
    end,
    locked_loc_vars = function(self, info_queue, back)
        return { vars = { req } }
    end,
    check_for_unlock = function(self,args)
		local count = 0
        for k, v in pairs(G.PROFILES[G.SETTINGS.profile].joker_usage) do
            if G.P_CENTERS[k] and G.P_CENTERS[k].set == 'mall_Resident' and #v.wins>0 and k~="res_mall_chloe" then
                count = count + 1
            end
        end
		
		return args.type == 'win' and count>=req
	end,
    unlocked = false
}