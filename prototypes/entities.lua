local function make_reactor_animation(filename)
  return {
    filename = filename,
    width = 512,
    height = 512,
    frame_count = 1,
    scale = 0.25,
    shift = {0, -0.45}
  }
end

local function make_pipeable_reactor(name, localised_name, order, icon, sprite, categories, fluid_boxes)
  local reactor = table.deepcopy(data.raw["assembling-machine"]["chemical-plant"])
  reactor.name = name
  reactor.localised_name = localised_name
  reactor.icon = icon
  reactor.icon_size = 64
  reactor.minable = {
    mining_time = 1,
    result = name
  }
  reactor.max_health = 650
  reactor.crafting_categories = categories
  reactor.crafting_speed = 1
  reactor.energy_usage = "20MW"
  reactor.energy_source = {
    type = "burner",
    fuel_categories = {"nuclear"},
    effectivity = 1,
    fuel_inventory_size = 1,
    burnt_inventory_size = 1,
    emissions_per_minute = {pollution = 0}
  }
  reactor.fluid_boxes = fluid_boxes
  reactor.fluid_boxes_off_when_no_fluid_recipe = false
  reactor.module_slots = 0
  reactor.allowed_effects = {}
  reactor.graphics_set = {
    animation = make_reactor_animation(sprite)
  }
  reactor.order = order
  return reactor
end

local function machine_input_box(position, direction, filter)
  return {
    production_type = "input",
    volume = 200,
    filter = filter,
    pipe_connections = {
      {flow_direction = "input", direction = direction, position = position}
    }
  }
end

local function machine_output_box(position, direction, filter)
  return {
    production_type = "output",
    volume = 200,
    filter = filter,
    pipe_connections = {
      {flow_direction = "output", direction = direction, position = position}
    }
  }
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

local function make_nuclear_machine(name, localised_name, order, icon, health, speed, energy_usage, fluid_boxes)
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
  if fluid_boxes then
    machine.fluid_boxes = fluid_boxes
    machine.fluid_boxes_off_when_no_fluid_recipe = false
  end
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

local function make_radioactive_steam_turbine()
  local turbine = table.deepcopy(data.raw.generator["steam-turbine"])
  turbine.name = "fk-radioactive-steam-turbine"
  turbine.localised_name = {"entity-name.fk-radioactive-steam-turbine"}
  turbine.icon = "__base__/graphics/icons/steam-turbine.png"
  turbine.minable = {
    mining_time = 0.4,
    result = "fk-radioactive-steam-turbine"
  }
  turbine.max_health = 400
  turbine.fluid_box.filter = "fk-wet-radioactive-steam"
  turbine.maximum_temperature = 500
  turbine.order = "f[nuclear-energy]-d[fk-radioactive-steam-turbine]"
  return turbine
end

data:extend({
  make_pipeable_reactor(
    "fk-swr-reactor",
    {"entity-name.fk-swr-reactor"},
    "f[nuclear-energy]-a[fk-swr-reactor]",
    "__Factorio_Kernkraftwerk__/graphics/icons/swr-reactor.png",
    "__Factorio_Kernkraftwerk__/graphics/entities/swr-reactor.png",
    {"fk-swr-reactor-core"},
    {
      machine_input_box({-1, 0}, defines.direction.west, "water"),
      machine_output_box({1, 0}, defines.direction.east, "fk-wet-radioactive-steam")
    }
  ),
  make_pipeable_reactor(
    "fk-dwr-reactor",
    {"entity-name.fk-dwr-reactor"},
    "f[nuclear-energy]-b[fk-dwr-reactor]",
    "__Factorio_Kernkraftwerk__/graphics/icons/dwr-reactor.png",
    "__Factorio_Kernkraftwerk__/graphics/entities/dwr-reactor.png",
    {"fk-dwr-reactor-core"},
    {
      machine_input_box({-1, -1}, defines.direction.west, "fk-primary-water"),
      machine_input_box({-1, 1}, defines.direction.west, "fk-borated-water"),
      machine_output_box({1, 0}, defines.direction.east, "fk-hot-primary-water")
    }
  ),
  make_radioactive_steam_turbine(),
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
    "1.5MW",
    {
      machine_input_box({-1, 0}, defines.direction.west, "fk-hot-primary-water"),
      machine_input_box({0, -1}, defines.direction.north, "fk-feedwater"),
      machine_output_box({0, 1}, defines.direction.south, "fk-primary-water"),
      machine_output_box({1, 0}, defines.direction.east, "steam")
    }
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
