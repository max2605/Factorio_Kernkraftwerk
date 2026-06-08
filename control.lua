local reactor_profiles = {
  ["fk-swr-reactor"] = {
    kind = "swr",
    radius = 30,
    activation_rate = 1.00,
    startup_ticks = 90 * 60,
    nominal_pressure = 70,
    accepted_fuels = {
      ["fk-swr-fuel-assembly"] = true,
      ["fk-mox-fuel-assembly"] = true,
      ["uranium-fuel-cell"] = true
    },
    required_support = {
      ["fk-suppression-pool"] = 1
    },
    emissions = {
      alpha = 0.9,
      beta = 1.0,
      gamma = 1.2,
      neutron = 0.55
    }
  },
  ["fk-dwr-reactor"] = {
    kind = "dwr",
    radius = 36,
    activation_rate = 1.25,
    startup_ticks = 120 * 60,
    nominal_pressure = 157,
    accepted_fuels = {
      ["fk-dwr-fuel-assembly"] = true,
      ["fk-mox-fuel-assembly"] = true,
      ["uranium-fuel-cell"] = true
    },
    required_support = {
      ["fk-steam-generator"] = 1,
      ["fk-pressurizer"] = 1
    },
    emissions = {
      alpha = 0.55,
      beta = 0.8,
      gamma = 1.75,
      neutron = 0.95
    }
  }
}

local radiation_source_profiles = {
  ["fk-spent-fuel-pool"] = {
    radius = 20,
    activation_rate = 0.70,
    source_level = 0.42,
    emissions = {alpha = 0.18, beta = 0.45, gamma = 1.15, neutron = 0.38}
  },
  ["fk-cask-loading-station"] = {
    radius = 16,
    activation_rate = 0.45,
    source_level = 0.30,
    emissions = {alpha = 0.05, beta = 0.18, gamma = 0.75, neutron = 0.18}
  },
  ["fk-dry-cask-storage"] = {
    radius = 14,
    activation_rate = 0.25,
    source_level = 0.18,
    emissions = {alpha = 0.02, beta = 0.08, gamma = 0.42, neutron = 0.10}
  },
  ["fk-hot-cell"] = {
    radius = 24,
    activation_rate = 0.90,
    source_level = 0.55,
    emissions = {alpha = 0.28, beta = 0.70, gamma = 1.30, neutron = 0.24}
  },
  ["fk-radioactive-steam-turbine"] = {
    radius = 22,
    activation_rate = 0.80,
    source_level = 0.34,
    emissions = {alpha = 0.06, beta = 0.35, gamma = 1.05, neutron = 0.16}
  }
}

local support_radius = 12
local severe_damage_threshold = 100

local support_checks = {
  ["fk-dwr-coolant-loop"] = {
    fluids = {["fk-borated-water"] = true, ["fk-primary-water"] = true},
    recipes = {["fk-dwr-primary-loop"] = true}
  },
  ["fk-swr-core-loop"] = {
    fluids = {["fk-feedwater"] = true, ["fk-wet-radioactive-steam"] = true},
    recipes = {["fk-swr-steam-drying"] = true}
  },
  ["fk-steam-generator"] = {
    fluids = {["fk-hot-primary-water"] = true, ["fk-primary-water"] = true, ["steam"] = true},
    recipes = {["fk-dwr-steam-generation"] = true}
  },
  ["fk-pressurizer"] = {
    fluids = {["fk-borated-water"] = true, ["fk-primary-water"] = true},
    recipes = {["fk-dwr-primary-loop"] = true}
  },
  ["fk-moisture-separator"] = {
    fluids = {
      ["fk-wet-radioactive-steam"] = true,
      ["fk-clean-steam"] = true,
      ["fk-contaminated-condensate"] = true
    },
    recipes = {["fk-swr-steam-drying"] = true}
  },
  ["fk-suppression-pool"] = {
    fluids = {["water"] = true, ["fk-feedwater"] = true, ["fk-contaminated-condensate"] = true},
    recipes = {["fk-condensate-cleanup"] = true}
  },
  ["fk-eccs-pump"] = {
    fluids = {["fk-borated-water"] = true, ["fk-primary-water"] = true},
    recipes = {["fk-eccs-injection"] = true}
  }
}

local interface_radius = 18

local circuit_signals = {
  {signal = "signal-T", field = "core_temperature", scale = 1},
  {signal = "signal-P", field = "pressure", scale = 1},
  {signal = "signal-W", field = "water_level", scale = 1},
  {signal = "signal-L", field = "power_fraction", scale = 100},
  {signal = "signal-H", field = "decay_heat", scale = 1},
  {signal = "signal-C", field = "containment_integrity", scale = 1},
  {signal = "signal-D", field = "damage", scale = 1},
  {signal = "signal-B", field = "burnup_ticks", scale = 1 / 60},
  {signal = "signal-R", field = "total_radiation", scale = 1},
  {signal = "signal-S", field = "mode_code", scale = 1},
  {signal = "signal-A", field = "alpha_inventory", scale = 1},
  {signal = "signal-E", field = "beta_inventory", scale = 1},
  {signal = "signal-G", field = "gamma_inventory", scale = 1},
  {signal = "signal-N", field = "neutron_inventory", scale = 1},
  {signal = "signal-I", field = "coolant_in_temperature", scale = 1},
  {signal = "signal-O", field = "coolant_out_temperature", scale = 1},
  {signal = "signal-U", field = "steam_temperature", scale = 1},
  {signal = "signal-F", field = "coolant_flow", scale = 1},
  {signal = "signal-X", field = "cooling_deficit", scale = 1}
}

local mode_codes = {
  offline = 0,
  startup = 1,
  critical = 2,
  scram = 3,
  decay_heat = 4,
  damaged = 5
}

local radiation_kinds = {
  alpha = {
    label = "A",
    color = {r = 0.95, g = 0.12, b = 0.85, a = 0.85},
    damage_type = "fk-alpha-radiation",
    max_inventory = 100,
    buildup_per_second = 1.45,
    half_life_ticks = 60 * 60,
    speed = 0.105,
    max_age = 150,
    radius = 0.18,
    hit_radius = 0.75,
    damage = 0.85,
    deposit_fraction = 0.35,
    flight_decay = 0.982,
    speed_decay = 0.996
  },
  beta = {
    label = "B",
    color = {r = 0.20, g = 1.00, b = 0.25, a = 0.80},
    damage_type = "fk-beta-radiation",
    max_inventory = 100,
    buildup_per_second = 1.15,
    half_life_ticks = 90 * 60,
    speed = 0.145,
    max_age = 180,
    radius = 0.14,
    hit_radius = 0.70,
    damage = 0.65,
    deposit_fraction = 0.18,
    flight_decay = 0.988,
    speed_decay = 0.998
  },
  gamma = {
    label = "G",
    color = {r = 1.00, g = 0.74, b = 0.10, a = 0.78},
    damage_type = "fk-gamma-radiation",
    max_inventory = 100,
    buildup_per_second = 0.85,
    half_life_ticks = 240 * 60,
    speed = 0.185,
    max_age = 230,
    radius = 0.12,
    hit_radius = 0.85,
    damage = 0.70,
    deposit_fraction = 0.08,
    flight_decay = 0.993,
    speed_decay = 0.9996
  },
  neutron = {
    label = "N",
    color = {r = 0.15, g = 0.82, b = 1.00, a = 0.78},
    damage_type = "fk-neutron-radiation",
    max_inventory = 100,
    buildup_per_second = 0.70,
    half_life_ticks = 45 * 60,
    speed = 0.155,
    max_age = 190,
    radius = 0.16,
    hit_radius = 0.80,
    damage = 0.50,
    deposit_fraction = 0.14,
    flight_decay = 0.990,
    speed_decay = 0.999
  }
}

local radiation_order = {"alpha", "beta", "gamma", "neutron"}
local state_interval = 60
local particle_interval = 10
local max_particles = 900

local wall_shielding = {
  ["stone-wall"] = {
    alpha = {energy_loss = 0.98, absorb = 0.85, scatter = 0.10, speed_loss = 0.88},
    beta = {energy_loss = 0.72, absorb = 0.35, scatter = 0.22, speed_loss = 0.55},
    gamma = {energy_loss = 0.18, absorb = 0.08, scatter = 0.12, speed_loss = 0.04},
    neutron = {energy_loss = 0.24, absorb = 0.05, scatter = 0.34, speed_loss = 0.26, capture_gamma = 0.02}
  },
  ["fk-lead-wall"] = {
    alpha = {energy_loss = 0.98, absorb = 0.85, scatter = 0.08, speed_loss = 0.84},
    beta = {energy_loss = 0.55, absorb = 0.22, scatter = 0.18, speed_loss = 0.36},
    gamma = {energy_loss = 0.62, absorb = 0.42, scatter = 0.18, speed_loss = 0.06},
    neutron = {energy_loss = 0.08, absorb = 0.02, scatter = 0.10, speed_loss = 0.05, capture_gamma = 0.01}
  },
  ["fk-lead-reinforced-concrete-wall"] = {
    alpha = {energy_loss = 0.99, absorb = 0.92, scatter = 0.08, speed_loss = 0.90},
    beta = {energy_loss = 0.80, absorb = 0.45, scatter = 0.24, speed_loss = 0.60},
    gamma = {energy_loss = 0.56, absorb = 0.34, scatter = 0.20, speed_loss = 0.08},
    neutron = {energy_loss = 0.48, absorb = 0.18, scatter = 0.48, speed_loss = 0.38, capture_gamma = 0.22}
  }
}

local default_wall_shielding = {
  alpha = {energy_loss = 0.95, absorb = 0.75, scatter = 0.10, speed_loss = 0.80},
  beta = {energy_loss = 0.58, absorb = 0.25, scatter = 0.20, speed_loss = 0.45},
  gamma = {energy_loss = 0.16, absorb = 0.06, scatter = 0.10, speed_loss = 0.04},
  neutron = {energy_loss = 0.18, absorb = 0.04, scatter = 0.25, speed_loss = 0.18, capture_gamma = 0.01}
}

local world_materials = {
  organic = {
    alpha = {energy_loss = 0.70, absorb = 0.28, scatter = 0.08, speed_loss = 0.50},
    beta = {energy_loss = 0.30, absorb = 0.08, scatter = 0.10, speed_loss = 0.18},
    gamma = {energy_loss = 0.04, absorb = 0.01, scatter = 0.03, speed_loss = 0.01},
    neutron = {energy_loss = 0.08, absorb = 0.01, scatter = 0.12, speed_loss = 0.08}
  },
  mineral = {
    alpha = {energy_loss = 0.94, absorb = 0.70, scatter = 0.08, speed_loss = 0.75},
    beta = {energy_loss = 0.54, absorb = 0.20, scatter = 0.18, speed_loss = 0.40},
    gamma = {energy_loss = 0.12, absorb = 0.04, scatter = 0.08, speed_loss = 0.03},
    neutron = {energy_loss = 0.18, absorb = 0.03, scatter = 0.28, speed_loss = 0.16, capture_gamma = 0.01}
  },
  metal = {
    alpha = {energy_loss = 0.90, absorb = 0.60, scatter = 0.08, speed_loss = 0.68},
    beta = {energy_loss = 0.46, absorb = 0.16, scatter = 0.16, speed_loss = 0.32},
    gamma = {energy_loss = 0.18, absorb = 0.08, scatter = 0.10, speed_loss = 0.03},
    neutron = {energy_loss = 0.06, absorb = 0.01, scatter = 0.10, speed_loss = 0.04}
  },
  water = {
    alpha = {energy_loss = 0.98, absorb = 0.85, scatter = 0.06, speed_loss = 0.82},
    beta = {energy_loss = 0.58, absorb = 0.20, scatter = 0.16, speed_loss = 0.44},
    gamma = {energy_loss = 0.08, absorb = 0.02, scatter = 0.08, speed_loss = 0.02},
    neutron = {energy_loss = 0.56, absorb = 0.08, scatter = 0.55, speed_loss = 0.48, capture_gamma = 0.03}
  },
  borated_fluid = {
    alpha = {energy_loss = 0.98, absorb = 0.88, scatter = 0.06, speed_loss = 0.84},
    beta = {energy_loss = 0.62, absorb = 0.24, scatter = 0.18, speed_loss = 0.48},
    gamma = {energy_loss = 0.10, absorb = 0.03, scatter = 0.10, speed_loss = 0.02},
    neutron = {energy_loss = 0.68, absorb = 0.32, scatter = 0.42, speed_loss = 0.52, capture_gamma = 0.28}
  },
  heavy_water = {
    alpha = {energy_loss = 0.98, absorb = 0.86, scatter = 0.06, speed_loss = 0.84},
    beta = {energy_loss = 0.60, absorb = 0.22, scatter = 0.18, speed_loss = 0.46},
    gamma = {energy_loss = 0.09, absorb = 0.02, scatter = 0.08, speed_loss = 0.02},
    neutron = {energy_loss = 0.62, absorb = 0.12, scatter = 0.60, speed_loss = 0.56, capture_gamma = 0.06}
  }
}

