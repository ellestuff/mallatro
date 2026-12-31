Mallatro.Resident{
	key="chloe",
	colour = HEX("fcab66"),
	res_set = "canon",
	pos = {x=1,y=0},
	loc_vars=function(self,info_queue,card)
		if math.random(1,1000)==1 then -- would be an inappropriate place to use pseudorandom, as this isn't run-based
			info_queue[#info_queue+1] = {set='Other',key='mall_chloe_wikipedia'}
		end
	end,
	no_admin = true
}