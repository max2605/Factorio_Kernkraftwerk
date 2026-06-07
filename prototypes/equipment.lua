data:extend({
  {
    type = "equipment-grid",
    name = "fk-radiation-suit-grid",
    width = 8,
    height = 6,
    equipment_categories = {"armor"}
  },
  {
    type = "battery-equipment",
    name = "fk-lead-shielding-module",
    sprite = {
      filename = "__base__/graphics/equipment/battery-equipment.png",
      width = 64,
      height = 64,
      priority = "medium"
    },
    shape = {
      width = 2,
      height = 2,
      type = "full"
    },
    energy_source = {
      type = "electric",
      buffer_capacity = "1J",
      input_flow_limit = "0W",
      output_flow_limit = "0W",
      usage_priority = "secondary-input"
    },
    categories = {"armor"}
  }
})
