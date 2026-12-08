Mallatro.Resident{
	key="chloe",
	colour = HEX("fcab66"),
	res_set = "canon",
	pos = {x=1,y=0},
	loc_vars=function(self,info_queue,card)
		info_queue[#info_queue+1] = {set='Other',key='mall_chloe_wikipedia'}
	end
}