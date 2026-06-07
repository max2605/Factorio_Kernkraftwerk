local reactor_profiles = {
  ["fk-swr-reactor"] = {
    radius = 30,
    activation_rate = 1.00,
    emissions = {
      alpha = 0.9,
      beta = 1.0,
      gamma = 1.2,
      neutron = 0.55
    }
  },
  ["fk-dwr-reactor"] = {
    radius = 36,
    activation_rate = 1.25,
    emissions = {
      alpha = 0.55,
      beta = 0.8,
      gamma = 1.75,
      neutron = 0.95
    }
  }
}

local radiation_kinds = {
  alpha = {
    label = "A",
    color = {r = 1.00, g = 0.78, b = 0.18, a = 0.85},
    damage_type = "fk-alpha-radiation",
    max_inventory = 100,
    buildup_per_second = 1.45,
    half_life_ticks = 60 * 60,
    speed = 0.105,
    max_age = 150,
    radius = 0.18,
    hit_radius = 0.75,
    damage = 0.85,
    flight_decay = 0.982,
    speed_decay = 0.996
  },
  beta = {
    label = "B",
    color = {r = 0.25, g = 0.95, b = 1.00, a = 0.80},
    damage_type = "fk-beta-radiation",
    max_inventory = 100,
    buildup_per_second = 1.15,
    half_life_ticks = 90 * 60,
    speed = 0.145,
    max_age = 180,
    radius = 0.14,
    hit_radius = 0.70,
    damage = 0.65,
    flight_decay = 0.988,
    speed_decay = 0.998
  },
  gamma = {
    label = "G",
    color = {r = 0.75, g = 0.35, b = 1.00, a = 0.70},
    damage_type = "fk-gamma-radiation",
    max_inventory = 100,
    buildup_per_second = 0.85,
    half_life_ticks = 240 * 60,
    speed = 0.185,
    max_age = 230,
    radius = 0.12,
    hit_radius = 0.85,
    damage = 0.70,
    flight_decay = 0.993,
    speed_decay = 0.9996
  },
  neutron = {
    label = "N",
    color = {r = 0.20, g = 1.00, b = 0.25, a = 0.75},
    damage_type = "fk-neutron-radiation",
    max_inventory = 100,
    buildup_per_second = 0.70,
    half_life_ticks = 45 * 60,
    speed = 0.155,
    max_age = 190,
    radius = 0.16,
    hit_radius = 0.80,
    damage = 0.50,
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
    alpha = {charge_loss = 0.80, speed_loss = 0.82},
    beta = {charge_loss = 0.62, speed_loss = 0.68},
    gamma = {charge_loss = 0.18, speed_loss = 0.16},
    neutron = {charge_loss = 0.12, speed_loss = 0.20}
  },
  ["fk-lead-wall"] = {
    alpha = {charge_loss = 0.75, speed_loss = 0.78},
    beta = {charge_loss = 0.45, speed_loss = 0.50},
    gamma = {charge_loss = 0.58, speed_loss = 0.62},
    neutron = {charge_loss = 0.05, speed_loss = 0.08}
  },
  ["fk-lead-reinforced-concrete-wall"] = {
    alpha = {charge_loss = 0.88, speed_loss = 0.88},
    beta = {charge_loss = 0.72, speed_loss = 0.76},
    gamma = {charge_loss = 0.50, speed_loss = 0.52},
    neutron = {charge_loss = 0.34, speed_loss = 0.42}
  }
}