local biological_target_damage = {
  alpha = 0.80,
  beta = 0.65,
  gamma = 0.55,
  neutron = 0.95
}

local metal_entity_types = {
  ["accumulator"] = true,
  ["ammo-turret"] = true,
  ["assembling-machine"] = true,
  ["beacon"] = true,
  ["boiler"] = true,
  ["burner-generator"] = true,
  ["container"] = true,
  ["electric-energy-interface"] = true,
  ["electric-pole"] = true,
  ["furnace"] = true,
  ["generator"] = true,
  ["inserter"] = true,
  ["lab"] = true,
  ["lamp"] = true,
  ["logistic-container"] = true,
  ["mining-drill"] = true,
  ["pipe"] = true,
  ["pipe-to-ground"] = true,
  ["pump"] = true,
  ["radar"] = true,
  ["reactor"] = true,
  ["roboport"] = true,
  ["rocket-silo"] = true,
  ["solar-panel"] = true,
  ["splitter"] = true,
  ["storage-tank"] = true,
  ["transport-belt"] = true,
  ["underground-belt"] = true
}

local beta_safe_armors = {
  ["heavy-armor"] = true,
  ["modular-armor"] = true,
  ["power-armor"] = true,
  ["power-armor-mk2"] = true,
  ["mech-armor"] = true,
  ["fk-reinforced-radiation-suit"] = true
}

local function ensure_storage()
  storage.fk = storage.fk or {}
  storage.fk.reactors = storage.fk.reactors or {}
  storage.fk.sources = storage.fk.sources or {}
  storage.fk.interfaces = storage.fk.interfaces or {}
  storage.fk.particles = storage.fk.particles or {}
  storage.fk.pending_particles = storage.fk.pending_particles or {}
  storage.fk.ui_enabled = storage.fk.ui_enabled or {}
  storage.fk.ui_last_selected = storage.fk.ui_last_selected or {}
  storage.fk.test_fluid_sources = storage.fk.test_fluid_sources or {}
  if storage.fk.debug_particles == nil then
    storage.fk.debug_particles = false
  end
end

local function distance(a, b)
  local dx = a.x - b.x
  local dy = a.y - b.y
  return math.sqrt(dx * dx + dy * dy)
end

local function clamp(value, minimum, maximum)
  return math.max(minimum, math.min(maximum, value))
end

local function atan2(y, x)
  if x > 0 then
    return math.atan(y / x)
  end

  if x < 0 and y >= 0 then
    return math.atan(y / x) + math.pi
  end

  if x < 0 and y < 0 then
    return math.atan(y / x) - math.pi
  end

  if x == 0 and y > 0 then
    return math.pi / 2
  end

  if x == 0 and y < 0 then
    return -math.pi / 2
  end

  return 0
end

local function equipped_armor_name(player)
  if not player.character then
    return nil
  end

  local armor_inventory = player.get_inventory(defines.inventory.character_armor)
  if not armor_inventory or armor_inventory.is_empty() then
    return nil
  end

  local armor = armor_inventory[1]
  if armor and armor.valid_for_read then
    return armor.name
  end

  return nil
end

local function lead_module_count(player)
  local armor_inventory = player.get_inventory(defines.inventory.character_armor)
  if not armor_inventory or armor_inventory.is_empty() then
    return 0
  end

  local armor = armor_inventory[1]
  if not armor or not armor.valid_for_read or not armor.grid then
    return 0
  end

  local count = 0
  for _, equipment in pairs(armor.grid.equipment) do
    if equipment.name == "fk-lead-shielding-module" then
      count = count + 1
    end
  end

  return count
end

local function damage_player(player, amount, damage_type)
  if amount <= 0 or not player.character or not player.character.valid then
    return
  end

  player.character.damage(amount, "neutral", damage_type)
end

local function reactor_key(entity)
  return tostring(entity.unit_number)
end

local function make_reactor_state(entity)
  local inventory = {}
  for _, kind in ipairs(radiation_order) do
    inventory[kind] = 0
  end

  return {
    unit_number = entity.unit_number,
    name = entity.name,
    activated = false,
    mode = "offline",
    manual_scram = false,
    power_target = 1,
    power_fraction = 0,
    support_ready = false,
    fuel_ready = true,
    bad_fuel = nil,
    support = {},
    support_present = {},
    missing_support = {},
    burnup_ticks = 0,
    decay_heat = 0,
    core_temperature = 25,
    coolant_in_temperature = 25,
    coolant_out_temperature = 25,
    secondary_in_temperature = 25,
    steam_temperature = 25,
    coolant_flow = 0,
    heat_transfer = 0,
    cooling_deficit = 0,
    pressure = 0,
    water_level = 0,
    containment_integrity = 100,
    damage = 0,
    current_fuel = nil,
    runtime_ticks = 0,
    last_seen_tick = game.tick,
    inventory = inventory
  }
end

local function reactor_is_burning(entity)
  if not entity.valid or not entity.burner then
    return false
  end

  return entity.burner.currently_burning ~= nil or entity.burner.remaining_burning_fuel > 0
end

local function current_fuel_name(entity)
  if not entity.valid or not entity.burner or not entity.burner.currently_burning then
    return nil
  end

  return entity.burner.currently_burning.name
end

local function entity_recipe_name(entity)
  local ok, recipe = pcall(function()
    if entity.get_recipe then
      return entity.get_recipe()
    end

    return nil
  end)

  if ok and recipe then
    return recipe.name
  end

  return nil
end

local function entity_has_any_fluid(entity, allowed)
  local ok, fluidbox = pcall(function()
    return entity.fluidbox
  end)

  if not ok or not fluidbox then
    return false
  end

  local length_ok, length = pcall(function()
    return #fluidbox
  end)

  if not length_ok then
    return false
  end

  for i = 1, length do
    local slot_ok, fluid = pcall(function()
      return fluidbox[i]
    end)

    if slot_ok and fluid and fluid.name and allowed[fluid.name] then
      return true
    end
  end

  return false
end

local radioactive_items = {
  ["fk-hot-spent-fuel-assembly"] = 1.00,
  ["fk-cooled-spent-fuel-assembly"] = 0.35,
  ["fk-loaded-cask"] = 0.22,
  ["fk-plutonium-product"] = 0.80,
  ["fk-ilw-package"] = 0.18,
  ["fk-hlw-glass"] = 0.45,
  ["fk-mox-fuel-assembly"] = 0.30,
  ["uranium-fuel-cell"] = 0.12,
  ["uranium-235"] = 0.16,
  ["uranium-238"] = 0.04
}

local radioactive_fluids = {
  ["fk-contaminated-condensate"] = 0.35,
  ["fk-hlw-solution"] = 0.90,
  ["fk-wet-radioactive-steam"] = 0.28
}

local radioactive_recipes = {
  ["fk-spent-fuel-cooling"] = 0.80,
  ["fk-loaded-cask"] = 0.45,
  ["fk-dry-cask-store"] = 0.30,
  ["fk-spent-fuel-reprocessing"] = 1.00,
  ["fk-hlw-vitrification"] = 0.85,
  ["fk-condensate-cleanup"] = 0.28
}

local function inventory_radioactivity(inventory)
  if not inventory or not inventory.valid then
    return 0
  end

  local level = 0
  for name, weight in pairs(radioactive_items) do
    local count = inventory.get_item_count(name)
    if count and count > 0 then
      level = level + math.min(1.5, count * weight * 0.18)
    end
  end

  return level
end

local function entity_item_radioactivity(entity)
  local level = 0
  local inventories = {
    defines.inventory.assembling_machine_input,
    defines.inventory.assembling_machine_output,
    defines.inventory.chest,
    defines.inventory.fuel,
    defines.inventory.burnt_result
  }

  for _, inventory_id in pairs(inventories) do
    local ok, inventory = pcall(function()
      return entity.get_inventory(inventory_id)
    end)

    if ok and inventory then
      level = level + inventory_radioactivity(inventory)
    end
  end

  return level
end

local function entity_fluid_radioactivity(entity)
  local ok, fluidbox = pcall(function()
    return entity.fluidbox
  end)

  if not ok or not fluidbox then
    return 0
  end

  local length_ok, length = pcall(function()
    return #fluidbox
  end)

  if not length_ok then
    return 0
  end

  local level = 0
  for i = 1, length do
    local slot_ok, fluid = pcall(function()
      return fluidbox[i]
    end)

    if slot_ok and fluid and fluid.name and radioactive_fluids[fluid.name] then
      level = level + math.min(1.5, (fluid.amount or 0) / 100 * radioactive_fluids[fluid.name])
    end
  end

  return level
end

local function entity_is_working(entity)
  local ok, status = pcall(function()
    return entity.status
  end)

  return ok and status == defines.entity_status.working
end

local function radiation_source_activity(entity)
  local item_level = entity_item_radioactivity(entity)
  local fluid_level = entity_fluid_radioactivity(entity)
  local recipe_name = entity_recipe_name(entity)
  local recipe_level = 0

  if recipe_name and radioactive_recipes[recipe_name] and entity_is_working(entity) then
    recipe_level = radioactive_recipes[recipe_name]
  end

  return math.min(1.5, item_level + fluid_level + recipe_level)
end

local function support_is_coupled(entity)
  local check = support_checks[entity.name]
  if not check then
    return true
  end

  if check.fluids and entity_has_any_fluid(entity, check.fluids) then
    return true
  end

  if entity_is_working(entity) then
    local recipe_name = entity_recipe_name(entity)
    if recipe_name and check.recipes and check.recipes[recipe_name] then
      return true
    end
  end

  return false
end

local function scan_reactor_support(entity, profile)
  local counts = {}
  local present = {}
  local support_entities = entity.surface.find_entities_filtered({
    area = {
      {entity.position.x - support_radius, entity.position.y - support_radius},
      {entity.position.x + support_radius, entity.position.y + support_radius}
    },
    name = {
      "fk-dwr-coolant-loop",
      "fk-swr-core-loop",
      "fk-steam-generator",
      "fk-pressurizer",
      "fk-moisture-separator",
      "fk-suppression-pool",
      "fk-eccs-pump"
    }
  })

  for _, support in pairs(support_entities) do
    if support.valid and support.force == entity.force then
      present[support.name] = (present[support.name] or 0) + 1
      if support_is_coupled(support) then
        counts[support.name] = (counts[support.name] or 0) + 1
      end
    end
  end

  local missing = {}
  local ready = true
  for name, required in pairs(profile.required_support or {}) do
    local built = present[name] or 0
    local coupled = counts[name] or 0
    if built < required then
      table.insert(missing, name .. "(fehlt)")
      ready = false
    elseif coupled < required then
      table.insert(missing, name .. "(nicht gekoppelt)")
      ready = false
    end
  end

  return ready, counts, missing, present
