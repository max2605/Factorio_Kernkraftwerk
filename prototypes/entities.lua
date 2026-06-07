local function make_reactor(name, localised_name, consumption, max_temperature, order, icon)
  local reactor = table.deepcopy(data.raw.reactor["nuclear-reactor"])
  reactor.name = name
  reactor.localised_name = localised_name
  reactor.icon = icon
  reactor.minable = {
    mining_time = 1,
    result = name
  }
  reactor.consumption = consumption
  reactor.max_health = 650
  reactor.heating_radius = 4
  reactor.energy_source.fuel_category = nil
  reactor.energy_source.fuel_categories = {"nuclear"}
  reactor.energy_source.effectivity = 1
  reactor.heat_buffer.max_temperature = max_temperature
  reactor.heat_buffer.specific_heat = "12MJ"
  reactor.neighbour_bonus = 0.35
  reactor.order = order
  return reactor
end

local function make_wall(name, localised_name, max_health, mining_time, result, map_color, resistances)
  local wall = table.deepcopy(data.raw.wall["stone-wall"])
  wall.name = name
  wall.localised_name = localised_name
  wall.minable = {
    mining_time = mining_time,
    result = result
  }
  wall.max_health = max_health
  wall.map_color = map_color
  wall.resistances = resistances
  return wall
end

local function make_nuclear_machine(name, localised_name, order, icon, health, speed, energy_usage)
  local machine = table.deepcopy(data.raw["assembling-machine"]["chemical-plant"])
  machine.name = name
  machine.localised_name = localised_name
  machine.icon = icon
  machine.minable = {
    mining_time = 0.6,
    result = name
  }
  machine.max_health = health
  machine.crafting_categories = {"fk-nuclear-operation"}
  machine.crafting_speed = speed
  machine.energy_usage = energy_usage
  machine.module_slots = 0
  machine.allowed_effects = {}
  machine.order = order
  return machine
end

local function make_reactor_interface()
  local interface = table.deepcopy(data.raw["constant-combinator"]["constant-combinator"])
  interface.name = "fk-reactor-interface"
  interface.localised_name = {"entity-name.fk-reactor-interface"}
  interface.icon = "__base__/graphics/icons/constant-combinator.png"
  interface.minable = {
    mining_time = 0.2,
    result = "fk-reactor-interface"
  }
  interface.max_health = 180
  interface.order = "b[combinators]-d[fk-reactor-interface]"
  return interface
end

data:extend({
  make_reactor(
    "fk-swr-reactor",
    {"entity-name.fk-swr-reactor"},
    "60MW",
    900,
    "f[nuclear-energy]-a[fk-swr-reactor]",
    "__Factorio_Kernkraftwerk__/graphics/icons/rbmk-reactor.png"
  ),
  make_reactor(
    "fk-dwr-reactor",
    {"entity-name.fk-dwr-reactor"},
    "120MW",
    1050,
    "f[nuclear-energy]-b[fk-dwr-reactor]",
    "__base__/graphics/icons/nuclear-reactor.png"
  ),
  make_reactor_interface(),
  make_nuclear_machine(
    "fk-dwr-coolant-loop",
    {"entity-name.fk-dwr-coolant-loop"},
    "e[fk-nuclear]-a0[fk-dwr-coolant-loop]",
    "__base__/graphics/icons/pipe-to-ground.png",
    420,
    1.2,
    "900kW"
  ),
  make_nuclear_machine(
    "fk-swr-core-loop",
    {"entity-name.fk-swr-core-loop"},
    "e[fk-nuclear]-a1[fk-swr-core-loop]",
    "__base__/graphics/icons/pipe.png",
    420,
    1.2,
    "900kW"
  ),
  make_wall(
    "fk-lead-wall",
    {"entity-name.fk-lead-wall"},
    520,
    0.35,
    "fk-lead-wall",
    {r = 0.55, g = 0.58, b = 0.62},
    {
      {type = "physical", decrease = 5, percent = 45},
      {type = "explosion", decrease = 15, percent = 35},
      {type = "fire", percent = 80},
      {type = "fk-gamma-radiation", decrease = 25, percent = 85}
    }
  ),
  make_wall(
    "fk-lead-reinforced-concrete-wall",
    {"entity-name.fk-lead-reinforced-concrete-wall"},
    720,
    0.5,
    "fk-lead-reinforced-concrete-wall",
    {r = 0.45, g = 0.46, b = 0.48},
    {
      {type = "physical", decrease = 8, percent = 55},
      {type = "explosion", decrease = 25, percent = 45},
      {type = "fire", percent = 90},
      {type = "fk-gamma-radiation", decrease = 22, percent = 75},
      {type = "fk-neutron-radiation", decrease = 8, percent = 35}
    }
  ),
  make_nuclear_machine(
    "fk-steam-generator",
    {"entity-name.fk-steam-generator"},
    "e[fk-nuclear]-a[fk-steam-generator]",
    "__base__/graphics/icons/boiler.png",
    450,
    1.0,
    "1.5MW"
  ),
  make_nuclear_machine(
    "fk-pressurizer",
    {"entity-name.fk-pressurizer"},
    "e[fk-nuclear]-b[fk-pressurizer]",
    "__base__/graphics/icons/storage-tank.png",
    500,
    0.75,
    "900kW"
  ),
  make_nuclear_machine(
    "fk-moisture-separator",
    {"entity-name.fk-moisture-separator"},
    "e[fk-nuclear]-c[fk-moisture-separator]",
    "__base__/graphics/icons/chemical-plant.png",
    400,
    1.2,
    "1.1MW"
  ),
  make_nuclear_machine(
    "fk-suppression-pool",
    {"entity-name.fk-suppression-pool"},
    "e[fk-nuclear]-d[fk-suppression-pool]",
    "__base__/graphics/icons/storage-tank.png",
    650,
    0.65,
    "700kW"
  ),
  make_nuclear_machine(
    "fk-eccs-pump",
    {"entity-name.fk-eccs-pump"},
    "e[fk-nuclear]-e[fk-eccs-pump]",
    "__base__/graphics/icons/pump.png",
    350,
    1.4,
    "1.2MW"
  ),
  make_nuclear_machine(
    "fk-spent-fuel-pool",
    {"entity-name.fk-spent-fuel-pool"},
    "e[fk-nuclear]-f[fk-spent-fuel-pool]",
    "__base__/graphics/icons/fluid/water.png",
    650,
    0.5,
    "1MW"
  ),
  make_nuclear_machine(
    "fk-cask-loading-station",
    {"entity-name.fk-cask-loading-station"},
    "e[fk-nuclear]-g[fk-cask-loading-station]",
    "__base__/graphics/icons/train-stop.png",
    550,
    0.75,
    "800kW"
  ),
  make_nuclear_machine(
    "fk-dry-cask-storage",
    {"entity-name.fk-dry-cask-storage"},
    "e[fk-nuclear]-h[fk-dry-cask-storage]",
    "__base__/graphics/icons/steel-chest.png",
    900,
    0.25,
    "250kW"
  ),
  make_nuclear_machine(
    "fk-hot-cell",
    {"entity-name.fk-hot-cell"},
    "e[fk-nuclear]-i[fk-hot-cell]",
    "__base__/graphics/icons/chemical-plant.png",
    700,
    0.8,
    "2MW"
  )
})
