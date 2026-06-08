data:extend({
  {
    type = "recipe-category",
    name = "fk-nuclear-operation"
  },
  {
    type = "recipe-category",
    name = "fk-dwr-reactor-core"
  },
  {
    type = "recipe-category",
    name = "fk-swr-reactor-core"
  },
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
    name = "fk-yellowcake",
    category = "chemistry",
    enabled = false,
    energy_required = 6,
    ingredients = {
      {type = "item", name = "uranium-ore", amount = 10},
      {type = "fluid", name = "sulfuric-acid", amount = 20}
    },
    results = {
      {type = "item", name = "fk-yellowcake", amount = 6}
    }
  },
  {
    type = "recipe",
    name = "fk-uf6-cylinder",
    category = "chemistry",
    enabled = false,
    energy_required = 8,
    ingredients = {
      {type = "item", name = "fk-yellowcake", amount = 6},
      {type = "item", name = "steel-plate", amount = 1},
      {type = "fluid", name = "sulfuric-acid", amount = 25}
    },
    results = {
      {type = "item", name = "fk-uf6-cylinder", amount = 1}
    }
  },
  {
    type = "recipe",
    name = "fk-enriched-uf6-cylinder",
    icon = "__base__/graphics/icons/centrifuge.png",
    category = "centrifuging",
    enabled = false,
    energy_required = 12,
    ingredients = {
      {type = "item", name = "fk-uf6-cylinder", amount = 4},
      {type = "item", name = "uranium-235", amount = 1}
    },
    results = {
      {type = "item", name = "fk-uf6-cylinder", amount = 2},
      {type = "item", name = "uranium-238", amount = 2}
    }
  },
  {
    type = "recipe",
    name = "fk-uo2-powder",
    category = "chemistry",
    enabled = false,
    energy_required = 6,
    ingredients = {
      {type = "item", name = "fk-uf6-cylinder", amount = 2},
      {type = "fluid", name = "fk-distilled-water", amount = 50}
    },
    results = {
      {type = "item", name = "fk-uo2-powder", amount = 10}
    }
  },
  {
    type = "recipe",
    name = "fk-fuel-pellet",
    enabled = false,
    energy_required = 5,
    ingredients = {
      {type = "item", name = "fk-uo2-powder", amount = 10}
    },
    results = {
      {type = "item", name = "fk-fuel-pellet", amount = 10}
    }
  },
  {
    type = "recipe",
    name = "fk-zircaloy-tube",
    enabled = false,
    energy_required = 4,
    ingredients = {
      {type = "item", name = "steel-plate", amount = 2},
      {type = "item", name = "copper-plate", amount = 1}
    },
    results = {
      {type = "item", name = "fk-zircaloy-tube", amount = 2}
    }
  },
  {
    type = "recipe",
    name = "fk-fuel-rod",
    enabled = false,
    energy_required = 6,
    ingredients = {
      {type = "item", name = "fk-fuel-pellet", amount = 10},
      {type = "item", name = "fk-zircaloy-tube", amount = 1}
    },
    results = {
      {type = "item", name = "fk-fuel-rod", amount = 1}
    }
  },
  {
    type = "recipe",
    name = "fk-dwr-fuel-assembly",
    enabled = false,
    energy_required = 14,
    ingredients = {
      {type = "item", name = "fk-fuel-rod", amount = 32},
      {type = "item", name = "steel-plate", amount = 12},
      {type = "item", name = "fk-boron-carbide", amount = 2}
    },
    results = {
      {type = "item", name = "fk-dwr-fuel-assembly", amount = 1}
    }
  },
  {
    type = "recipe",
    name = "fk-swr-fuel-assembly",
    enabled = false,
    energy_required = 12,
    ingredients = {
      {type = "item", name = "fk-fuel-rod", amount = 28},
      {type = "item", name = "steel-plate", amount = 10},
      {type = "item", name = "pipe", amount = 4}
    },
    results = {
      {type = "item", name = "fk-swr-fuel-assembly", amount = 1}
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
    name = "fk-steam-generator",
    enabled = false,
    energy_required = 8,
    ingredients = {
      {type = "item", name = "steel-plate", amount = 80},
      {type = "item", name = "pipe", amount = 40},
      {type = "item", name = "heat-exchanger", amount = 2}
    },
    results = {
      {type = "item", name = "fk-steam-generator", amount = 1}
    }
  },
  {
    type = "recipe",
    name = "fk-dwr-coolant-loop",
    enabled = false,
    energy_required = 7,
    ingredients = {
      {type = "item", name = "steel-plate", amount = 70},
      {type = "item", name = "pipe", amount = 45},
      {type = "item", name = "pump", amount = 2},
      {type = "item", name = "fk-reactor-control-unit", amount = 2}
    },
    results = {
      {type = "item", name = "fk-dwr-coolant-loop", amount = 1}
    }
  },
  {
    type = "recipe",
    name = "fk-radioactive-steam-turbine",
    enabled = false,
    energy_required = 8,
    ingredients = {
      {type = "item", name = "steam-turbine", amount = 1},
      {type = "item", name = "fk-lead-plate", amount = 30},
      {type = "item", name = "fk-reactor-control-unit", amount = 2}
    },
    results = {
      {type = "item", name = "fk-radioactive-steam-turbine", amount = 1}
    }
  },
  {
    type = "recipe",
    name = "fk-swr-core-loop",
    enabled = false,
    energy_required = 7,
    ingredients = {
      {type = "item", name = "steel-plate", amount = 60},
      {type = "item", name = "pipe", amount = 50},
      {type = "item", name = "pump", amount = 2},
      {type = "item", name = "fk-reactor-control-unit", amount = 2}
    },
    results = {
      {type = "item", name = "fk-swr-core-loop", amount = 1}
    }
  },
  {
    type = "recipe",
    name = "fk-pressurizer",
    enabled = false,
    energy_required = 8,
    ingredients = {
      {type = "item", name = "steel-plate", amount = 90},
      {type = "item", name = "storage-tank", amount = 2},
      {type = "item", name = "advanced-circuit", amount = 10}
    },
    results = {
      {type = "item", name = "fk-pressurizer", amount = 1}
    }
  },
  {
    type = "recipe",
    name = "fk-moisture-separator",
    enabled = false,
    energy_required = 7,
    ingredients = {
      {type = "item", name = "steel-plate", amount = 60},
      {type = "item", name = "pipe", amount = 35},
      {type = "item", name = "advanced-circuit", amount = 8}
    },
    results = {
      {type = "item", name = "fk-moisture-separator", amount = 1}
    }
  },
  {
    type = "recipe",
    name = "fk-suppression-pool",
    enabled = false,
    energy_required = 8,
    ingredients = {
      {type = "item", name = "concrete", amount = 150},
      {type = "item", name = "storage-tank", amount = 3},
      {type = "item", name = "pipe", amount = 30}
    },
    results = {
      {type = "item", name = "fk-suppression-pool", amount = 1}
    }
  },
  {
    type = "recipe",
    name = "fk-eccs-pump",
    enabled = false,
    energy_required = 6,
    ingredients = {
      {type = "item", name = "pump", amount = 2},
      {type = "item", name = "storage-tank", amount = 1},
      {type = "item", name = "fk-reactor-control-unit", amount = 2}
    },
    results = {
      {type = "item", name = "fk-eccs-pump", amount = 1}
    }
  },
  {
    type = "recipe",
    name = "fk-spent-fuel-pool",
    enabled = false,
    energy_required = 10,
    ingredients = {
      {type = "item", name = "concrete", amount = 250},
      {type = "item", name = "pipe", amount = 60},
      {type = "item", name = "fk-lead-plate", amount = 20}
    },
    results = {
      {type = "item", name = "fk-spent-fuel-pool", amount = 1}
    }
  },
  {
    type = "recipe",
    name = "fk-cask-loading-station",
    enabled = false,
    energy_required = 8,
    ingredients = {
      {type = "item", name = "steel-plate", amount = 100},
      {type = "item", name = "fk-lead-plate", amount = 40},
      {type = "item", name = "rail", amount = 20}
    },
    results = {
      {type = "item", name = "fk-cask-loading-station", amount = 1}
    }
  },
  {
    type = "recipe",
    name = "fk-dry-cask-storage",
    enabled = false,
    energy_required = 12,
    ingredients = {
      {type = "item", name = "concrete", amount = 300},
      {type = "item", name = "fk-lead-reinforced-concrete-wall", amount = 20},
      {type = "item", name = "steel-chest", amount = 4}
    },
    results = {
      {type = "item", name = "fk-dry-cask-storage", amount = 1}
    }
  },
  {
    type = "recipe",
    name = "fk-hot-cell",
    enabled = false,
    energy_required = 14,
    ingredients = {
      {type = "item", name = "concrete", amount = 250},
      {type = "item", name = "fk-lead-plate", amount = 80},
      {type = "item", name = "chemical-plant", amount = 2},
      {type = "item", name = "processing-unit", amount = 8}
    },
    results = {
      {type = "item", name = "fk-hot-cell", amount = 1}
    }
  },
  {
    type = "recipe",
    name = "fk-dwr-primary-loop",
    icon = "__base__/graphics/icons/fluid/water.png",
    category = "chemistry",
    enabled = false,
    energy_required = 3,
    ingredients = {
      {type = "fluid", name = "fk-borated-water", amount = 80},
      {type = "fluid", name = "fk-distilled-water", amount = 20}
    },
    results = {
      {type = "fluid", name = "fk-primary-water", amount = 100}
    }
  },
  {
    type = "recipe",
    name = "fk-dwr-core-heating",
    icon = "__Factorio_Kernkraftwerk__/graphics/icons/dwr-reactor.png",
    icon_size = 64,
    category = "fk-dwr-reactor-core",
    enabled = false,
    energy_required = 2,
    ingredients = {
      {type = "fluid", name = "fk-primary-water", amount = 100},
      {type = "fluid", name = "fk-borated-water", amount = 5}
    },
    results = {
      {type = "fluid", name = "fk-hot-primary-water", amount = 100, temperature = 320}
    }
  },
  {
    type = "recipe",
    name = "fk-dwr-steam-generation",
    icon = "__base__/graphics/icons/fluid/steam.png",
    category = "fk-nuclear-operation",
    enabled = false,
    energy_required = 2,
    ingredients = {
      {type = "fluid", name = "fk-hot-primary-water", amount = 100},
      {type = "fluid", name = "fk-feedwater", amount = 100}
    },
    results = {
      {type = "fluid", name = "fk-primary-water", amount = 95},
      {type = "fluid", name = "steam", amount = 100, temperature = 315}
    }
  },
  {
    type = "recipe",
    name = "fk-swr-core-steam",
    icon = "__Factorio_Kernkraftwerk__/graphics/icons/swr-reactor.png",
    icon_size = 64,
    category = "fk-swr-reactor-core",
    enabled = false,
    energy_required = 2,
    ingredients = {
      {type = "fluid", name = "water", amount = 100}
    },
    results = {
      {type = "fluid", name = "fk-wet-radioactive-steam", amount = 100, temperature = 285}
    }
  },
  {
    type = "recipe",
    name = "fk-swr-steam-drying",
    icon = "__base__/graphics/icons/fluid/steam.png",
    category = "fk-nuclear-operation",
    enabled = false,
    energy_required = 1,
    ingredients = {
      {type = "fluid", name = "fk-wet-radioactive-steam", amount = 100}
    },
    results = {
      {type = "fluid", name = "fk-clean-steam", amount = 85, temperature = 285},
      {type = "fluid", name = "fk-contaminated-condensate", amount = 15}
    }
  },
  {
    type = "recipe",
    name = "fk-condensate-cleanup",
    icon = "__base__/graphics/icons/fluid/water.png",
    category = "fk-nuclear-operation",
    enabled = false,
    energy_required = 3,
    ingredients = {
      {type = "fluid", name = "fk-contaminated-condensate", amount = 100},
      {type = "item", name = "fk-boron-carbide", amount = 1}
    },
    results = {
      {type = "fluid", name = "fk-feedwater", amount = 80},
      {type = "item", name = "fk-ilw-package", amount = 1, probability = 0.25}
    }
  },
  {
    type = "recipe",
    name = "fk-eccs-injection",
    icon = "__base__/graphics/icons/pump.png",
    category = "fk-nuclear-operation",
    enabled = false,
    energy_required = 2,
    ingredients = {
      {type = "fluid", name = "fk-borated-water", amount = 100},
      {type = "item", name = "fk-boron-carbide", amount = 1}
    },
    results = {
      {type = "fluid", name = "fk-primary-water", amount = 100}
    }
  },
  {
    type = "recipe",
    name = "fk-spent-fuel-cooling",
    icon = "__base__/graphics/icons/depleted-uranium-fuel-cell.png",
    category = "fk-nuclear-operation",
    enabled = false,
    energy_required = 30,
    ingredients = {
      {type = "item", name = "fk-hot-spent-fuel-assembly", amount = 1},
      {type = "fluid", name = "water", amount = 250}
    },
    results = {
      {type = "item", name = "fk-cooled-spent-fuel-assembly", amount = 1}
    }
  },
  {
    type = "recipe",
    name = "fk-empty-cask",
    enabled = false,
    energy_required = 8,
    ingredients = {
      {type = "item", name = "steel-plate", amount = 40},
      {type = "item", name = "concrete", amount = 80},
      {type = "item", name = "fk-lead-plate", amount = 25}
    },
    results = {
      {type = "item", name = "fk-empty-cask", amount = 1}
    }
  },
  {
    type = "recipe",
    name = "fk-loaded-cask",
    category = "fk-nuclear-operation",
    enabled = false,
    energy_required = 8,
    ingredients = {
      {type = "item", name = "fk-empty-cask", amount = 1},
      {type = "item", name = "fk-cooled-spent-fuel-assembly", amount = 2}
    },
    results = {
      {type = "item", name = "fk-loaded-cask", amount = 1}
    }
  },
  {
    type = "recipe",
    name = "fk-dry-cask-store",
    icon = "__base__/graphics/icons/steel-chest.png",
    category = "fk-nuclear-operation",
    enabled = false,
    energy_required = 20,
    ingredients = {
      {type = "item", name = "fk-loaded-cask", amount = 1},
      {type = "item", name = "concrete", amount = 25}
    },
    results = {
      {type = "item", name = "fk-hlw-glass", amount = 1, probability = 0.05}
    }
  },
  {
    type = "recipe",
    name = "fk-spent-fuel-reprocessing",
    icon = "__base__/graphics/icons/kovarex-enrichment-process.png",
    category = "fk-nuclear-operation",
    enabled = false,
    energy_required = 18,
    ingredients = {
      {type = "item", name = "fk-cooled-spent-fuel-assembly", amount = 2},
      {type = "fluid", name = "sulfuric-acid", amount = 100}
    },
    results = {
      {type = "item", name = "fk-uranium-product", amount = 2},
      {type = "item", name = "fk-plutonium-product", amount = 1},
      {type = "item", name = "fk-ilw-package", amount = 2},
      {type = "fluid", name = "fk-hlw-solution", amount = 50}
    }
  },
  {
    type = "recipe",
    name = "fk-hlw-vitrification",
    icon = "__base__/graphics/icons/refined-concrete.png",
    category = "fk-nuclear-operation",
    enabled = false,
    energy_required = 12,
    ingredients = {
      {type = "fluid", name = "fk-hlw-solution", amount = 100},
      {type = "item", name = "stone", amount = 20}
    },
    results = {
      {type = "item", name = "fk-hlw-glass", amount = 2}
    }
  },
  {
    type = "recipe",
    name = "fk-mox-fuel-assembly",
    enabled = false,
    energy_required = 18,
    ingredients = {
      {type = "item", name = "fk-plutonium-product", amount = 2},
      {type = "item", name = "fk-uranium-product", amount = 4},
      {type = "item", name = "fk-fuel-rod", amount = 28},
      {type = "item", name = "steel-plate", amount = 16}
    },
    results = {
      {type = "item", name = "fk-mox-fuel-assembly", amount = 1}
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
    name = "fk-reactor-interface",
    enabled = false,
    energy_required = 4,
    ingredients = {
      {type = "item", name = "constant-combinator", amount = 1},
      {type = "item", name = "fk-reactor-control-unit", amount = 1},
      {type = "item", name = "advanced-circuit", amount = 4}
    },
    results = {
      {type = "item", name = "fk-reactor-interface", amount = 1}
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