local default_wall_shielding = {
  alpha = {charge_loss = 0.65, speed_loss = 0.70},
  beta = {charge_loss = 0.45, speed_loss = 0.50},
  gamma = {charge_loss = 0.16, speed_loss = 0.14},
  neutron = {charge_loss = 0.10, speed_loss = 0.14}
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
  storage.fk.particles = storage.fk.particles or {}
  if storage.fk.debug_particles == nil then
    storage.fk.debug_particles = false
  end
end

local function distance(a, b)
  local dx = a.x - b.x
  local dy = a.y - b.y
  return math.sqrt(dx * dx + dy * dy)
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

local function update_reactor_state(entity, profile, ticks)
  local key = reactor_key(entity)
  local reactor_state = storage.fk.reactors[key] or make_reactor_state(entity)
  reactor_state.name = entity.name
  reactor_state.last_seen_tick = game.tick

  if reactor_is_burning(entity) then
    reactor_state.activated = true
    reactor_state.runtime_ticks = reactor_state.runtime_ticks + ticks

    for _, kind in ipairs(radiation_order) do
      local kind_profile = radiation_kinds[kind]
      local gain = kind_profile.buildup_per_second * (ticks / 60) * profile.activation_rate
      reactor_state.inventory[kind] = math.min(
        kind_profile.max_inventory,
        (reactor_state.inventory[kind] or 0) + gain
      )
    end
  elseif reactor_state.activated then
    for _, kind in ipairs(radiation_order) do
      local kind_profile = radiation_kinds[kind]
      local current = reactor_state.inventory[kind] or 0
      local decay = math.pow(0.5, ticks / kind_profile.half_life_ticks)
      reactor_state.inventory[kind] = current * decay
    end
  end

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

local function apply_wall_shielding(particle, wall)
  local material = wall_shielding[wall.name] or default_wall_shielding
  local shield = material[particle.kind] or default_wall_shielding[particle.kind]

  particle.charge = particle.charge * (1 - shield.charge_loss)
  particle.vx = particle.vx * (1 - shield.speed_loss)
  particle.vy = particle.vy * (1 - shield.speed_loss)
  particle.last_wall = wall.name
  particle.blocked = true
end

local function particle_speed(particle)
  return math.sqrt(particle.vx * particle.vx + particle.vy * particle.vy)
end

local function deterministic_angle(entity, kind_index, seed)
  local value = entity.unit_number * 97 + game.tick * 13 + kind_index * 53 + seed * 31
  local mixed = math.sin(value) * 10000
  return (mixed - math.floor(mixed)) * math.pi * 2
end

local function add_particle(surface, entity, kind, kind_index, charge, seed)
  if #storage.fk.particles >= max_particles then
    table.remove(storage.fk.particles, 1)
  end

  local profile = radiation_kinds[kind]
  local angle = deterministic_angle(entity, kind_index, seed)
  local speed = profile.speed * (0.75 + (seed % 5) * 0.08)

  table.insert(storage.fk.particles, {
    surface_index = surface.index,
    kind = kind,
    x = entity.position.x,
    y = entity.position.y,
    vx = math.cos(angle) * speed,
    vy = math.sin(angle) * speed,
    initial_speed = speed,
    charge = charge,
    age = 0,
    max_age = profile.max_age,
    blocked = false
  })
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

local function draw_particle(particle, kind_profile, surface)
  if not storage.fk.debug_particles then
    return
  end

  local alpha = math.max(0.18, math.min(0.95, particle.charge))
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
    radius = kind_profile.radius + particle.charge * 0.06,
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

  for _, particle in pairs(storage.fk.particles) do
    local surface = game.surfaces[particle.surface_index]
    local profile = radiation_kinds[particle.kind]

    if surface and profile then
      local previous_position = {x = particle.x, y = particle.y}
      particle.x = particle.x + particle.vx * ticks
      particle.y = particle.y + particle.vy * ticks
      particle.age = particle.age + ticks
      particle.charge = particle.charge * math.pow(profile.flight_decay, ticks)
      particle.vx = particle.vx * math.pow(profile.speed_decay, ticks)
      particle.vy = particle.vy * math.pow(profile.speed_decay, ticks)

      local position = {x = particle.x, y = particle.y}
      local wall = wall_between(surface, previous_position, position)
      if wall then
        apply_wall_shielding(particle, wall)
      end

      for _, player in pairs(game.connected_players) do
        if player.character and player.character.valid and player.surface == surface then
          local range = distance(position, player.position)
          if range <= profile.hit_radius then
            local proximity = 1 - (range / profile.hit_radius)
            local speed_factor = math.min(1.25, particle_speed(particle) / (particle.initial_speed or profile.speed))
            local amount = profile.damage
              * particle.charge
              * speed_factor
              * proximity
              * armor_damage_modifier(player, particle.kind)
            damage_player(player, amount, profile.damage_type)
          end
        end
      end

      if particle.age < particle.max_age and particle.charge > 0.025 and particle_speed(particle) > 0.003 then
        draw_particle(particle, profile, surface)
        table.insert(next_particles, particle)
      end
    end
  end

  storage.fk.particles = next_particles
end

local function update_reactors(ticks)
  local seen = {}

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
  end

  for key, reactor_state in pairs(storage.fk.reactors) do
    if not seen[key] and game.tick - (reactor_state.last_seen_tick or 0) > 600 then
      storage.fk.reactors[key] = nil
    end
  end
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
      "Reaktor %s | aktiviert=%s | Laufzeit=%.1fs | A=%.1f B=%.1f G=%.1f N=%.1f",
      selected.name,
      tostring(reactor_state.activated),
      reactor_state.runtime_ticks / 60,
      reactor_state.inventory.alpha or 0,
      reactor_state.inventory.beta or 0,
      reactor_state.inventory.gamma or 0,
      reactor_state.inventory.neutron or 0
    )
  )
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

commands.add_command("fk-radiation-clear", "Entfernt simulierte Strahlungspartikel.", function(command)
  ensure_storage()
  storage.fk.particles = {}
  rendering.clear("Factorio_Kernkraftwerk")

  if command.player_index then
    game.get_player(command.player_index).print("Kernkraftwerk-Partikel wurden geloescht.")
  end
end)

script.on_event(defines.events.on_tick, function(event)
  ensure_storage()

  if event.tick % state_interval == 0 then
    update_reactors(state_interval)
    update_lead_speed_penalty()
  end

  if event.tick % particle_interval == 0 then
    update_particles(particle_interval)
  end
end)
