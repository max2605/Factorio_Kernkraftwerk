local item_sounds = require("__base__.prototypes.item_sounds")

local function make_reactor_item(name, order, icon)
  return {
    type = "item",
    name = name,
    icon = icon,
    subgroup = "energy",
    order = order,
    inventory_move_sound = item_sounds.reactor_inventory_move,
    pick_sound = item_sounds.reactor_inventory_pickup,
    drop_sound = item_sounds.reactor_inventory_move,
    place_result = name,
    stack_size = 10
  }
end

local function make_wall_item(name, order, icons)
  return {
    type = "item",
    name = name,
    icons = icons,
    subgroup = "defensive-structure",
    order = order,
    inventory_move_sound = item_sounds.concrete_inventory_move,
    pick_sound = item_sounds.concrete_inventory_pickup,
    drop_sound = item_sounds.concrete_inventory_move,
    place_result = name,
    stack_size = 100
  }
end

data:extend({
  make_reactor_item(
    "fk-swr-reactor",
    "f[nuclear-energy]-a[fk-swr-reactor]",
    "__Factorio_Kernkraftwerk__/graphics/icons/rbmk-reactor.png"
  ),
  make_reactor_item(
    "fk-dwr-reactor",
    "f[nuclear-energy]-b[fk-dwr-reactor]",
    "__base__/graphics/icons/nuclear-reactor.png"
  ),
  {
    type = "item",
    name = "fk-reactor-control-unit",
    icon = "__base__/graphics/icons/processing-unit.png",
    subgroup = "intermediate-product",
    order = "n[fk-reactor-control-unit]",
    inventory_move_sound = item_sounds.electric_large_inventory_move,
    pick_sound = item_sounds.electric_large_inventory_pickup,
    drop_sound = item_sounds.electric_large_inventory_move,
    stack_size = 50
  },
  {
    type = "item",
    name = "fk-boron-carbide",
    icon = "__base__/graphics/icons/stone-brick.png",
    subgroup = "raw-material",
    order = "c[fk-boron-carbide]",
    inventory_move_sound = item_sounds.resource_inventory_move,
    pick_sound = item_sounds.resource_inventory_pickup,
    drop_sound = item_sounds.resource_inventory_move,
    stack_size = 100
  },
  {
    type = "item",
    name = "fk-lead-plate",
    icon = "__base__/graphics/icons/steel-plate.png",
    subgroup = "raw-material",
    order = "b[fk-lead-plate]",
    inventory_move_sound = item_sounds.metal_large_inventory_move,
    pick_sound = item_sounds.metal_large_inventory_pickup,
    drop_sound = item_sounds.metal_large_inventory_move,
    stack_size = 100
  },
  {
    type = "item",
    name = "fk-lead-shielding-module",
    icon = "__base__/graphics/icons/battery.png",
    subgroup = "equipment",
    order = "g[shield]-a[fk-lead-shielding-module]",
    inventory_move_sound = item_sounds.electric_large_inventory_move,
    pick_sound = item_sounds.electric_large_inventory_pickup,
    drop_sound = item_sounds.electric_large_inventory_move,
    place_as_equipment_result = "fk-lead-shielding-module",
    stack_size = 20
  },
  make_wall_item(
    "fk-lead-wall",
    "a[stone-wall]-b[fk-lead-wall]",
    {
      {icon = "__base__/graphics/icons/wall.png", icon_size = 64, tint = {r = 0.62, g = 0.66, b = 0.70, a = 1}},
      {icon = "__base__/graphics/icons/steel-plate.png", icon_size = 64, scale = 0.34, shift = {8, 8}}
    }
  ),
  make_wall_item(
    "fk-lead-reinforced-concrete-wall",
    "a[stone-wall]-c[fk-lead-reinforced-concrete-wall]",
    {
      {icon = "__base__/graphics/icons/wall.png", icon_size = 64, tint = {r = 0.72, g = 0.74, b = 0.76, a = 1}},
      {icon = "__base__/graphics/icons/concrete.png", icon_size = 64, scale = 0.32, shift = {-8, 8}},
      {icon = "__base__/graphics/icons/steel-plate.png", icon_size = 64, scale = 0.26, shift = {9, -8}}
    }
  ),
  {
    type = "armor",
    name = "fk-reinforced-radiation-suit",
    icon = "__base__/graphics/icons/modular-armor.png",
    subgroup = "armor",
    order = "c[modular-armor]-b[fk-reinforced-radiation-suit]",
    inventory_move_sound = item_sounds.armor_large_inventory_move,
    pick_sound = item_sounds.armor_large_inventory_pickup,
    drop_sound = item_sounds.armor_large_inventory_move,
    stack_size = 1,
    infinite = true,
    equipment_grid = "fk-radiation-suit-grid",
    inventory_size_bonus = 20,
    resistances = {
      {
        type = "physical",
        decrease = 6,
        percent = 25
      },
      {
        type = "fire",
        decrease = 0,
        percent = 30
      },
      {
        type = "fk-alpha-radiation",
        decrease = 10,
        percent = 80
      },
      {
        type = "fk-beta-radiation",
        decrease = 8,
        percent = 65
      },
      {
        type = "fk-gamma-radiation",
        decrease = 2,
        percent = 15
      }
    }
  }
})