end

local function reactor_fuel_supported(reactor_state, profile)
  local fuel = reactor_state.current_fuel
  if not fuel then
    reactor_state.fuel_ready = true
    reactor_state.bad_fuel = nil
    return true
  end

  local accepted = profile.accepted_fuels or {}
  local ready = accepted[fuel] == true
  reactor_state.fuel_ready = ready
  reactor_state.bad_fuel = ready and nil or fuel
  return ready
end

local function set_entity_active(entity, active)
  pcall(function()
    entity.active = active
  end)
end

local function read_fluidbox(entity, slot, fallback_name, fallback_temperature)
  local ok, fluid = pcall(function()
    return entity.fluidbox and entity.fluidbox[slot]
  end)

  if ok and fluid and fluid.name then
    return {
      name = fluid.name,
      amount = fluid.amount or 0,
      temperature = fluid.temperature or fallback_temperature or 25
    }
  end

  return {
    name = fallback_name,
    amount = 0,
    temperature = fallback_temperature or 25
  }
end

local function write_fluidbox(entity, slot, name, amount, temperature)
  if not entity or not entity.valid or not name then
    return false
  end

  local ok = pcall(function()
    if entity.fluidbox then
      entity.fluidbox[slot] = {
        name = name,
        amount = math.max(0, amount or 0),
        temperature = temperature or 25
      }
    end
  end)

  return ok
end

local function flow_factor(amount)
  return clamp((amount or 0) / 100, 0.20, 1.60)
end

local function update_dwr_reactor_temperatures(entity, reactor_state)
  local primary = read_fluidbox(entity, 1, "fk-primary-water", 25)
  local power = reactor_state.power_fraction or 0
  local decay = reactor_state.decay_heat or 0
  local flow = flow_factor(primary.amount)
  local thermal_delta = ((power * 155) + (decay * 1.1)) / flow

  if reactor_state.mode == "offline" and not reactor_state.activated then
    thermal_delta = 0
  elseif thermal_delta < 8 and reactor_state.activated then
    thermal_delta = 8
  end

  local output_temperature = clamp(primary.temperature + thermal_delta, 20, 350)
  local output_amount = math.max(5, primary.amount > 0 and primary.amount or 20)
  write_fluidbox(entity, 3, "fk-hot-primary-water", output_amount, output_temperature)

  reactor_state.coolant_in_temperature = primary.temperature
  reactor_state.coolant_out_temperature = output_temperature
  reactor_state.secondary_in_temperature = reactor_state.secondary_in_temperature or 25
  reactor_state.steam_temperature = reactor_state.steam_temperature or output_temperature
  reactor_state.coolant_flow = primary.amount or 0
  reactor_state.heat_transfer = math.max(0, output_temperature - primary.temperature) * flow
  reactor_state.cooling_deficit = clamp(100 - (primary.amount or 0), 0, 100)
end

local function update_swr_reactor_temperatures(entity, reactor_state)
  local water = read_fluidbox(entity, 1, "water", 25)
  local power = reactor_state.power_fraction or 0
  local decay = reactor_state.decay_heat or 0
  local flow = flow_factor(water.amount)
  local boiling_margin = power > 0.01 and 85 or 0
  local thermal_delta = (boiling_margin + (power * 185) + (decay * 1.25)) / flow

  if reactor_state.mode == "offline" and not reactor_state.activated then
    thermal_delta = 0
  end

  local steam_temperature = clamp(water.temperature + thermal_delta, water.temperature, 500)
  if steam_temperature >= 100 then
    write_fluidbox(entity, 2, "fk-wet-radioactive-steam", math.max(5, water.amount > 0 and water.amount or 20), steam_temperature)
  end

  reactor_state.coolant_in_temperature = water.temperature
  reactor_state.coolant_out_temperature = steam_temperature
  reactor_state.secondary_in_temperature = water.temperature
  reactor_state.steam_temperature = steam_temperature
  reactor_state.coolant_flow = water.amount or 0
  reactor_state.heat_transfer = math.max(0, steam_temperature - water.temperature) * flow
  reactor_state.cooling_deficit = clamp(100 - (water.amount or 0), 0, 100)
end

local function update_reactor_temperatures(entity, reactor_state)
  if entity.name == "fk-dwr-reactor" then
    update_dwr_reactor_temperatures(entity, reactor_state)
  elseif entity.name == "fk-swr-reactor" then
    update_swr_reactor_temperatures(entity, reactor_state)
  end
end

local function update_steam_generator_temperatures(entity)
  local hot_primary = read_fluidbox(entity, 1, "fk-hot-primary-water", 25)
  local feedwater = read_fluidbox(entity, 2, "fk-feedwater", 25)
  local exchange_flow = math.min(flow_factor(hot_primary.amount), flow_factor(feedwater.amount))
  local available_delta = math.max(0, hot_primary.temperature - feedwater.temperature)
  local transferred_delta = clamp(available_delta * 0.58 * exchange_flow, 0, 180)
  local primary_return_temperature = clamp(hot_primary.temperature - transferred_delta, 20, hot_primary.temperature)
  local steam_temperature = feedwater.temperature

  if transferred_delta > 20 then
    steam_temperature = clamp(feedwater.temperature + transferred_delta * 1.25, 100, math.max(100, hot_primary.temperature - 5))
  end

  write_fluidbox(entity, 3, "fk-primary-water", math.max(5, hot_primary.amount * 0.95), primary_return_temperature)
  write_fluidbox(entity, 4, "steam", math.max(0, feedwater.amount), steam_temperature)
end

local function update_moisture_separator_temperatures(entity)
  local wet_steam = read_fluidbox(entity, 1, "fk-wet-radioactive-steam", 100)
  if wet_steam.amount <= 0 then
    return
  end

  local clean_temperature = clamp(wet_steam.temperature - 5, 100, 500)
  write_fluidbox(entity, 2, "fk-clean-steam", wet_steam.amount * 0.85, clean_temperature)
  write_fluidbox(entity, 3, "fk-contaminated-condensate", wet_steam.amount * 0.15, clamp(clean_temperature - 80, 40, 120))
end

local function update_heat_transfer_entities(surface)
  local heat_entities = surface.find_entities_filtered({
    name = {"fk-steam-generator", "fk-moisture-separator"}
  })

  for _, entity in pairs(heat_entities) do
    if entity.valid then
      if entity.name == "fk-steam-generator" then
        update_steam_generator_temperatures(entity)
      elseif entity.name == "fk-moisture-separator" then
        update_moisture_separator_temperatures(entity)
      end
    end
  end
end

local function register_test_fluid_source(entity, slot, fluid_name, amount, temperature)
  if not entity or not entity.valid then
    return
  end

  table.insert(storage.fk.test_fluid_sources, {
    entity = entity,
    slot = slot,
    fluid_name = fluid_name,
    amount = amount,
    temperature = temperature
  })
  write_fluidbox(entity, slot, fluid_name, amount, temperature)
end

local function update_test_fluid_sources()
  local next_sources = {}

  for _, source in pairs(storage.fk.test_fluid_sources or {}) do
    local entity = source.entity
    if entity and entity.valid then
      local current = read_fluidbox(entity, source.slot, source.fluid_name, source.temperature)
      if current.amount < (source.amount or 0) * 0.65 or current.name ~= source.fluid_name then
        write_fluidbox(entity, source.slot, source.fluid_name, source.amount, source.temperature)
      end
      table.insert(next_sources, source)
    end
  end

  storage.fk.test_fluid_sources = next_sources
end

local function reactor_mode_label(mode)
  local labels = {
    offline = "ausgeschaltet",
    startup = "Start-up",
    critical = "kritisch/stabil",
    scram = "SCRAM",
    decay_heat = "Nachzerfallswaerme",
    damaged = "beschaedigt"
  }

  return labels[mode] or mode
end

local function join_names(names)
  if not names or #names == 0 then
    return "-"
  end

  return table.concat(names, ",")
end

local function update_reactor_state(entity, profile, ticks)
  local key = reactor_key(entity)
  local reactor_state = storage.fk.reactors[key] or make_reactor_state(entity)
  reactor_state.name = entity.name
  reactor_state.last_seen_tick = game.tick
  reactor_state.current_fuel = current_fuel_name(entity)

  local support_ready, support_counts, missing_support, support_present = scan_reactor_support(entity, profile)
  reactor_state.support_ready = support_ready
  reactor_state.support = support_counts
  reactor_state.support_present = support_present
  reactor_state.missing_support = missing_support

  local burning = reactor_is_burning(entity)
  local fuel_ready = reactor_fuel_supported(reactor_state, profile)
  local has_eccs = (support_counts["fk-eccs-pump"] or 0) > 0
  local power_target = math.max(0, math.min(1, reactor_state.power_target or 1))
  reactor_state.power_target = power_target

  if reactor_state.manual_scram then
    reactor_state.mode = "scram"
    reactor_state.power_fraction = math.max(0, (reactor_state.power_fraction or 0) - 0.35)
    reactor_state.decay_heat = math.max(reactor_state.decay_heat or 0, 18)
    set_entity_active(entity, false)
  elseif burning and not fuel_ready then
    reactor_state.activated = true
    reactor_state.mode = "damaged"
    reactor_state.power_fraction = 0
    reactor_state.damage = math.min(160, (reactor_state.damage or 0) + 0.80 * (ticks / 60))
    reactor_state.decay_heat = math.min(100, (reactor_state.decay_heat or 0) + 0.25 * (ticks / 60))
    set_entity_active(entity, false)
  elseif burning and not support_ready then
    reactor_state.activated = true
    reactor_state.mode = (reactor_state.damage or 0) >= severe_damage_threshold and "damaged" or "startup"
    reactor_state.power_fraction = math.min(0.35, (reactor_state.power_fraction or 0) + 0.05)
    reactor_state.damage = math.min(160, (reactor_state.damage or 0) + (has_eccs and 0.35 or 1.20) * (ticks / 60))
    reactor_state.decay_heat = math.min(100, (reactor_state.decay_heat or 0) + 0.65 * (ticks / 60))
    set_entity_active(entity, false)
  elseif burning and (reactor_state.damage or 0) >= severe_damage_threshold then
    reactor_state.mode = "damaged"
    reactor_state.power_fraction = 0
    reactor_state.decay_heat = math.min(100, (reactor_state.decay_heat or 0) + 0.30 * (ticks / 60))
    set_entity_active(entity, false)
  elseif burning then
    reactor_state.activated = true
    reactor_state.runtime_ticks = reactor_state.runtime_ticks + ticks
    reactor_state.burnup_ticks = (reactor_state.burnup_ticks or 0) + ticks
    reactor_state.decay_heat = math.min(100, (reactor_state.decay_heat or 0) + 0.22 * (ticks / 60))
    reactor_state.damage = math.max(0, (reactor_state.damage or 0) - (has_eccs and 0.10 or 0.04) * (ticks / 60))
    reactor_state.mode = reactor_state.runtime_ticks < (profile.startup_ticks or 0) and "startup" or "critical"
    local ramp = math.min(1, reactor_state.runtime_ticks / math.max(1, profile.startup_ticks or 1))
    reactor_state.power_fraction = ramp * power_target
    set_entity_active(entity, true)

    for _, kind in ipairs(radiation_order) do
      local kind_profile = radiation_kinds[kind]
      local damage_factor = 1 + ((reactor_state.damage or 0) / 140)
      local gain = kind_profile.buildup_per_second
        * (ticks / 60)
        * profile.activation_rate
        * math.max(0.12, reactor_state.power_fraction)
        * damage_factor
      reactor_state.inventory[kind] = math.min(
        kind_profile.max_inventory,
        (reactor_state.inventory[kind] or 0) + gain
      )
    end
  elseif reactor_state.activated then
    reactor_state.mode = (reactor_state.decay_heat or 0) > 2 and "decay_heat" or "offline"
    reactor_state.power_fraction = 0
    reactor_state.decay_heat = (reactor_state.decay_heat or 0) * math.pow(0.5, ticks / (20 * 60))
    set_entity_active(entity, true)

    for _, kind in ipairs(radiation_order) do
      local kind_profile = radiation_kinds[kind]
      local current = reactor_state.inventory[kind] or 0
      local decay = math.pow(0.5, ticks / kind_profile.half_life_ticks)
      reactor_state.inventory[kind] = current * decay
    end
  else
    reactor_state.mode = "offline"
    reactor_state.power_fraction = 0
    reactor_state.decay_heat = 0
    set_entity_active(entity, true)
  end

  update_reactor_temperatures(entity, reactor_state)

  local coolant_out_temperature = reactor_state.coolant_out_temperature or 25
  local cooling_deficit = reactor_state.cooling_deficit or 0
  reactor_state.core_temperature = math.max(
    25 + (reactor_state.power_fraction or 0) * 95 + (reactor_state.decay_heat or 0) * 1.8,
    coolant_out_temperature + 28 + cooling_deficit * 0.65
  )
  local pressure_temperature_factor = clamp((reactor_state.steam_temperature or coolant_out_temperature) / 300, 0.35, 1.45)
  reactor_state.pressure = (profile.nominal_pressure or 0)
    * math.max(0.05, reactor_state.power_fraction or 0)
    * pressure_temperature_factor
  reactor_state.water_level = support_ready and 100 or (has_eccs and 45 or 15)
  reactor_state.containment_integrity = math.max(0, 100 - (reactor_state.damage or 0))

  storage.fk.reactors[key] = reactor_state
  return reactor_state
