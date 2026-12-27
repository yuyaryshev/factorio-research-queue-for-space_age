-- Append to control.lua only in a disposable Space Age profile.
local E = defines.events
local prefix = script.mod_name .. '-dnd-'

local function check_drag(player)
  local index, force = player.index, player.force
  local function fire(name, element)
    local handler = assert(script.get_event_handler(name))
    handler{player_index = index, name = name, element = element, tick = game.tick}
  end
  local function begin(id)
    local grip = storage.players[index].gui.queue_items[id].grip
    fire(E.on_gui_hover, grip)
    fire(prefix .. 'down', grip)
    fire(E.on_gui_leave, grip)
    assert(storage.dnd[index].press.allowed)
  end
  local function drop(gap)
    for _, target in pairs(storage.dnd[index].targets) do
      if target.index == gap then
        fire(E.on_gui_hover, target.element)
        fire(E.on_tick)
        assert(not storage.dnd[index].press)
        return
      end
    end
    error('Missing insertion gap ' .. gap)
  end
  local function expect(order)
    assert(table.concat(queue.ids(force), ',') == order, table.concat(queue.ids(force), ','))
    local vanilla = force.research_queue
    assert(#vanilla == (queue.is_paused(force) and 0 or 4))
    for i, tech in ipairs(vanilla) do assert(tech.name == queue.ids(force)[i]) end
  end

  local original = 'automation,logistics,military,steel-processing'
  expect(original)
  begin('automation')
  fire(prefix .. 'cancel')
  assert(not storage.dnd[index].press)
  begin('military')
  drop(4)
  expect(original)
  begin('automation')
  drop(5)
  expect('logistics,military,steel-processing,automation')
  begin('automation')
  drop(1)
  expect(original)

  -- Automation 2 has three prerequisites spread through the list.
  queue.enqueue_last(force, rqtech.get(force.technologies['automation-2']))
  queue.set_paused(force, true)
  queue.push(force)
  controller.refresh_force(force)
  begin('automation-2:2')
  drop(1)
  expect('automation,steel-processing,logistic-science-pack,automation-2:2,logistics,military')
  assert(storage.dnd[index].flash.item.index == 4)
  begin('steel-processing')
  drop(7)
  expect('automation,logistic-science-pack,logistics,military,steel-processing,automation-2:2')
  begin('military')
  controller.refresh_force(force)
  assert(not storage.dnd[index].press)
  begin('automation')
  controller.close(player)
  assert(not storage.dnd[index])
  queue.clear(force)
end

local create = script.get_event_handler(E.on_player_created)
script.on_event(E.on_player_created, function(e)
  create(e)
  local player = game.get_player(e.player_index)
  local force = player.force
  for _, name in ipairs({'steam-power','electronics','automation-science-pack'}) do
    force.technologies[name].researched = true
  end
  for _, name in ipairs({'automation','logistics','military','steel-processing'}) do
    queue.enqueue_last(force, rqtech.get(force.technologies[name]))
  end
  queue.normalize(force)
  queue.push(force)
  controller.open(player)
  check_drag(player)
  for _, name in ipairs({'automation','logistics','military','steel-processing'}) do
    queue.enqueue_last(force, rqtech.get(force.technologies[name]))
  end
  queue.push(force)
  controller.open(player)
  log('RQ PASS '..table.concat(queue.ids(force),','))
  game.take_screenshot{player=player,show_gui=true,path='gui.png'}
end)
