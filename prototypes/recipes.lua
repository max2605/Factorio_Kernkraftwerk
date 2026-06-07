data:extend({
  {
    type = "recipe",
    name = "fk-distilled-water",
    category = "chemistry",
    enabled = false,
    energy_required = 1,
    ingredients = {
      {type = "fluid", name = "water", amount = 100}
    },
    results = {
      {type = "fluid", name = "fk-distilled-water", amount = 95}
    },
    crafting_machine_tint = {
      primary = {r = 0.56, g = 0.82, b = 1.0, a = 1},
      secondary = {r = 0.82, g = 0.95, b = 1.0, a = 1}
    }
  },
  {
    type = "recipe",
    name = "fk-boron-carbide",
    enabled = false,
    energy_required = 8,
    ingredients = {
      {type = "item", name = "coal", amount = 2},
      {type = "item", name = "stone", amount = 5}
    },
    results = {
      {type = "item", name = "fk-boron-carbide", amount = 1}
    }
  },
  {
    type = "recipe",
    name = "fk-borated-water",
    category = "chemistry",
    enabled = false,
    energy_required = 2,
    ingredients = {
      {type = "fluid", name = "fk-distilled-water", amount = 100},
      {type = "item", name = "fk-boron-carbide", amount = 1}
    },
    results = {
      {type = "fluid", name = "fk-borated-water", amount = 100}
    },
    crafting_machine_tint = {
      primary = {r = 0.18, g = 0.63, b = 0.72, a = 1},
      secondary = {r = 0.74, g = 1.0, b = 0.93, a = 1}
    }
  },
  {
    type = "recipe",
    name = "fk-heavy-water",
    category = "chemistry",
    enabled = false,
    energy_required = 6,
    ingredients = {
      {type = "fluid", name = "fk-distilled-water", amount = 100}
    },
    results = {
      {type = "fluid", name = "fk-heavy-water", amount = 10}
    },
    crafting_machine_tint = {
      primary = {r = 0.10, g = 0.24, b = 0.44, a = 1},
      secondary = {r = 0.42, g = 0.62, b = 0.88, a = 1}
    }
  },
  {
    type = "recipe",
    name = "fk-feedwater",
    category = "chemistry",
    enabled = false,
    energy_required = 1,
    ingredients = {
      {type = "fluid", name = "fk-distilled-water", amount = 100}
    },
    results = {
      {type = "fluid", name = "fk-feedwater", amount = 100}
    }
  },
  {
    type = "recipe",
    name = "fk-lead-plate",
    enabled = false,
    energy_required = 12,
    ingredients = {
      {type = "item", name = "iron-plate", amount = 4},
      {type = "item", name = "stone-brick", amount = 2}
    },
    results = {
      {type = "item", name = "fk-lead-plate", amount = 2}
    }
  },
  {
    type = "recipe",
    name = "fk-reactor-control-unit",
    enabled = false,
    energy_required = 10,
    ingredients = {
      {type = "item", name = "processing-unit", amount = 4},
      {type = "item", name = "advanced-circuit", amount = 10},
      {type = "item", name = "fk-boron-carbide", amount = 2}
    },
    results = {
      {type = "item", name = "fk-reactor-control-unit", amount = 1}
    }
  },
  {
    type = "recipe",
    name = "fk-swr-reactor",
    enabled = false,
    energy_required = 10,
    ingredients = {
      {type = "item", name = "concrete", amount = 500},
      {type = "item", name = "steel-plate", amount = 500},
      {type = "item", name = "copper-plate", amount = 500},
      {type = "item", name = "fk-reactor-control-unit", amount = 20}
    },
    results = {
      {type = "item", name = "fk-swr-reactor", amount = 1}
    }
  },
  {
    type = "recipe",
    name = "fk-dwr-reactor",
    enabled = false,
    energy_required = 15,
    ingredients = {
      {type = "item", name = "concrete", amount = 750},
      {type = "item", name = "steel-plate", amount = 750},
      {type = "item", name = "copper-plate", amount = 700},
      {type = "item", name = "fk-reactor-control-unit", amount = 35},
      {type = "item", name = "fk-boron-carbide", amount = 25}
    },
    results = {
      {type = "item", name = "fk-dwr-reactor", amount = 1}
    }
  },
  {
    type = "recipe",
    name = "fk-lead-shielding-module",
    enabled = false,
    energy_required = 8,
    ingredients = {
      {type = "item", name = "fk-lead-plate", amount = 20},
      {type = "item", name = "battery", amount = 5},
      {type = "item", name = "processing-unit", amount = 1}
    },
    results = {
      {type = "item", name = "fk-lead-shielding-module", amount = 1}
    }
  },
  {
    type = "recipe",
    name = "fk-lead-wall",
    enabled = false,
    energy_required = 2,
    ingredients = {
      {type = "item", name = "stone-wall", amount = 1},
      {type = "item", name = "fk-lead-plate", amount = 4}
    },
    results = {
      {type = "item", name = "fk-lead-wall", amount = 1}
    }
  },
  {
    type = "recipe",
    name = "fk-lead-reinforced-concrete-wall",
    enabled = false,
    energy_required = 3,
    ingredients = {
      {type = "item", name = "stone-wall", amount = 1},
      {type = "item", name = "concrete", amount = 10},
      {type = "item", name = "fk-lead-plate", amount = 6},
      {type = "item", name = "fk-boron-carbide", amount = 1}
    },
    results = {
      {type = "item", name = "fk-lead-reinforced-concrete-wall", amount = 1}
    }
  },
  {
    type = "recipe",
    name = "fk-reinforced-radiation-suit",
    enabled = false,
    energy_required = 20,
    ingredients = {
      {type = "item", name = "modular-armor", amount = 1},
      {type = "item", name = "fk-lead-plate", amount = 80},
      {type = "item", name = "processing-unit", amount = 10}
    },
    results = {
      {type = "item", name = "fk-reinforced-radiation-suit", amount = 1}
    }
  }
})
