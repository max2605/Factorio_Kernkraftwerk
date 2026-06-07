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
      {type = "unlock-recipe", recipe = "fk-lead-plate"}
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
      {type = "unlock-recipe", recipe = "fk-swr-reactor"},
      {type = "unlock-recipe", recipe = "fk-dwr-reactor"}
    },
    order = "e-p-b-b"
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
    order = "e-p-b-c"
  }
})
