--local req = 5 --unlock idea: win runs with 5 different residents. would need completion stickers on residents though
SMODS.Back{
	key="mall",
	atlas="backs",
	config = { ante_scaling = 2 },
    --unlocked = false,
    loc_vars = function(self, info_queue, back)
        return { vars = { self.config.ante_scaling } }
    end,
}