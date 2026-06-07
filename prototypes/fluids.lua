data:extend({
  {
    type = "fluid",
    name = "fk-feedwater",
    default_temperature = 15,
    max_temperature = 100,
    heat_capacity = "0.2kJ",
    base_color = {0.25, 0.56, 0.83},
    flow_color = {0.62, 0.86, 1.0},
    icon = "__base__/graphics/icons/fluid/water.png",
    subgroup = "fluid",
    order = "a[fluid]-a[water]-fk-feedwater"
  },
  {
    type = "fluid",
    name = "fk-distilled-water",
    default_temperature = 15,
    max_temperature = 100,
    heat_capacity = "0.2kJ",
    base_color = {0.56, 0.82, 1.0},
    flow_color = {0.82, 0.95, 1.0},
    icon = "__base__/graphics/icons/fluid/water.png",
    subgroup = "fluid",
    order = "a[fluid]-a[water]-fk-distilled-water"
  },
  {
    type = "fluid",
    name = "fk-borated-water",
    default_temperature = 15,
    max_temperature = 100,
    heat_capacity = "0.2kJ",
    base_color = {0.18, 0.63, 0.72},
    flow_color = {0.74, 1.0, 0.93},
    icon = "__base__/graphics/icons/fluid/water.png",
    subgroup = "fluid",
    order = "a[fluid]-a[water]-fk-borated-water"
  },
  {
    type = "fluid",
    name = "fk-heavy-water",
    default_temperature = 15,
    max_temperature = 100,
    heat_capacity = "0.22kJ",
    base_color = {0.10, 0.24, 0.44},
    flow_color = {0.42, 0.62, 0.88},
    icon = "__base__/graphics/icons/fluid/water.png",
    subgroup = "fluid",
    order = "a[fluid]-a[water]-fk-heavy-water"
  }
})