end

local function wall_at(surface, position)
  local blockers = surface.find_entities_filtered({
    area = {
      {position.x - 0.22, position.y - 0.22},
      {position.x + 0.22, position.y + 0.22}
    },
    type = "wall",
    limit = 1
  })

  return blockers[1]
end

local function wall_between(surface, from, to)
  local travel = distance(from, to)
  local steps = math.max(1, math.ceil(travel / 0.35))

  for i = 1, steps do
    local ratio = i / steps
    local position = {
      x = from.x + (to.x - from.x) * ratio,
      y = from.y + (to.y - from.y) * ratio
    }
    local wall = wall_at(surface, position)
    if wall then
      return wall
    end
  end

  return nil
end

local function deterministic_unit(value)
  local mixed = math.sin(value) * 10000
  return mixed - math.floor(mixed)
end

local function scatter_particle(particle, shield, wall)
  if not shield.scatter or shield.scatter <= 0 then
    return false
  end

  local speed = math.sqrt(particle.vx * particle.vx + particle.vy * particle.vy)
  if speed <= 0 then
    return false
  end

  local seed = particle.age + particle.x * 17 + particle.y * 29 + (wall.unit_number or 1) * 43
  local roll = deterministic_unit(seed)
  if roll > shield.scatter then
    return false
  end

  local current_angle = atan2(particle.vy, particle.vx)
  local scatter_width = math.pi * (0.25 + shield.scatter * 0.85)
  local delta = (deterministic_unit(seed + 11) - 0.5) * scatter_width
  local new_angle = current_angle + delta

  particle.vx = math.cos(new_angle) * speed
  particle.vy = math.sin(new_angle) * speed
  particle.scattered = true
  return true
end

local function hit_debug_style(hit_type, particle)
  local profile = radiation_kinds[particle.kind]
  local base_color = profile and profile.color or {r = 1, g = 1, b = 1, a = 1}
  local styles = {
    absorbed = {
      text = "ABS",
      radius = 0.52,
      color = {r = 1.00, g = 0.15, b = 0.12, a = 0.70}
    },
    scattered = {
      text = "STR",
      radius = 0.46,
      color = {r = 0.20, g = 0.85, b = 1.00, a = 0.70}
    },
    slowed = {
      text = "SLOW",
      radius = 0.38,
      color = {r = 1.00, g = 0.85, b = 0.18, a = 0.65}
    },
    capture_gamma = {
      text = "CAP->G",
      radius = 0.58,
      color = {r = 1.00, g = 0.55, b = 0.05, a = 0.78}
    }
  }

  local style = styles[hit_type] or styles.slowed
  style.base_color = base_color
  return style
end

local function draw_material_hit(particle, wall, hit_type)
  if not storage.fk.debug_particles then
    return
  end

  local style = hit_debug_style(hit_type, particle)

  rendering.draw_circle({
    surface = wall.surface,
    target = {position = wall.position},
    color = style.color,
    radius = style.radius,
    width = 2,
    filled = false,
    time_to_live = particle_interval + 8
  })

  rendering.draw_text({
    surface = wall.surface,
    target = {position = {wall.position.x, wall.position.y - 0.55}},
    text = style.text,
    color = style.color,
    scale = 0.38,
    alignment = "center",
    vertical_alignment = "middle",
    time_to_live = particle_interval + 8
  })
end

local function add_particle(surface, entity, kind, kind_index, energy, seed)
  if #storage.fk.particles >= max_particles then
    table.remove(storage.fk.particles, 1)
  end

  local profile = radiation_kinds[kind]
  local angle = deterministic_unit(entity.unit_number * 97 + game.tick * 13 + kind_index * 53 + seed * 31) * math.pi * 2
  local speed = profile.speed * (0.75 + (seed % 5) * 0.08)

  table.insert(storage.fk.particles, {
    surface_index = surface.index,
    kind = kind,
    x = entity.position.x,
    y = entity.position.y,
    vx = math.cos(angle) * speed,
    vy = math.sin(angle) * speed,
    initial_speed = speed,
    energy = energy,
    age = 0,
    max_age = profile.max_age,
    blocked = false,
    secondary = false
  })
end

local function add_secondary_particle(surface, position, source_particle, kind, energy, angle_seed)
  if #storage.fk.particles + #storage.fk.pending_particles >= max_particles then
    table.remove(storage.fk.particles, 1)
  end

  local profile = radiation_kinds[kind]
  local angle = deterministic_unit(angle_seed) * math.pi * 2
  local speed = profile.speed * 0.72

  table.insert(storage.fk.pending_particles, {
    surface_index = surface.index,
    kind = kind,
    x = position.x,
    y = position.y,
    vx = math.cos(angle) * speed,
    vy = math.sin(angle) * speed,
    initial_speed = speed,
    energy = energy,
    age = 0,
    max_age = math.floor(profile.max_age * 0.45),
    blocked = false,
    secondary = true,
    parent_kind = source_particle.kind
  })
end

local function maybe_emit_capture_gamma(particle, wall, shield, seed)
  if particle.kind ~= "neutron" or not shield.capture_gamma or shield.capture_gamma <= 0 then
    return false
  end

  if deterministic_unit(seed + 71) > shield.capture_gamma then
    return false
  end

  local gamma_energy = math.max(0.04, math.min(0.22, particle.energy * 0.28))
  add_secondary_particle(wall.surface, wall.position, particle, "gamma", gamma_energy, seed + 97)
  particle.energy = particle.energy * 0.72
  return true
end

local function draw_world_material_hit(particle, surface, position, hit_type)
  if not storage.fk.debug_particles then
    return
  end

  local style = hit_debug_style(hit_type, particle)
  local color = {
    r = style.color.r,
    g = style.color.g,
    b = style.color.b,
    a = 0.42
  }

  rendering.draw_circle({
    surface = surface,
    target = {position = position},
    color = color,
    radius = 0.18,
    width = 1,
    filled = false,
    time_to_live = particle_interval + 4
  })
end

local function apply_material_profile(particle, surface, position, material_name, shield, seed)
  local material_proxy = {
    name = material_name,
    position = position,
    surface = surface,
    unit_number = math.floor(position.x * 1000 + position.y * 100)
  }
  local absorbed = deterministic_unit(seed) < (shield.absorb or 0)
  local scattered = false
  local capture_gamma = false

  if absorbed then
    particle.energy = 0
  else
    particle.energy = particle.energy * (1 - shield.energy_loss)
    particle.vx = particle.vx * (1 - shield.speed_loss)
    particle.vy = particle.vy * (1 - shield.speed_loss)
    scattered = scatter_particle(particle, shield, material_proxy)
    capture_gamma = maybe_emit_capture_gamma(particle, material_proxy, shield, seed)
  end

  if capture_gamma then
    draw_world_material_hit(particle, surface, position, "capture_gamma")
  elseif absorbed then
    draw_world_material_hit(particle, surface, position, "absorbed")
  elseif scattered then
    draw_world_material_hit(particle, surface, position, "scattered")
  else
    draw_world_material_hit(particle, surface, position, "slowed")
  end
end

local function tile_material(surface, position)
  local tile = surface.get_tile(math.floor(position.x), math.floor(position.y))
  if tile and tile.valid and string.find(tile.name, "water", 1, true) then
    return "water"
  end

  return nil
end

local function fluid_material(entity)
  local ok, fluidbox = pcall(function()
    return entity.fluidbox
  end)

  if not ok or not fluidbox then
    return nil
  end

  local length_ok, length = pcall(function()
    return #fluidbox
  end)

  if not length_ok then
    return nil
  end

  for i = 1, length do
    local slot_ok, fluid = pcall(function()
      return fluidbox[i]
    end)

    if slot_ok and fluid and fluid.name then
      if fluid.name == "fk-borated-water" then
        return "borated_fluid"
      end

      if fluid.name == "fk-heavy-water" then
        return "heavy_water"
      end

      if fluid.name == "fk-contaminated-condensate" or fluid.name == "fk-hlw-solution" then
        return "borated_fluid"
      end

      if fluid.name == "water"
        or fluid.name == "fk-feedwater"
        or fluid.name == "fk-distilled-water"
        or fluid.name == "fk-primary-water"
        or fluid.name == "fk-secondary-water" then
        return "water"
      end
    end
  end

  return nil
end

local function entity_material(entity)
  if not entity or not entity.valid or entity.type == "wall" or entity.type == "character" then
    return nil
  end

  if entity.type == "unit" or entity.type == "unit-spawner" then
    return nil
  end

  if entity.type == "turret" and entity.force and entity.force.name == "enemy" then
    return nil
  end

  if entity.type == "tree" then
    return "organic"
  end

  if entity.type == "resource" then
    return "mineral"
  end

  if entity.type == "simple-entity" or entity.type == "simple-entity-with-owner" then
    if string.find(entity.name, "rock", 1, true) then
      return "mineral"
    end

    return "organic"
  end

  local fluid = fluid_material(entity)
  if fluid then
    return fluid
  end

  if metal_entity_types[entity.type] then
    return "metal"
  end

  return nil
end

