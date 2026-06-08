local item_sounds = require("__base__.prototypes.item_sounds")

local function make_reactor_item(name, order, icon)
  return {
    type = "item",
    name = name,
    icon = icon,
    icon_size = 64,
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

local function make_placeable_item(name, subgroup, order, icon, stack_size)
  return {
    type = "item",
    name = name,
    icon = icon,
    subgroup = subgroup,
    order = order,
    inventory_move_sound = item_sounds.metal_large_inventory_move,
    pick_sound = item_sounds.metal_large_inventory_pickup,
    drop_sound = item_sounds.metal_large_inventory_move,
    place_result = name,
    stack_size = stack_size or 20
  }
end

local function make_material_item(name, subgroup, order, icon, stack_size)
  return {
    type = "item",
    name = name,
    icon = icon,
    subgroup = subgroup,
    order = order,
    inventory_move_sound = item_sounds.resource_inventory_move,
    pick_sound = item_sounds.resource_inventory_pickup,
    drop_sound = item_sounds.resource_inventory_move,
    stack_size = stack_size or 100
  }
end

local function make_fuel_assembly(name, order, icon, fuel_value)
  return {
    type = "item",
    name = name,
    icon = icon,
    subgroup = "intermediate-product",
    order = order,
    inventory_move_sound = item_sounds.fuel_cell_inventory_move,
    pick_sound = item_sounds.fuel_cell_inventory_pickup,
    drop_sound = item_sounds.fuel_cell_inventory_move,
    fuel_category = "nuclear",
    fuel_value = fuel_value,
    burnt_result = "fk-hot-spent-fuel-assembly",
    stack_size = 10
  }
end

data:extend({
  make_reactor_item(
    "fk-swr-reactor",
    "f[nuclear-energy]-a[fk-swr-reactor]",
    "__Factorio_Kernkraftwerk__/graphics/icons/swr-reactor.png"
  ),
  make_reactor_item(
    "fk-dwr-reactor",
    "f[nuclear-energy]-b[fk-dwr-reactor]",
    "__Factorio_Kernkraftwerk__/graphics/icons/dwr-reactor.png"
  ),
  make_placeable_item(
    "fk-radioactive-steam-turbine",
    "energy",
    "f[nuclear-energy]-d[fk-radioactive-steam-turbine]",
    "__base__/graphics/icons/steam-turbine.png",
    10
  ),
  make_placeable_item(
    "fk-reactor-interface",
    "circuit-network",
    "b[combinators]-d[fk-reactor-interface]",
    "__base__/graphics/icons/constant-combinator.png",
    20
  ),
  make_placeable_item(
    "fk-dwr-coolant-loop",
    "production-machine",
    "e[fk-nuclear]-a0[fk-dwr-coolant-loop]",
    "__base__/graphics/icons/pipe-to-ground.png"
  ),
  make_placeable_item(
    "fk-swr-core-loop",
    "production-machine",
    "e[fk-nuclear]-a1[fk-swr-core-loop]",
    "__base__/graphics/icons/pipe.png"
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
  make_material_item(
    "fk-yellowcake",
    "intermediate-product",
    "n[fk-fuel-cycle]-a[fk-yellowcake]",
    "__base__/graphics/icons/uranium-ore.png"
  ),
  make_material_item(
    "fk-uf6-cylinder",
    "intermediate-product",
    "n[fk-fuel-cycle]-b[fk-uf6-cylinder]",
    "__base__/graphics/icons/fluid/sulfuric-acid.png",
    50
  ),
  make_material_item(
    "fk-uo2-powder",
    "intermediate-product",
    "n[fk-fuel-cycle]-c[fk-uo2-powder]",
    "__base__/graphics/icons/uranium-238.png"
  ),
  make_material_item(
    "fk-fuel-pellet",
    "intermediate-product",
    "n[fk-fuel-cycle]-d[fk-fuel-pellet]",
    "__base__/graphics/icons/uranium-235.png"
  ),
  make_material_item(
    "fk-zircaloy-tube",
    "intermediate-product",
    "n[fk-fuel-cycle]-e[fk-zircaloy-tube]",
    "__base__/graphics/icons/pipe.png"
  ),
  make_material_item(
    "fk-fuel-rod",
    "intermediate-product",
    "n[fk-fuel-cycle]-f[fk-fuel-rod]",
    "__base__/graphics/icons/uranium-fuel-cell.png",
    50
  ),
  make_fuel_assembly(
    "fk-dwr-fuel-assembly",
    "n[fk-fuel-cycle]-g[fk-dwr-fuel-assembly]",
    "__base__/graphics/icons/uranium-fuel-cell.png",
    "16GJ"
  ),
  make_fuel_assembly(
    "fk-swr-fuel-assembly",
    "n[fk-fuel-cycle]-h[fk-swr-fuel-assembly]",
    "__Factorio_Kernkraftwerk__/graphics/icons/rbmk-reactor.png",
    "14GJ"
  ),
  make_material_item(
    "fk-hot-spent-fuel-assembly",
    "intermediate-product",
    "n[fk-waste]-a[fk-hot-spent-fuel-assembly]",
    "__base__/graphics/icons/depleted-uranium-fuel-cell.png",
    10
  ),
  make_material_item(
    "fk-cooled-spent-fuel-assembly",
    "intermediate-product",
    "n[fk-waste]-b[fk-cooled-spent-fuel-assembly]",
    "__base__/graphics/icons/depleted-uranium-fuel-cell.png",
    10
  ),
  make_material_item(
    "fk-empty-cask",
    "intermediate-product",
    "n[fk-waste]-c[fk-empty-cask]",
    "__base__/graphics/icons/storage-tank.png",
    10
  ),
  make_material_item(
    "fk-loaded-cask",
    "intermediate-product",
    "n[fk-waste]-d[fk-loaded-cask]",
    "__base__/graphics/icons/storage-tank.png",
    10
  ),
  make_material_item(
    "fk-uranium-product",
    "intermediate-product",
    "n[fk-reprocessing]-a[fk-uranium-product]",
    "__base__/graphics/icons/uranium-238.png"
  ),
  make_material_item(
    "fk-plutonium-product",
    "intermediate-product",
    "n[fk-reprocessing]-b[fk-plutonium-product]",
    "__base__/graphics/icons/atomic-bomb.png",
    50
  ),
  make_material_item(
    "fk-ilw-package",
    "intermediate-product",
    "n[fk-reprocessing]-c[fk-ilw-package]",
    "__base__/graphics/icons/hazard-concrete.png",
    50
  ),
  make_material_item(
    "fk-hlw-glass",
    "intermediate-product",
    "n[fk-reprocessing]-d[fk-hlw-glass]",
    "__base__/graphics/icons/refined-concrete.png",
    50
  ),
  make_fuel_assembly(
    "fk-mox-fuel-assembly",
    "n[fk-fuel-cycle]-i[fk-mox-fuel-assembly]",
    "__base__/graphics/icons/atomic-bomb.png",
    "18GJ"
  ),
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
  make_placeable_item(
    "fk-steam-generator",
    "production-machine",
    "e[fk-nuclear]-a[fk-steam-generator]",
    "__base__/graphics/icons/boiler.png"
  ),
  make_placeable_item(
    "fk-pressurizer",
    "production-machine",
    "e[fk-nuclear]-b[fk-pressurizer]",
    "__base__/graphics/icons/storage-tank.png"
  ),
  make_placeable_item(
    "fk-moisture-separator",
    "production-machine",
    "e[fk-nuclear]-c[fk-moisture-separator]",
    "__base__/graphics/icons/chemical-plant.png"
  ),
  make_placeable_item(
    "fk-suppression-pool",
    "production-machine",
    "e[fk-nuclear]-d[fk-suppression-pool]",
    "__base__/graphics/icons/storage-tank.png"
  ),
  make_placeable_item(
    "fk-eccs-pump",
    "production-machine",
    "e[fk-nuclear]-e[fk-eccs-pump]",
    "__base__/graphics/icons/pump.png"
  ),
  make_placeable_item(
    "fk-spent-fuel-pool",
    "production-machine",
    "e[fk-nuclear]-f[fk-spent-fuel-pool]",
    "__base__/graphics/icons/fluid/water.png"
  ),
  make_placeable_item(
    "fk-cask-loading-station",
    "production-machine",
    "e[fk-nuclear]-g[fk-cask-loading-station]",
    "__base__/graphics/icons/train-stop.png"
  ),
  make_placeable_item(
    "fk-dry-cask-storage",
    "production-machine",
    "e[fk-nuclear]-h[fk-dry-cask-storage]",
    "__base__/graphics/icons/steel-chest.png"
  ),
  make_placeable_item(
    "fk-hot-cell",
    "production-machine",
    "e[fk-nuclear]-i[fk-hot-cell]",
    "__base__/graphics/icons/chemical-plant.png"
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
