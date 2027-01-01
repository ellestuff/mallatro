SMODS.Consumable{
	key = "battery",
	set = "Tarot",
	atlas = "consumables",
	pos = {x=0,y=0},
	use = function(self, card, area, copier)
		G.E_MANAGER:add_event(Event({
			trigger = 'after',
			delay = 0.4,
			func = function()
				for _, v in ipairs(G.mall_resident_area.cards) do
					Mallatro.ease_charges(v,v.ability.res_active.max,nil,true)
				end
				
				play_sound('mall_charge_max',1.4,.8)
				card:juice_up(0.3, 0.5)
				return true
			end
		}))
	end,
	can_use = function(self, card)
		for _, v in ipairs(G.mall_resident_area.cards) do
			if v.ability.res_active then return true end
		end
		return false
	end,
	in_pool = function(self)
		for _, v in ipairs(G.mall_resident_area.cards) do
			if v.ability.res_active and v.ability.res_active.charges < Mallatro.max_charges(v) then return true end
		end
		return false
	end
}

SMODS.Consumable{
	key = "rejuvenation",
	set = "Spectral",
	atlas = "consumables",
	pos = {x=1,y=0},
	config = {extra = {charges = 1}},
	loc_vars = function(self, info_queue, card)
		return { vars = { SMODS.signed(card.ability.extra.charges), SMODS.signed(-(G.GAME.mall_rejuvenation_minus or 1)) } }
	end,
	use = function(self, card, area, copier)
		G.E_MANAGER:add_event(Event({
			trigger = 'after',
			delay = 0.4,
			func = function()
				for _, v in ipairs(G.mall_resident_area.cards) do
					if v.ability.res_active then
						G.E_MANAGER:add_event(Event({
							trigger = 'ease',
							blockable = false,
							ref_table = v.ability.res_active,
							ref_value = 'max',
							ease_to = v.ability.res_active.max + card.ability.extra.charges,
							delay = 0.4,
							timer = "REAL",
							ease = "quad"
						}))
					end
				end

				G.GAME.mall_rejuvenation_minus = G.GAME.mall_rejuvenation_minus or 1
				G.hand:change_size(-G.GAME.mall_rejuvenation_minus)
				G.GAME.mall_rejuvenation_minus = G.GAME.mall_rejuvenation_minus + 1

				card:juice_up(0.3, 0.5)
				play_sound('mall_charge_up')
				return true
			end
		}))
	end,
	can_use = function(self, card)
		for _, v in ipairs(G.mall_resident_area.cards) do
			if v.ability.res_active then return true end
		end
		return false
	end,
	in_pool = function(self)
		for _, v in ipairs(G.mall_resident_area.cards) do
			if v.ability.res_active then return true end
		end
		return false
	end
}

-- I coded all the admin stuff on new years night bc I wanted to overscope :333
SMODS.Consumable{
	key='administrator',
	set='Spectral',
	atlas = "consumables",
	soul_set = 'mall_Resident',
	pos = {x=2,y=0},
	hidden = true,
	loc_vars = function(self,info_queue,card)
		if G.mall_resident_area then
			for _, v in ipairs(G.mall_resident_area.cards) do
				if not v.ability.mall_administrator then
					local loc_vars = v.config.center:loc_vars({},v) or {vars={}}
					loc_vars.vars = loc_vars.vars or {}
					loc_vars.vars[-1] = localize{set='mall_Resident',type='name_text',key=v.config.center_key, vars = loc_vars.vars}

					local error = localize{set='mall_Admins',type='name_text',key=v.config.center_key, vars = loc_vars.vars} == 'ERROR'
					info_queue[#info_queue+1] = {set = 'mall_Admins', key = error and 'error' or v.config.center_key, vars = loc_vars.vars} or nil
				end
			end
		end
		return {}
	end,
	use = function(self, card, area, copier)
		G.E_MANAGER:add_event(Event({
			trigger = 'after',
			delay = 0.4,
			func = function()
				play_sound('timpani')
				res = #G.mall_resident_area.cards == 1 and G.mall_resident_area.cards[1] or G.mall_resident_area.highlighted[1]
				--check_for_unlock { type = 'spawn_legendary' }
				card:juice_up(0.3, 0.5)
				res:juice_up(0.3, 0.5)
				Mallatro.become_admin(res)
				return true
			end
		}))
		delay(0.6)
	end,
	can_use = function(self, card)
		local res = #G.mall_resident_area.cards == 1 and G.mall_resident_area.cards[1] or G.mall_resident_area.highlighted[1]
		return res and not res.ability.mall_administrator and not res.config.center.no_admin
	end,
	in_pool = function(self)
		for _, v in ipairs(G.mall_resident_area.cards) do
			if not v.ability.mall_administrator and not v.config.center.no_admin then return self.unlocked end
		end
		return false
	end,
	unlocked = false,
	check_for_unlock = function(self, args)
		return args.type == "win" and #SMODS.find_card('res_mall_marie')>0
	end
}

local shader = love.graphics.newShader(SMODS.NFS.newFileData(SMODS.current_mod.path ..
	"assets/shaders/admin_spectral.fs"):getString())
SMODS.SpriteStep {
	key = "admin_spectral",
	func = function(self, image, quad, sprite)
		local s = shader--love.keyboard.isDown("lshift") and burn_shader_old or burn_shader
		love.graphics.setShader(s)
		
		local card = sprite.parent or sprite.role.major

		--local w,h = quad:getTextureDimensions()
		--local sw,sh = quad:getViewport()

		--s:send("offset", {w,h,sw,sh})
		s:send("seed", (card.unique_val*100000)%1+math.floor(G.TIMERS.REAL*10))
		--s:send("amp", 1.5+math.sin(G.TIMERS.REAL)*.1)
		--s:send("size", {sprite.scale.x,sprite.scale.y})

		--print(sprite.scale)

		love.graphics.draw(image,quad,0,0)
	end,
	should_apply = function(self, sprite)
		local card = sprite.parent or sprite.role.major
		--return card and card.ability and card.ability.mall_statuses and card.ability.mall_statuses.st_mall_burnt
		return card and card.config and card.config.center_key == 'c_mall_administrator'
	end
}