local function apply_world_materials(particle, surface, position)
  local tile = tile_material(surface, position)
  if tile then
    local shield = world_materials[tile][particle.kind]
    local seed = particle.age + position.x * 13 + position.y * 17
    apply_material_profile(particle, surface, position, tile, shield, seed)
  end

  if particle.energy <= 0.025 then
    return
  end

  local entities = surface.find_entities_filtered({
    area = {
      {position.x - 0.28, position.y - 0.28},
      {position.x + 0.28, position.y + 0.28}
    },
    limit = 4
  })

  for _, entity in pairs(entities) do
    local material = entity_material(entity)
    if material then
      local shield = world_materials[material][particle.kind]
      local seed = particle.age + (entity.unit_number or 1) * 23 + position.x * 29 + position.y * 31
      apply_material_profile(particle, surface, position, material, shield, seed)
      return
    end
  end
end

local function apply_wall_shielding(particle, wall)
  local material = wall_shielding[wall.name] or default_wall_shielding
  local shield = material[particle.kind] or default_wall_shielding[particle.kind]
  local seed = particle.age + particle.x * 31 + particle.y * 37 + (wall.unit_number or 1) * 19
  local absorbed = deterministic_unit(seed) < (shield.absorb or 0)
  local capture_gamma = false
  local scattered = false

  if absorbed then
    particle.energy = 0
  else
    particle.energy = particle.energy * (1 - shield.energy_loss)
  end

  particle.vx = particle.vx * (1 - shield.speed_loss)
  particle.vy = particle.vy * (1 - shield.speed_loss)
  particle.last_wall = wall.name
  particle.blocked = true
  particle.absorbed = absorbed

  if not absorbed then
    scattered = scatter_particle(particle, shield, wall)
    capture_gamma = maybe_emit_capture_gamma(particle, wall, shield, seed)
  end

  if capture_gamma then
    draw_material_hit(particle, wall, "capture_gamma")
  elseif absorbed then
    draw_material_hit(particle, wall, "absorbed")
  elseif scattered then
    draw_material_hit(particle, wall, "scattered")
  else
    draw_material_hit(particle, wall, "slowed")
  end
end

local function particle_speed(particle)
  return math.sqrt(particle.vx * particle.vx + particle.vy * particle.vy)
end

local function spawn_particles_for(entity, profile, reactor_state)
  if not reactor_state.activated then
    return
  end

  for kind_index, kind in ipairs(radiation_order) do
    local kind_profile = radiation_kinds[kind]
    local inventory = reactor_state.inventory[kind] or 0
    local level = inventory / kind_profile.max_inventory
    if level > 0.01 then
      local emission = profile.emissions[kind] or 1
      local desired = level * emission * 2.2
      local whole = math.floor(desired)
      local remainder = desired - whole
      local seed = 1

      for _ = 1, whole do
        add_particle(entity.surface, entity, kind, kind_index, math.min(1, level * emission), seed)
        seed = seed + 1
      end

      local chance_value = math.abs(math.sin(entity.unit_number + game.tick + kind_index * 17))
      if chance_value < remainder then
        add_particle(entity.surface, entity, kind, kind_index, math.min(1, level * emission), seed)
      end
    end
  end
end

local function make_source_state(entity, profile, activity)
  local inventory = {}
  for _, kind in ipairs(radiation_order) do
    local kind_profile = radiation_kinds[kind]
    inventory[kind] = kind_profile.max_inventory * (profile.source_level or 0.25) * (activity or 0)
  end

  return {
    unit_number = entity.unit_number,
    name = entity.name,
    activated = (activity or 0) > 0.01,
    mode = "waste-source",
    activity = activity or 0,
    runtime_ticks = 0,
    last_seen_tick = game.tick,
    inventory = inventory
  }
end

local function update_radiation_source_state(entity, profile, ticks)
  local key = reactor_key(entity)
  local activity = radiation_source_activity(entity)
  local source_state = storage.fk.sources[key] or make_source_state(entity, profile, activity)
  source_state.last_seen_tick = game.tick
  source_state.runtime_ticks = (source_state.runtime_ticks or 0) + ticks
  source_state.activity = activity
  source_state.activated = activity > 0.01

  for _, kind in ipairs(radiation_order) do
    local kind_profile = radiation_kinds[kind]
    local target = kind_profile.max_inventory * (profile.source_level or 0.25) * activity
    local current = source_state.inventory[kind] or 0
    if activity > 0.01 then
      source_state.inventory[kind] = current + (target - current) * 0.08
    else
      local decay = math.pow(0.5, ticks / kind_profile.half_life_ticks)
      source_state.inventory[kind] = current * decay
    end
  end

  storage.fk.sources[key] = source_state
  return source_state
end

local function reactor_signal_values(reactor_state)
  local alpha = reactor_state.inventory.alpha or 0
  local beta = reactor_state.inventory.beta or 0
  local gamma = reactor_state.inventory.gamma or 0
  local neutron = reactor_state.inventory.neutron or 0

  return {
    core_temperature = reactor_state.core_temperature or 25,
    pressure = reactor_state.pressure or 0,
    water_level = reactor_state.water_level or 0,
    power_fraction = reactor_state.power_fraction or 0,
    decay_heat = reactor_state.decay_heat or 0,
    containment_integrity = reactor_state.containment_integrity or 100,
    damage = reactor_state.damage or 0,
    burnup_ticks = reactor_state.burnup_ticks or 0,
    coolant_in_temperature = reactor_state.coolant_in_temperature or 25,
    coolant_out_temperature = reactor_state.coolant_out_temperature or 25,
    secondary_in_temperature = reactor_state.secondary_in_temperature or 25,
    steam_temperature = reactor_state.steam_temperature or 25,
    coolant_flow = reactor_state.coolant_flow or 0,
    heat_transfer = reactor_state.heat_transfer or 0,
    cooling_deficit = reactor_state.cooling_deficit or 0,
    total_radiation = alpha + beta + gamma + neutron,
    mode_code = mode_codes[reactor_state.mode or "offline"] or 0,
    alpha_inventory = alpha,
    beta_inventory = beta,
    gamma_inventory = gamma,
    neutron_inventory = neutron
  }
end

local function write_interface_signals(interface, reactor_state)
  local behavior_ok, behavior = pcall(function()
    return interface.get_or_create_control_behavior()
  end)

  if not behavior_ok or not behavior then
    return false
  end

  local values = reactor_state and reactor_signal_values(reactor_state) or {}
  local parameters = {}
  for index, definition in ipairs(circuit_signals) do
    local raw = (values[definition.field] or 0) * definition.scale
    parameters[index] = {
      index = index,
      signal = {type = "virtual", name = definition.signal},
      count = math.floor(raw + 0.5)
    }
  end

  local ok = pcall(function()
    behavior.parameters = {parameters = parameters}
    behavior.enabled = true
  end)

  return ok
end

local function nearest_reactor_for_interface(interface)
  local reactors = interface.surface.find_entities_filtered({
    area = {
      {interface.position.x - interface_radius, interface.position.y - interface_radius},
      {interface.position.x + interface_radius, interface.position.y + interface_radius}
    },
    name = {"fk-swr-reactor", "fk-dwr-reactor"}
  })

  local best = nil
  local best_distance = nil
  for _, reactor in pairs(reactors) do
    if reactor.valid and reactor.force == interface.force then
      local range = distance(interface.position, reactor.position)
      if not best_distance or range < best_distance then
        best = reactor
        best_distance = range
      end
    end
  end

  return best, best_distance
end

local function update_reactor_interfaces()
  local seen = {}

  for _, surface in pairs(game.surfaces) do
    local interfaces = surface.find_entities_filtered({name = "fk-reactor-interface"})
    for _, interface in pairs(interfaces) do
      if interface.valid then
        local reactor, range = nearest_reactor_for_interface(interface)
        local reactor_state = nil
        if reactor then
          reactor_state = storage.fk.reactors[reactor_key(reactor)] or make_reactor_state(reactor)
        end

        local signal_write_ok = write_interface_signals(interface, reactor_state)
        storage.fk.interfaces[reactor_key(interface)] = {
          unit_number = interface.unit_number,
          last_seen_tick = game.tick,
          linked_reactor = reactor and reactor.unit_number or nil,
          linked_name = reactor and reactor.name or nil,
          linked_distance = range,
          signal_write_ok = signal_write_ok
        }
        seen[reactor_key(interface)] = true
      end
    end
  end

  for key, interface_state in pairs(storage.fk.interfaces) do
    if not seen[key] and game.tick - (interface_state.last_seen_tick or 0) > 600 then
      storage.fk.interfaces[key] = nil
    end
  end
end

local function armor_damage_modifier(player, kind)
  local armor_name = equipped_armor_name(player)

  if kind == "alpha" and armor_name then
    return 0.08
  end

  if kind == "beta" and beta_safe_armors[armor_name or ""] then
    return 0.18
  end

  if kind == "gamma" then
    return math.max(0.15, 1 - (lead_module_count(player) * 0.15))
  end

  return 1
end

local function damage_biological_targets(surface, position, particle, profile)
  local targets = surface.find_entities_filtered({
    area = {
      {position.x - profile.hit_radius, position.y - profile.hit_radius},
      {position.x + profile.hit_radius, position.y + profile.hit_radius}
    },
    force = "enemy",
    type = {"unit", "unit-spawner", "turret"},
    limit = 4
  })

  for _, target in pairs(targets) do
    if target.valid then
      local range = distance(position, target.position)
      if range <= profile.hit_radius then
        local proximity = 1 - (range / profile.hit_radius)
        local amount = profile.damage
          * particle.energy
          * (biological_target_damage[particle.kind] or 0.5)
          * proximity

        if amount > 0 then
          target.damage(amount, "neutral", profile.damage_type)
          particle.energy = particle.energy * (1 - math.min(0.35, (profile.deposit_fraction or 0.1) * proximity))
        end
      end
    end
  end
end

local function draw_particle(particle, kind_profile, surface)
  if not storage.fk.debug_particles then
    return
  end

  local alpha = math.max(0.18, math.min(0.95, particle.energy))
  local color = {
    r = kind_profile.color.r,
    g = kind_profile.color.g,
    b = kind_profile.color.b,
    a = alpha
  }

  rendering.draw_circle({
    surface = surface,
    target = {position = {particle.x, particle.y}},
    color = color,
    radius = kind_profile.radius + particle.energy * 0.08,
    filled = true,
    time_to_live = particle_interval + 2
  })

  rendering.draw_text({
    surface = surface,
    target = {position = {particle.x, particle.y - 0.25}},
    text = kind_profile.label,
    color = color,
    scale = 0.45,
    alignment = "center",
    vertical_alignment = "middle",
    time_to_live = particle_interval + 2
  })
end

local function update_particles(ticks)
  local next_particles = {}
  storage.fk.pending_particles = {}

  for _, particle in pairs(storage.fk.particles) do
    local surface = game.surfaces[particle.surface_index]
    local profile = radiation_kinds[particle.kind]

    if surface and profile then
      particle.energy = particle.energy or particle.charge or 0
      particle.charge = nil

      local previous_position = {x = particle.x, y = particle.y}
      particle.x = particle.x + particle.vx * ticks
      particle.y = particle.y + particle.vy * ticks
      particle.age = particle.age + ticks
      particle.energy = particle.energy * math.pow(profile.flight_decay, ticks)
      particle.vx = particle.vx * math.pow(profile.speed_decay, ticks)
      particle.vy = particle.vy * math.pow(profile.speed_decay, ticks)

      local position = {x = particle.x, y = particle.y}
      local wall = wall_between(surface, previous_position, position)
      if wall then
        apply_wall_shielding(particle, wall)
      else
        apply_world_materials(particle, surface, position)
      end

      if particle.energy > 0.025 then
        damage_biological_targets(surface, position, particle, profile)
      end

      for _, player in pairs(game.connected_players) do
        if player.character and player.character.valid and player.surface == surface then
          local range = distance(position, player.position)
          if range <= profile.hit_radius then
            local proximity = 1 - (range / profile.hit_radius)
            local speed_factor = math.min(1.25, particle_speed(particle) / (particle.initial_speed or profile.speed))
            local deposited_energy = particle.energy * (0.65 + proximity * 0.35)
            local amount = profile.damage
              * deposited_energy
              * speed_factor
              * proximity
              * armor_damage_modifier(player, particle.kind)
            damage_player(player, amount, profile.damage_type)
            particle.energy = particle.energy * (1 - math.min(0.5, (profile.deposit_fraction or 0.1) * proximity))
          end
        end
      end

      if particle.age < particle.max_age and particle.energy > 0.025 and particle_speed(particle) > 0.003 then
        draw_particle(particle, profile, surface)
        table.insert(next_particles, particle)
      end
    end
  end

  for _, particle in pairs(storage.fk.pending_particles) do
    if #next_particles >= max_particles then
      table.remove(next_particles, 1)
    end
    table.insert(next_particles, particle)
  end

  storage.fk.pending_particles = {}
  storage.fk.particles = next_particles
