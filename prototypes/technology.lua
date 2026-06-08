data:extend({
  {
    type = "technology",
    name = "fk-nuclear-chemistry",
    icon = "__base__/graphics/technology/uranium-processing.png",
    icon_size = 256,
    prerequisites = {"uranium-processing"},
    unit = {
      count = 250,
      ingredients = {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"chemical-science-pack", 1}
      },
      time = 30
    },
    effects = {
      {type = "unlock-recipe", recipe = "fk-distilled-water"},
      {type = "unlock-recipe", recipe = "fk-boron-carbide"},
      {type = "unlock-recipe", recipe = "fk-borated-water"},
      {type = "unlock-recipe", recipe = "fk-heavy-water"},
      {type = "unlock-recipe", recipe = "fk-feedwater"},
      {type = "unlock-recipe", recipe = "fk-lead-plate"},
      {type = "unlock-recipe", recipe = "fk-yellowcake"},
      {type = "unlock-recipe", recipe = "fk-uf6-cylinder"},
      {type = "unlock-recipe", recipe = "fk-enriched-uf6-cylinder"},
      {type = "unlock-recipe", recipe = "fk-uo2-powder"},
      {type = "unlock-recipe", recipe = "fk-fuel-pellet"},
      {type = "unlock-recipe", recipe = "fk-zircaloy-tube"},
      {type = "unlock-recipe", recipe = "fk-fuel-rod"}
    },
    order = "e-p-b-a"
  },
  {
    type = "technology",
    name = "fk-water-reactors",
    icon = "__base__/graphics/technology/nuclear-power.png",
    icon_size = 256,
    prerequisites = {"nuclear-power", "fk-nuclear-chemistry"},
    unit = {
      count = 500,
      ingredients = {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"chemical-science-pack", 1},
        {"production-science-pack", 1}
      },
      time = 45
    },
    effects = {
      {type = "unlock-recipe", recipe = "fk-reactor-control-unit"},
      {type = "unlock-recipe", recipe = "fk-reactor-interface"},
      {type = "unlock-recipe", recipe = "fk-dwr-fuel-assembly"},
      {type = "unlock-recipe", recipe = "fk-swr-fuel-assembly"},
      {type = "unlock-recipe", recipe = "fk-swr-reactor"},
      {type = "unlock-recipe", recipe = "fk-dwr-reactor"},
      {type = "unlock-recipe", recipe = "fk-dwr-coolant-loop"},
      {type = "unlock-recipe", recipe = "fk-swr-core-loop"},
      {type = "unlock-recipe", recipe = "fk-steam-generator"},
      {type = "unlock-recipe", recipe = "fk-radioactive-steam-turbine"},
      {type = "unlock-recipe", recipe = "fk-pressurizer"},
      {type = "unlock-recipe", recipe = "fk-moisture-separator"},
      {type = "unlock-recipe", recipe = "fk-suppression-pool"},
      {type = "unlock-recipe", recipe = "fk-eccs-pump"},
      {type = "unlock-recipe", recipe = "fk-dwr-primary-loop"},
      {type = "unlock-recipe", recipe = "fk-dwr-core-heating"},
      {type = "unlock-recipe", recipe = "fk-dwr-steam-generation"},
      {type = "unlock-recipe", recipe = "fk-swr-core-steam"},
      {type = "unlock-recipe", recipe = "fk-swr-steam-drying"},
      {type = "unlock-recipe", recipe = "fk-condensate-cleanup"},
      {type = "unlock-recipe", recipe = "fk-eccs-injection"}
    },
    order = "e-p-b-b"
  },
  {
    type = "technology",
    name = "fk-nuclear-waste-management",
    icon = "__base__/graphics/technology/kovarex-enrichment-process.png",
    icon_size = 256,
    prerequisites = {"fk-radiation-protection"},
    unit = {
      count = 450,
      ingredients = {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"chemical-science-pack", 1},
        {"production-science-pack", 1}
      },
      time = 45
    },
    effects = {
      {type = "unlock-recipe", recipe = "fk-spent-fuel-pool"},
      {type = "unlock-recipe", recipe = "fk-spent-fuel-cooling"},
      {type = "unlock-recipe", recipe = "fk-empty-cask"},
      {type = "unlock-recipe", recipe = "fk-cask-loading-station"},
      {type = "unlock-recipe", recipe = "fk-loaded-cask"},
      {type = "unlock-recipe", recipe = "fk-dry-cask-storage"},
      {type = "unlock-recipe", recipe = "fk-dry-cask-store"},
      {type = "unlock-recipe", recipe = "fk-hot-cell"},
      {type = "unlock-recipe", recipe = "fk-spent-fuel-reprocessing"},
      {type = "unlock-recipe", recipe = "fk-hlw-vitrification"},
      {type = "unlock-recipe", recipe = "fk-mox-fuel-assembly"}
    },
    order = "e-p-b-c"
  },
  {
    type = "technology",
    name = "fk-radiation-protection",
    icon = "__base__/graphics/technology/power-armor.png",
    icon_size = 256,
    prerequisites = {"fk-water-reactors", "modular-armor"},
    unit = {
      count = 300,
      ingredients = {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"chemical-science-pack", 1}
      },
      time = 30
    },
    effects = {
      {type = "unlock-recipe", recipe = "fk-lead-shielding-module"},
      {type = "unlock-recipe", recipe = "fk-lead-wall"},
      {type = "unlock-recipe", recipe = "fk-lead-reinforced-concrete-wall"},
      {type = "unlock-recipe", recipe = "fk-reinforced-radiation-suit"}
    },
    order = "e-p-b-d"
  }
})
