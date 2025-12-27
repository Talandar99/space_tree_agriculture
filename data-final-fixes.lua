-- allow foundation on pelagos-deepsea
--local landfill = data.raw.item["landfill"]
--if landfill and landfill.place_as_tile and landfill.place_as_tile.tile_condition then
--	table.insert(landfill.place_as_tile.tile_condition, "lava")
--end
--

if mods["lignumis"] then
	local burner_agricultural_tower = data.raw["agricultural-tower"]["burner-agricultural-tower"]
	if burner_agricultural_tower and burner_agricultural_tower.surface_conditions then
		for _, condition in pairs(burner_agricultural_tower.surface_conditions) do
			if condition.property == "pressure" then
				if condition.min > 0 then
					condition.min = 0
				end
			end
		end
	end
end
if mods["pelagos"] then
	local diesel_agricultural_tower = data.raw["agricultural-tower"]["diesel-agricultural-tower"]
	if diesel_agricultural_tower and diesel_agricultural_tower.surface_conditions then
		for _, condition in pairs(diesel_agricultural_tower.surface_conditions) do
			if condition.property == "pressure" then
				if condition.min > 0 then
					condition.min = 0
				end
			end
		end
	end
end

local space_tree = data.raw.plant["space-tree"]
if space_tree then
	space_tree.autoplace = {
		--probability_expression = 0.003,
		probability_expression = 0.000,
		richness_expression = 0,
		tile_restriction = { "space-platform-landfill" },
	}
	space_tree.surface_conditions = {
		{ property = "pressure", min = 0, max = 0 },
	}
end