end

local function update_reactors(ticks)
  local seen = {}
  local seen_sources = {}

  for _, surface in pairs(game.surfaces) do
    local reactors = surface.find_entities_filtered({name = {"fk-swr-reactor", "fk-dwr-reactor"}})
    for _, reactor in pairs(reactors) do
      local profile = reactor_profiles[reactor.name]
      if profile and reactor.valid then
        local reactor_state = update_reactor_state(reactor, profile, ticks)
        seen[reactor_key(reactor)] = true
        spawn_particles_for(reactor, profile, reactor_state)
      end
    end

    local sources = surface.find_entities_filtered({
      name = {
        "fk-spent-fuel-pool",
        "fk-cask-loading-station",
        "fk-dry-cask-storage",
        "fk-hot-cell",
        "fk-radioactive-steam-turbine"
      }
    })
    for _, source in pairs(sources) do
      local profile = radiation_source_profiles[source.name]
      if profile and source.valid then
        local source_state = update_radiation_source_state(source, profile, ticks)
        seen_sources[reactor_key(source)] = true
        spawn_particles_for(source, profile, source_state)
      end
    end

    update_heat_transfer_entities(surface)
  end

  for key, reactor_state in pairs(storage.fk.reactors) do
    if not seen[key] and game.tick - (reactor_state.last_seen_tick or 0) > 600 then
      storage.fk.reactors[key] = nil
    end
  end

  for key, source_state in pairs(storage.fk.sources) do
    if not seen_sources[key] and game.tick - (source_state.last_seen_tick or 0) > 600 then
      storage.fk.sources[key] = nil
    end
  end

  update_reactor_interfaces()
end

local function update_lead_speed_penalty()
  for _, player in pairs(game.connected_players) do
    if player.character then
      player.character_running_speed_modifier = -(lead_module_count(player) * 0.03)
    end
  end
end

local function print_selected_reactor_status(player)
  local selected = player.selected
  if not selected or not reactor_profiles[selected.name] then
    player.print("Kein Kernkraftwerk-Reaktor ausgewaehlt.")
    return
  end

  local reactor_state = storage.fk.reactors[reactor_key(selected)] or make_reactor_state(selected)
  player.print(
    string.format(
      "Reaktor %s | Zustand=%s | Leistung=%.0f%% | Temp=%.0f C | Druck=%.1f bar | Wasser=%.0f%% | Containment=%.0f%% | Fuel=%s%s",
      selected.name,
      reactor_mode_label(reactor_state.mode or "offline"),
      (reactor_state.power_fraction or 0) * 100,
      reactor_state.core_temperature or 25,
      reactor_state.pressure or 0,
      reactor_state.water_level or 0,
      reactor_state.containment_integrity or 100,
      reactor_state.current_fuel or "-",
      reactor_state.bad_fuel and " (falsch)" or ""
    )
  )
  player.print(
    string.format(
      "Laufzeit=%.1fs | Abbrand=%.1fs | Nachwaerme=%.1f | Kuehlmittel %.0f->%.0f C | Dampf %.0f C | Flow %.0f | Defizit %.0f",
      reactor_state.runtime_ticks / 60,
      (reactor_state.burnup_ticks or 0) / 60,
      reactor_state.decay_heat or 0,
      reactor_state.coolant_in_temperature or 25,
      reactor_state.coolant_out_temperature or 25,
      reactor_state.steam_temperature or 25,
      reactor_state.coolant_flow or 0,
      reactor_state.cooling_deficit or 0
    )
  )
  player.print(
    string.format(
      "Fehlende Hilfssysteme=%s | A=%.1f B=%.1f G=%.1f N=%.1f",
      join_names(reactor_state.missing_support),
      reactor_state.inventory.alpha or 0,
      reactor_state.inventory.beta or 0,
      reactor_state.inventory.gamma or 0,
      reactor_state.inventory.neutron or 0
    )
  )
end

local function print_selected_interface_status(player)
  local selected = player.selected
  if not selected or selected.name ~= "fk-reactor-interface" then
    player.print("Kein Reaktor-Circuit-Interface ausgewaehlt.")
    return
  end

  local reactor, range = nearest_reactor_for_interface(selected)
  if not reactor then
    player.print("Interface: kein Reaktor im Kopplungsradius.")
    return
  end

  local reactor_state = storage.fk.reactors[reactor_key(reactor)] or make_reactor_state(reactor)
  local interface_state = storage.fk.interfaces[reactor_key(selected)] or {}
  player.print(
    string.format(
      "Interface gekoppelt mit %s #%s in %.1f Tiles | Zustand=%s | Leistung=%.0f%% | Signale=%s | Signal T/P/W/L/H/C/D/B/R/S/A/E/G/N/I/O/U/F/X",
      reactor.name,
      reactor.unit_number,
      range or 0,
      reactor_mode_label(reactor_state.mode or "offline"),
      (reactor_state.power_fraction or 0) * 100,
      interface_state.signal_write_ok == false and "FEHLER" or "OK"
    )
  )
end

local ui_label_names = {
  "fk_status_label",
  "fk_operation_label",
  "fk_cooling_label",
  "fk_thermal_label",
  "fk_safety_label",
  "fk_radiation_label",
  "fk_interface_label"
}

local function selected_reactor_for_ui(player)
  local selected = player.selected
  if selected and selected.valid and (reactor_profiles[selected.name] or selected.name == "fk-reactor-interface") then
    storage.fk.ui_last_selected[player.index] = selected
  else
    selected = storage.fk.ui_last_selected[player.index]
  end

  if not selected or not selected.valid then
    storage.fk.ui_last_selected[player.index] = nil
    return nil, nil, nil, nil
  end

  if reactor_profiles[selected.name] then
    local state = storage.fk.reactors[reactor_key(selected)] or make_reactor_state(selected)
    return selected, state, "Reaktor", 0
  end

  if selected.name == "fk-reactor-interface" then
    local reactor, range = nearest_reactor_for_interface(selected)
    if reactor then
      local state = storage.fk.reactors[reactor_key(reactor)] or make_reactor_state(reactor)
      return reactor, state, "Interface", range
    end

    return nil, nil, "Interface", nil
  end

  return nil, nil, nil, nil
end

local function reactor_ui_frame(player)
  local frame = player.gui.top.fk_reactor_status_frame
  if frame and frame.valid then
    for _, label_name in ipairs(ui_label_names) do
      if not frame[label_name] then
        frame.add({type = "label", name = label_name, caption = "-"})
      end
    end

    return frame
  end

  frame = player.gui.top.add({
    type = "frame",
    name = "fk_reactor_status_frame",
    caption = "Kernkraftwerk",
    direction = "vertical"
  })

  for _, label_name in ipairs(ui_label_names) do
    frame.add({type = "label", name = label_name, caption = "-"})
  end

  return frame
end

local function destroy_reactor_ui(player)
  local frame = player.gui.top.fk_reactor_status_frame
  if frame and frame.valid then
    frame.destroy()
  end
end

local function update_player_reactor_ui(player)
  if not player or not player.valid then
    return
  end

  if not storage.fk.ui_enabled[player.index] then
    destroy_reactor_ui(player)
    return
  end

  local frame = reactor_ui_frame(player)
  local reactor, state, source, range = selected_reactor_for_ui(player)
  if not reactor or not state then
    frame.fk_status_label.caption = source == "Interface"
      and "Interface: kein Reaktor im Kopplungsradius"
      or "Waehle einen Reaktor oder ein Interface aus."
    frame.fk_operation_label.caption = "-"
    frame.fk_cooling_label.caption = "-"
    frame.fk_thermal_label.caption = "-"
    frame.fk_safety_label.caption = "-"
    frame.fk_radiation_label.caption = "-"
    frame.fk_interface_label.caption = "UI: /fk-ui ausblenden"
    return
  end

  local values = reactor_signal_values(state)
  frame.fk_status_label.caption = string.format(
    "%s #%s | %s",
    reactor.name,
    reactor.unit_number,
    reactor_mode_label(state.mode or "offline")
  )
  frame.fk_operation_label.caption = string.format(
    "Leistung %.0f%% / Ziel %.0f%% | Laufzeit %.0fs | Abbrand %.0fs",
    (state.power_fraction or 0) * 100,
    (state.power_target or 0) * 100,
    (state.runtime_ticks or 0) / 60,
    (state.burnup_ticks or 0) / 60
  )
  frame.fk_cooling_label.caption = string.format(
    "Temp %.0f C | Druck %.1f bar | Wasser %.0f%% | Nachwaerme %.1f",
    values.core_temperature,
    values.pressure,
    values.water_level,
    values.decay_heat
  )
  frame.fk_thermal_label.caption = string.format(
    "Kuehlmittel %.0f->%.0f C | Dampf %.0f C | Flow %.0f | Defizit %.0f",
    values.coolant_in_temperature,
    values.coolant_out_temperature,
    values.steam_temperature,
    values.coolant_flow,
    values.cooling_deficit
  )
  frame.fk_safety_label.caption = string.format(
    "Containment %.0f%% | Schaden %.1f | Fehlend: %s",
    values.containment_integrity,
    values.damage,
    join_names(state.missing_support)
  )
  frame.fk_radiation_label.caption = string.format(
    "Strahlung R %.1f | A %.1f B %.1f G %.1f N %.1f",
    values.total_radiation,
    values.alpha_inventory,
    values.beta_inventory,
    values.gamma_inventory,
    values.neutron_inventory
  )
  frame.fk_interface_label.caption = source == "Interface"
    and string.format("Quelle: Interface, Abstand %.1f Tiles", range or 0)
    or "Quelle: direkt ausgewaehlter Reaktor"
end

local function update_reactor_ui()
  for _, player in pairs(game.connected_players) do
    update_player_reactor_ui(player)
  end
end

