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
  )
})
