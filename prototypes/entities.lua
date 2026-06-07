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
  )
})