local test_items = {
  {name = "fk-swr-reactor", count = 2},
  {name = "fk-dwr-reactor", count = 2},
  {name = "fk-reactor-interface", count = 4},
  {name = "fk-dwr-coolant-loop", count = 4},
  {name = "fk-swr-core-loop", count = 4},
  {name = "fk-radioactive-steam-turbine", count = 4},
  {name = "uranium-fuel-cell", count = 50},
  {name = "fk-dwr-fuel-assembly", count = 20},
  {name = "fk-swr-fuel-assembly", count = 20},
  {name = "fk-steam-generator", count = 4},
  {name = "fk-pressurizer", count = 4},
  {name = "fk-moisture-separator", count = 4},
  {name = "fk-suppression-pool", count = 4},
  {name = "fk-eccs-pump", count = 4},
  {name = "fk-spent-fuel-pool", count = 2},
  {name = "fk-cask-loading-station", count = 2},
  {name = "fk-dry-cask-storage", count = 2},
  {name = "fk-hot-cell", count = 2},
  {name = "fk-hot-spent-fuel-assembly", count = 10},
  {name = "fk-cooled-spent-fuel-assembly", count = 10},
  {name = "fk-empty-cask", count = 10},
  {name = "fk-loaded-cask", count = 10},
  {name = "pipe", count = 200},
  {name = "substation", count = 20},
  {name = "solar-panel", count = 80},
  {name = "radar", count = 12},
  {name = "stone-wall", count = 200},
  {name = "fk-lead-wall", count = 200},
  {name = "fk-lead-reinforced-concrete-wall", count = 200},
  {name = "fk-reinforced-radiation-suit", count = 1},
  {name = "fk-lead-shielding-module", count = 10}
}

local function give_test_items(player)
  player.cheat_mode = true
  player.surface.always_day = true
  pcall(function()
    player.force.research_all_technologies()
  end)

  for _, item in pairs(test_items) do
    player.insert({name = item.name, count = item.count})
  end

  storage.fk.debug_particles = true
  storage.fk.ui_enabled[player.index] = true
  update_player_reactor_ui(player)
  player.print("Kernkraftwerk-Testsetup: Items erhalten, Cheatmode aktiv, Technologien erforscht, Partikeldebug AN.")
end

local function try_create(surface, name, position, force, direction)
  local options = {name = name, position = position, force = force, direction = direction}
  if surface.can_place_entity(options) then
    return surface.create_entity(options)
  end

  return nil
end

local function clear_test_area(surface, center)
  local area = {
    {center.x - 24, center.y - 20},
    {center.x + 34, center.y + 28}
  }
  local removed = 0
  local blockers = surface.find_entities_filtered({
    area = area,
    type = {"tree", "simple-entity", "resource", "cliff"}
  })

  for _, blocker in pairs(blockers) do
    if blocker.valid and blocker.force and blocker.force.name == "neutral" then
      blocker.destroy()
      removed = removed + 1
    end
  end

  pcall(function()
    surface.destroy_decoratives({area = area})
  end)

  return removed
end

local function build_test_wall_line(surface, name, x, center_y, force)
  local placed = 0

  for y = center_y - 10, center_y + 10 do
    if try_create(surface, name, {x = x, y = y}, force) then
      placed = placed + 1
    end
  end

  return placed
end

local function try_set_recipe(entity, recipe)
  if entity and entity.valid and recipe then
    pcall(function()
      entity.set_recipe(recipe)
    end)
  end
end

local function try_insert_fuel(entity, fuel_name, count)
  if entity and entity.valid and fuel_name then
    local fuel_inventory = entity.get_fuel_inventory()
    if fuel_inventory then
      fuel_inventory.insert({name = fuel_name, count = count or 1})
    end
  end
end

local function try_insert_item(entity, item_name, count)
  if entity and entity.valid and item_name then
    local inventory = entity.get_inventory(defines.inventory.assembling_machine_input)
    if inventory then
      inventory.insert({name = item_name, count = count or 1})
    end
  end
end

local function try_set_fluid(entity, fluid_name, amount, temperature, slot)
  if not entity or not entity.valid or not fluid_name then
    return
  end

  pcall(function()
    local fluidbox = entity.fluidbox
    if not fluidbox then
      return
    end

    if slot then
      fluidbox[slot] = {
        name = fluid_name,
        amount = amount or 100,
        temperature = temperature or 25
      }
      return
    end

    for i = 1, #fluidbox do
      fluidbox[i] = {
        name = fluid_name,
        amount = amount or 100,
        temperature = temperature or 25
      }
      return
    end
  end)
end

local function build_pipe_line(surface, from_x, to_x, y, force)
  local placed = 0
  local step = from_x <= to_x and 1 or -1

  for x = from_x, to_x, step do
    if try_create(surface, "pipe", {x = x, y = y}, force) then
      placed = placed + 1
    end
  end

  return placed
end

local function build_vertical_pipe_line(surface, x, from_y, to_y, force)
  local placed = 0
  local step = from_y <= to_y and 1 or -1

  for y = from_y, to_y, step do
    if try_create(surface, "pipe", {x = x, y = y}, force) then
      placed = placed + 1
    end
  end

  return placed
end

local function draw_test_label(surface, position, text, color)
  rendering.draw_text({
    surface = surface,
    target = {position = position},
    text = text,
    color = color or {r = 1, g = 1, b = 1, a = 1},
    scale = 0.78,
    alignment = "center",
    vertical_alignment = "middle",
    time_to_live = 60 * 60 * 30
  })
end

local function draw_test_path_label(surface, from_position, to_position, text, color)
  local center = {
    x = (from_position.x + to_position.x) / 2,
    y = (from_position.y + to_position.y) / 2 - 0.55
  }

  rendering.draw_line({
    surface = surface,
    from = from_position,
    to = to_position,
    color = color,
    width = 3,
    time_to_live = 60 * 60 * 30
  })

  draw_test_label(surface, center, text, color)
end

local function build_test_power(surface, position, force)
  local placed = 0
  local substation_positions = {
    {x = position.x - 6, y = position.y - 8},
    {x = position.x + 7, y = position.y - 8},
    {x = position.x - 6, y = position.y + 7},
    {x = position.x + 7, y = position.y + 7},
    {x = position.x + 18, y = position.y},
    {x = position.x + 18, y = position.y + 12},
    {x = position.x + 32, y = position.y},
    {x = position.x + 44, y = position.y}
  }

  for _, substation_position in pairs(substation_positions) do
    if try_create(surface, "substation", substation_position, force) then
      placed = placed + 1
    end
  end

  local start_x = math.floor(position.x + 20)
  local start_y = math.floor(position.y - 8)
  for row = 0, 3 do
    for column = 0, 9 do
      if try_create(surface, "solar-panel", {x = start_x + column * 3, y = start_y + row * 3}, force) then
        placed = placed + 1
      end
    end
  end

  local load_positions = {
    {x = position.x + 23, y = position.y + 7},
    {x = position.x + 26, y = position.y + 7},
    {x = position.x + 23, y = position.y + 11},
    {x = position.x + 26, y = position.y + 11}
  }

  for _, load_position in pairs(load_positions) do
    if try_create(surface, "radar", load_position, force) then
      placed = placed + 1
    end
  end

  return placed
end

local function build_dwr_test_block(surface, position, force)
  local reactor = try_create(surface, "fk-dwr-reactor", position, force)

  if reactor and reactor.valid then
    try_set_recipe(reactor, "fk-dwr-core-heating")
    try_insert_fuel(reactor, "fk-dwr-fuel-assembly", 1)
    register_test_fluid_source(reactor, 1, "fk-primary-water", 200, 150)
    register_test_fluid_source(reactor, 2, "fk-borated-water", 50, 25)
    try_set_fluid(reactor, "fk-hot-primary-water", 100, 285, 3)
  end

  local steam_generator = try_create(surface, "fk-steam-generator", {x = position.x + 7, y = position.y}, force)
  try_set_recipe(steam_generator, "fk-dwr-steam-generation")
  try_set_fluid(steam_generator, "fk-hot-primary-water", 100, 285, 1)
  register_test_fluid_source(steam_generator, 2, "fk-feedwater", 200, 25)
  try_set_fluid(steam_generator, "fk-primary-water", 95, 150, 3)
  try_set_fluid(steam_generator, "steam", 100, 215, 4)

  local turbine = try_create(surface, "steam-turbine", {x = position.x + 14, y = position.y}, force, defines.direction.east)
  try_set_fluid(turbine, "steam", 200, 215, 1)

  local pressurizer = try_create(surface, "fk-pressurizer", {x = position.x, y = position.y + 5}, force)
  try_set_recipe(pressurizer, "fk-dwr-primary-loop")
  try_set_fluid(pressurizer, "fk-primary-water", 100, 290, 1)

  local eccs = try_create(surface, "fk-eccs-pump", {x = position.x - 5, y = position.y + 5}, force)
  try_set_recipe(eccs, "fk-eccs-injection")
  try_insert_item(eccs, "fk-boron-carbide", 10)
  register_test_fluid_source(eccs, 1, "fk-borated-water", 100, 25)

  local interface = try_create(surface, "fk-reactor-interface", {x = position.x - 5, y = position.y}, force)
  build_pipe_line(surface, math.floor(position.x + 2), math.floor(position.x + 5), math.floor(position.y), force)
  build_pipe_line(surface, math.floor(position.x + 9), math.floor(position.x + 11), math.floor(position.y), force)
  build_pipe_line(surface, math.floor(position.x - 4), math.floor(position.x - 2), math.floor(position.y - 1), force)
  build_pipe_line(surface, math.floor(position.x - 4), math.floor(position.x - 2), math.floor(position.y + 1), force)
  build_pipe_line(surface, math.floor(position.x - 2), math.floor(position.x + 7), math.floor(position.y + 2), force)
  build_vertical_pipe_line(surface, math.floor(position.x - 2), math.floor(position.y - 1), math.floor(position.y + 2), force)

  local blue = {r = 0.2, g = 0.65, b = 1.0, a = 0.95}
  local grey = {r = 0.82, g = 0.82, b = 0.82, a = 0.95}
  local cyan = {r = 0.4, g = 0.95, b = 1.0, a = 0.95}
  draw_test_label(surface, {x = position.x + 7, y = position.y - 4.2}, "DWR: geschlossener Primaerkreis", cyan)
  draw_test_label(surface, {x = position.x, y = position.y - 2.8}, "DWR Reaktor\nPrimaer/Bor rein\nheiss raus", blue)
  draw_test_label(surface, {x = position.x + 7, y = position.y - 2.8}, "Dampferzeuger\ntrennt Kreise", blue)
  draw_test_label(surface, {x = position.x + 14, y = position.y - 2.8}, "konventionelle\nDampfturbine", grey)
  draw_test_label(surface, {x = position.x, y = position.y + 7.4}, "Druckhalter", blue)
  draw_test_label(surface, {x = position.x - 5, y = position.y + 7.4}, "ECCS\nBorwasser", cyan)
  draw_test_label(surface, {x = position.x - 5, y = position.y - 1.8}, "Circuit\nInterface", cyan)
  draw_test_path_label(
    surface,
    {x = position.x + 2, y = position.y},
    {x = position.x + 5, y = position.y},
    "Primaer raus dynamisch",
    blue
  )
  draw_test_path_label(
    surface,
    {x = position.x + 7, y = position.y + 2},
    {x = position.x - 2, y = position.y + 2},
    "Ruecklauf ca. 150 C",
    cyan
  )
  draw_test_path_label(
    surface,
    {x = position.x + 9, y = position.y},
    {x = position.x + 11, y = position.y},
    "Dampf dynamisch",
    grey
  )

  return {
    reactor = reactor,
    steam_generator = steam_generator,
    turbine = turbine,
    pressurizer = pressurizer,
    eccs = eccs,
    interface = interface
  }
end

