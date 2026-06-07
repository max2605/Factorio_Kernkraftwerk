local reactor_names = {
  ["fk-swr-reactor"] = {
    radius = 28,
    alpha = 0.8,
    beta = 1.0,
    gamma = 1.3,
    neutron = 0.5
  },
  ["fk-dwr-reactor"] = {
    radius = 34,
    alpha = 0.5,
    beta = 0.8,
    gamma = 1.8,
    neutron = 0.9
  }
}

local radiation_interval = 120
local wall_decay = {
  alpha = 0.40,
  beta = 0.35,
  gamma = 0.18,
  neutron = 0.06
}

local beta_safe_armors = {
  ["heavy-armor"] = true,
  ["modular-armor"] = true,
  ["power-armor"] = true,
  ["power-armor-mk2"] = true,
  ["mech-armor"] = true,
  ["fk-reinforced-radiation-suit"] = true
}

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

local function wall_count_between(surface, from, to)
  local steps = math.max(1, math.ceil(distance(from, to) / 2))
  local walls = 0

  for i = 1, steps - 1 do
    local ratio = i / steps
    local point = {
      x = from.x + (to.x - from.x) * ratio,
      y = from.y + (to.y - from.y) * ratio
    }
    local blockers = surface.find_entities_filtered({
      area = {
        {point.x - 0.45, point.y - 0.45},
        {point.x + 0.45, point.y + 0.45}
      },
      type = "wall",
      limit = 1
    })

    if #blockers > 0 then
      walls = walls + 1
    end
  end

  return walls
end

local function wall_modifier(walls, radiation_kind)
  if walls <= 0 then
    return 1
  end

  return math.max(0.08, 1 - math.min(0.92, walls * wall_decay[radiation_kind]))
end

local function reactor_is_hot(entity)
  if not entity.valid then
    return false
  end

  if entity.temperature and entity.temperature > 100 then
    return true
  end

  if entity.active then
    return true
  end

  return false
end

local function damage_player(player, amount, damage_type)
  if amount <= 0 or not player.character or not player.character.valid then
    return
  end

  player.character.damage(amount, "neutral", damage_type)
end

local function apply_radiation_from(reactor, profile)
  if not reactor_is_hot(reactor) then
    return
  end

  for _, player in pairs(game.connected_players) do
    if player.character and player.character.valid and player.surface == reactor.surface then
      local range = distance(reactor.position, player.position)
      if range <= profile.radius then
        local falloff = 1 - (range / profile.radius)
        local walls = wall_count_between(reactor.surface, reactor.position, player.position)
        local armor_name = equipped_armor_name(player)
        local lead_modules = lead_module_count(player)
        local lead_modifier = math.max(0.15, 1 - (lead_modules * 0.15))

        if not armor_name then
          damage_player(player, profile.alpha * falloff * wall_modifier(walls, "alpha"), "fk-alpha-radiation")
        end

        if not beta_safe_armors[armor_name or ""] then
          damage_player(player, profile.beta * falloff * wall_modifier(walls, "beta"), "fk-beta-radiation")
        end

        damage_player(
          player,
          profile.gamma * falloff * wall_modifier(walls, "gamma") * lead_modifier,
          "fk-gamma-radiation"
        )
        damage_player(
          player,
          profile.neutron * falloff * wall_modifier(walls, "neutron"),
          "fk-neutron-radiation"
        )
      end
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

script.on_event(defines.events.on_tick, function(event)
  if event.tick % radiation_interval ~= 0 then
    return
  end

  for _, surface in pairs(game.surfaces) do
    local reactors = surface.find_entities_filtered({name = {"fk-swr-reactor", "fk-dwr-reactor"}})
    for _, reactor in pairs(reactors) do
      apply_radiation_from(reactor, reactor_names[reactor.name])
    end
  end

  update_lead_speed_penalty()
end)
