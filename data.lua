local space_age_item_sounds = require("__space-age__.prototypes.item_sounds")
local item_effects = require("__space-age__.prototypes.item-effects")
local item_tints = require("__base__.prototypes.item-tints")
local item_sounds = require("__base__.prototypes.item_sounds")
local sounds = require("__base__.prototypes.entity.sounds")
local seconds = 60
local minutes = 60 * seconds

local tree_plant = util.table.deepcopy(data.raw["tree"]["tree-08"])
tree_plant.type = "plant"
tree_plant.name = "space-tree"
tree_plant.localised_name = { "entity-name.space-tree" }
tree_plant.flags = { "placeable-neutral", "placeable-off-grid", "breaths-air" }
tree_plant.hidden_in_factoriopedia = false
tree_plant.factoriopedia_alternative = nil
tree_plant.map_color = { 0.19, 0.39, 0.19, 0.40 }
tree_plant.agricultural_tower_tint = {
	primary = { r = 0.7, g = 1.0, b = 0.2, a = 1 },
	secondary = { r = 0.561, g = 0.613, b = 0.308, a = 1.000 }, -- #8f4f4eff
}
tree_plant.minable = {
	mining_particle = "wooden-particle",
	mining_time = 0.5,
	results = { { type = "item", name = "wood", amount = 5 } },
}
tree_plant.variation_weights = { 1, 1, 1, 1, 1, 1, 1, 1, 0.3, 0.3, 0.0, 0.0 }
tree_plant.growth_ticks = 5 * minutes
tree_plant.surface_conditions = { { property = "pressure", min = 0, max = 0 } } -- only Nauvis (doesn't work yet)
tree_plant.autoplace = {
	probability_expression = 0,
	-- required to show agricultural tower plots
	tile_restriction = {
		"space-station-foundation",
	},
}

data:extend({
	{
		type = "item",
		name = "space-platform-landfill",
		icon = "__space_tree_agriculture__/graphics/landfill.png",
		subgroup = "space-platform",
		order = "a[space-platform-foundation]",
		inventory_move_sound = item_sounds.metal_large_inventory_move,
		pick_sound = item_sounds.metal_large_inventory_pickup,
		drop_sound = item_sounds.metal_large_inventory_move,
		stack_size = 50,
		weight = 20 * kg,
		place_as_tile = {
			result = "space-platform-landfill",
			condition_size = 1,
			condition = { layers = { empty_space = true } },
			invert = true,
		},
	},
	{
		type = "recipe",
		name = "space-platform-landfill",
		energy_required = 10,
		enabled = false,
		category = "crafting",
		allow_productivity = false,
		ingredients = {
			{ type = "item", name = "space-platform-foundation", amount = 1 },
			{ type = "item", name = "landfill", amount = 1 },
		},
		results = { { type = "item", name = "space-platform-landfill", amount = 1 } },
	},
})

data:extend({ tree_plant })

local space_landfill = util.table.deepcopy(data.raw["tile"]["landfill"])
space_landfill.name = "space-platform-landfill"
space_landfill.max_health = 25
space_landfill.weight = 200
space_landfill.minable = { mining_time = 0.5, result = "space-platform-landfill" }
data:extend({ space_landfill })

data:extend({
	{
		type = "item",
		name = "space-tree-seed",
		icon = "__space_tree_agriculture__/graphics/tree-seed.png",
		subgroup = "agriculture-processes",
		localised_name = { "item-name.space-tree-seed" },
		order = "b[agriculture]-a[space-tree-seed]",
		plant_result = "space-tree",
		place_result = "space-tree",
		inventory_move_sound = space_age_item_sounds.agriculture_inventory_move,
		pick_sound = space_age_item_sounds.agriculture_inventory_pickup,
		drop_sound = space_age_item_sounds.agriculture_inventory_move,
		stack_size = 10,
		weight = 10 * kg,
		fuel_category = "chemical",
		fuel_value = "4MJ",
	},
	{
		type = "recipe",
		name = "space-tree-seed",
		category = "organic-or-assembling",
		subgroup = "nauvis-agriculture",
		order = "a[seeds]-a[wood-processing]",
		enabled = false,
		allow_productivity = true,
		energy_required = 2,
		ingredients = {
			{ type = "item", name = "wood", amount = 1 },
			--{ type = "item", name = "iron-ore", amount = 1 },
		},
		surface_conditions = { -- tree seeds can only be planted in space
			{
				property = "pressure",
				min = 0,
				max = 0,
			},
		},
		results = {
			{ type = "item", name = "space-tree-seed", amount = 1 },
		},
		auto_recycle = false,
		crafting_machine_tint = {
			primary = { r = 0.442, g = 0.205, b = 0.090, a = 1.000 }, -- #703416ff
			secondary = { r = 1.000, g = 0.500, b = 0.000, a = 1.000 }, -- #ff7f00ff
		},
	},
})

data:extend({
	{
		type = "technology",
		name = "space-tree-seeding",
		icon = "__space-age__/graphics/technology/tree-seeding.png",
		icon_size = 256,
		effects = {
			{
				type = "unlock-recipe",
				recipe = "space-tree-seed",
			},

			{
				type = "unlock-recipe",
				recipe = "space-platform-landfill",
			},
		},
		prerequisites = { "agricultural-science-pack", "tree-seeding" },
		unit = {
			count = 1000,
			ingredients = {
				{ "automation-science-pack", 1 },
				{ "logistic-science-pack", 1 },
				{ "chemical-science-pack", 1 },
				{ "space-science-pack", 1 },
				{ "agricultural-science-pack", 1 },
			},
			time = 60,
		},
	},
})

local agricultural_tower = data.raw["agricultural-tower"]["agricultural-tower"]
if agricultural_tower and agricultural_tower.surface_conditions then
	for _, condition in pairs(agricultural_tower.surface_conditions) do
		if condition.property == "pressure" then
			if condition.min > 0 then
				condition.min = 0
			end
		end
	end
end