local function build_swr_test_block(surface, position, force)
  local reactor = try_create(surface, "fk-swr-reactor", position, force)

  if reactor and reactor.valid then
    try_set_recipe(reactor, "fk-swr-core-steam")
    try_insert_fuel(reactor, "fk-swr-fuel-assembly", 1)
    register_test_fluid_source(reactor, 1, "water", 200, 25)
    try_set_fluid(reactor, "fk-wet-radioactive-steam", 100, 190, 2)
  end

  local turbine = try_create(surface, "fk-radioactive-steam-turbine", {x = position.x + 7, y = position.y}, force, defines.direction.east)
  try_set_fluid(turbine, "fk-wet-radioactive-steam", 200, 190, 1)

  local moisture_separator = try_create(surface, "fk-moisture-separator", {x = position.x + 7, y = position.y + 5}, force)
  try_set_recipe(moisture_separator, "fk-swr-steam-drying")
  try_set_fluid(moisture_separator, "fk-wet-radioactive-steam", 100, 190, 1)
  try_set_fluid(moisture_separator, "steam", 80, 185, 2)
  try_set_fluid(moisture_separator, "fk-contaminated-condensate", 20, 80, 3)

  local suppression_pool = try_create(surface, "fk-suppression-pool", {x = position.x, y = position.y + 5}, force)
  try_set_recipe(suppression_pool, "fk-condensate-cleanup")
  try_insert_item(suppression_pool, "fk-boron-carbide", 10)
  register_test_fluid_source(suppression_pool, 1, "fk-contaminated-condensate", 100, 80)

  local eccs = try_create(surface, "fk-eccs-pump", {x = position.x - 5, y = position.y + 5}, force)
  try_set_recipe(eccs, "fk-eccs-injection")
  try_insert_item(eccs, "fk-boron-carbide", 10)
  register_test_fluid_source(eccs, 1, "fk-borated-water", 100, 25)

  local interface = try_create(surface, "fk-reactor-interface", {x = position.x - 5, y = position.y}, force)
  build_pipe_line(surface, math.floor(position.x + 2), math.floor(position.x + 4), math.floor(position.y), force)
  build_pipe_line(surface, math.floor(position.x - 4), math.floor(position.x - 2), math.floor(position.y), force)

  local yellow_green = {r = 0.78, g = 1.0, b = 0.22, a = 0.95}
  local water = {r = 0.18, g = 0.74, b = 1.0, a = 0.95}
  local orange = {r = 1.0, g = 0.55, b = 0.08, a = 0.95}
  draw_test_label(surface, {x = position.x + 6, y = position.y - 4.2}, "SWR: direkter Dampfpfad", yellow_green)
  draw_test_label(surface, {x = position.x, y = position.y - 2.8}, "SWR Reaktor\nWasser rein\nradioaktiver Dampf raus", yellow_green)
  draw_test_label(surface, {x = position.x + 7, y = position.y - 2.8}, "radioaktive\nSWR-Turbine", orange)
  draw_test_label(surface, {x = position.x + 7, y = position.y + 7.4}, "Feuchteabscheider\nKontrollbereich", yellow_green)
  draw_test_label(surface, {x = position.x, y = position.y + 7.4}, "Suppressionspool", water)
  draw_test_label(surface, {x = position.x - 5, y = position.y + 7.4}, "ECCS", water)
  draw_test_label(surface, {x = position.x - 5, y = position.y - 1.8}, "Circuit\nInterface", water)
  draw_test_path_label(
    surface,
    {x = position.x + 2, y = position.y},
    {x = position.x + 4, y = position.y},
    "radioaktiver Dampf dynamisch",
    yellow_green
  )

  return {
    reactor = reactor,
    turbine = turbine,
    moisture_separator = moisture_separator,
    suppression_pool = suppression_pool,
    eccs = eccs,
    interface = interface
  }
end

local function build_test_arena(player)
  local surface = player.surface
  local base_position = {
    x = math.floor(player.position.x) + 10,
    y = math.floor(player.position.y)
  }
  storage.fk.test_fluid_sources = {}
  local removed = clear_test_area(surface, base_position)
  local dwr_position = surface.find_non_colliding_position("fk-dwr-reactor", {x = base_position.x, y = base_position.y - 8}, 16, 1)
    or {x = base_position.x, y = base_position.y - 8}
  local swr_position = surface.find_non_colliding_position("fk-swr-reactor", {x = base_position.x, y = base_position.y + 8}, 16, 1)
    or {x = base_position.x, y = base_position.y + 8}

  local dwr = build_dwr_test_block(surface, dwr_position, player.force)
  local swr = build_swr_test_block(surface, swr_position, player.force)
  if dwr.reactor and dwr.reactor.valid then
    local state = make_reactor_state(dwr.reactor)
    state.current_fuel = current_fuel_name(dwr.reactor)
    storage.fk.reactors[reactor_key(dwr.reactor)] = state
  end
  if swr.reactor and swr.reactor.valid then
    local state = make_reactor_state(swr.reactor)
    state.current_fuel = current_fuel_name(swr.reactor)
    storage.fk.reactors[reactor_key(swr.reactor)] = state
  end
  local power_count = build_test_power(surface, base_position, player.force)
  draw_test_label(surface, {x = base_position.x + 2, y = base_position.y + 24}, "Teststrom fuer beide Bloecke", {r = 0.4, g = 0.85, b = 1.0, a = 0.95})

  local wall_y = math.floor((dwr_position.y + swr_position.y) / 2)
  local wall_x = math.floor(base_position.x + 20)
  local stone = build_test_wall_line(surface, "stone-wall", wall_x, wall_y, player.force)
  local lead = build_test_wall_line(surface, "fk-lead-wall", wall_x + 3, wall_y, player.force)
  local concrete = build_test_wall_line(
    surface,
    "fk-lead-reinforced-concrete-wall",
    wall_x + 6,
    wall_y,
    player.force
  )

  storage.fk.debug_particles = true
  player.print(
    string.format(
      "Kernkraftwerk-Testarena: DWR=%s, SWR=%s, Teststrom/Last=%d, Hindernisse=%d, Stein=%d, Blei=%d, Bleibeton=%d. DWR oben, SWR unten.",
      dwr.reactor and "betriebsbereit" or "nicht gebaut",
      swr.reactor and "betriebsbereit" or "nicht gebaut",
      power_count,
      removed,
      stone,
      lead,
      concrete
    )
  )
end

local function clear_test_particles(player)
  storage.fk.particles = {}
  storage.fk.pending_particles = {}
  storage.fk.test_fluid_sources = {}
  rendering.clear("Factorio_Kernkraftwerk")
  player.print("Kernkraftwerk-Testsetup: Partikel und Debug-Renderings geloescht.")
end

local function run_kk_test_command(command)
  ensure_storage()

  if not command.player_index then
    return
  end

  local player = game.get_player(command.player_index)
  if not player or not player.valid then
    return
  end

  local parameter = (command.parameter or ""):lower()
  if parameter == "arena" then
    give_test_items(player)
    build_test_arena(player)
  elseif parameter == "clear" then
    clear_test_particles(player)
  else
    give_test_items(player)
    player.print("Nutze `/kk-test arena` fuer ein gebautes Testfeld oder `/kk-test clear` zum Aufraeumen.")
  end
end

local function selected_reactor_state(player)
  local selected = player.selected
  if not selected or not reactor_profiles[selected.name] then
    player.print("Kein Kernkraftwerk-Reaktor ausgewaehlt.")
    return nil, nil
  end

  local key = reactor_key(selected)
  local state = storage.fk.reactors[key] or make_reactor_state(selected)
  storage.fk.reactors[key] = state
  return selected, state
end

local function run_reactor_scram_command(command)
  ensure_storage()
  if not command.player_index then
    return
  end

  local player = game.get_player(command.player_index)
  if not player then
    return
  end

  local reactor, state = selected_reactor_state(player)
  if reactor and state then
    state.manual_scram = true
    set_entity_active(reactor, false)
    player.print("SCRAM gesetzt: Reaktor faehrt in Nachwaerme/Sicherheitszustand.")
  end
end

local function run_reactor_start_command(command)
  ensure_storage()
  if not command.player_index then
    return
  end

  local player = game.get_player(command.player_index)
  if not player then
    return
  end

  local reactor, state = selected_reactor_state(player)
  if reactor and state then
    state.manual_scram = false
    set_entity_active(reactor, true)
    player.print("SCRAM aufgehoben: Reaktor darf bei Brennstoff und Hilfssystemen starten.")
  end
end

local function run_reactor_power_command(command)
  ensure_storage()
  if not command.player_index then
    return
  end

  local player = game.get_player(command.player_index)
  if not player then
    return
  end

  local _, state = selected_reactor_state(player)
  if state then
    local value = tonumber(command.parameter or "")
    if not value then
      player.print("Nutze `/fk-reactor-power 0..100`.")
      return
    end

    state.power_target = math.max(0, math.min(1, value / 100))
    player.print(string.format("Reaktor-Leistungsziel auf %.0f%% gesetzt.", state.power_target * 100))
  end
end

local function run_reactor_ui_command(command)
  ensure_storage()
  if not command.player_index then
    return
  end

  local player = game.get_player(command.player_index)
  if not player then
    return
  end

  storage.fk.ui_enabled[player.index] = not storage.fk.ui_enabled[player.index]
  update_player_reactor_ui(player)
  player.print("Kernkraftwerk-UI: " .. (storage.fk.ui_enabled[player.index] and "AN" or "AUS"))
end

script.on_init(function()
  ensure_storage()
end)

script.on_configuration_changed(function()
  ensure_storage()
end)

commands.add_command("fk-radiation-debug", "Schaltet sichtbare A/B/G/N-Strahlungspartikel um.", function(command)
  ensure_storage()
  storage.fk.debug_particles = not storage.fk.debug_particles
  rendering.clear("Factorio_Kernkraftwerk")

  if command.player_index then
    game.get_player(command.player_index).print(
      "Kernkraftwerk-Partikeldebug: " .. (storage.fk.debug_particles and "AN" or "AUS")
    )
  end
end)

commands.add_command("fk-radiation-status", "Zeigt Aktivierung und Strahlungsinventar des ausgewaehlten Reaktors.", function(command)
  ensure_storage()

  if command.player_index then
    print_selected_reactor_status(game.get_player(command.player_index))
  end
end)

commands.add_command("fk-interface-status", "Zeigt die Kopplung des ausgewaehlten Reaktor-Circuit-Interface.", function(command)
  ensure_storage()

  if command.player_index then
    print_selected_interface_status(game.get_player(command.player_index))
  end
end)

commands.add_command("fk-radiation-clear", "Entfernt simulierte Strahlungspartikel.", function(command)
  ensure_storage()
  storage.fk.particles = {}
  storage.fk.pending_particles = {}
  rendering.clear("Factorio_Kernkraftwerk")

  if command.player_index then
    game.get_player(command.player_index).print("Kernkraftwerk-Partikel wurden geloescht.")
  end
end)

commands.add_command("kk-test", "Kernkraftwerk-Testsetup. Optional: `/kk-test arena` oder `/kk-test clear`.", run_kk_test_command)
commands.add_command("fk-test", "Alias fuer `/kk-test`.", run_kk_test_command)
commands.add_command("fk-reactor-scram", "SCRAM fuer den ausgewaehlten Kernkraftwerk-Reaktor setzen.", run_reactor_scram_command)
commands.add_command("fk-reactor-start", "SCRAM fuer den ausgewaehlten Kernkraftwerk-Reaktor aufheben.", run_reactor_start_command)
commands.add_command("fk-reactor-power", "Leistungsziel fuer den ausgewaehlten Reaktor setzen: `/fk-reactor-power 0..100`.", run_reactor_power_command)
commands.add_command("fk-ui", "Schaltet die Kernkraftwerk-Reaktorstatus-UI fuer den Spieler um.", run_reactor_ui_command)

script.on_event(defines.events.on_tick, function(event)
  ensure_storage()

  if event.tick % state_interval == 0 then
    update_test_fluid_sources()
    update_reactors(state_interval)
    update_lead_speed_penalty()
    update_reactor_ui()
  end

  if event.tick % particle_interval == 0 then
    update_particles(particle_interval)
  end
end)
