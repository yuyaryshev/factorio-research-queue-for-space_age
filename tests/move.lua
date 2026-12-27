-- From the repository root run "lua tests/move.lua". Only the force and
-- cached research records are fixtures. Use the real queue and rqtech code.
local queue = require('scripts.queue')
local force = {index = 1}
local data = {}
local cache = {}
storage = {forces = {data}, rqtechs = {cache}}
local ids = {'A', 'B', 'upgrade:1', 'D', 'upgrade:2'}

local function reset()
  data.queue = {table.unpack(ids)}
end

-- All 2^10 choices of edges consistent with the initial order of five rows.
-- Compute reachability independently by taking the transitive closure.
local checks = 0
for mask = 0, 1023 do
  local bit, requires = 1, {}
  for i, id in ipairs(ids) do
    cache[id] = {id = id, prerequisites = {}}
    requires[i] = {}
    for j = 1, i - 1 do
      if math.floor(mask / bit) % 2 == 1 then
        cache[id].prerequisites[ids[j]] = cache[ids[j]]
        requires[i][j] = true
      end
      bit = bit * 2
    end
  end
  for k = 1, #ids do
    for i = 1, #ids do
      for j = 1, #ids do
        if requires[i][k] and requires[k][j] then requires[i][j] = true end
      end
    end
  end
  for from, id in ipairs(ids) do
    for to = 1, #ids do
      reset()
      local landed = queue.move(force, id, from, to)
      local position = {}
      for i, entry in ipairs(data.queue) do position[entry] = i end
      assert(#data.queue == #ids and position[id] == (landed or from))
      for i, entry in ipairs(ids) do
        assert(position[entry])
        if i < math.min(from, to) or i > math.max(from, to) then
          assert(position[entry] == i)
        end
        for j = 1, i - 1 do
          if requires[i][j] then assert(position[ids[j]] < position[entry]) end
        end
        if i >= to and i < from and not requires[from][i] then
          assert(position[id] < position[entry])
        elseif i <= to and i > from and not requires[i][from] then
          assert(position[id] > position[entry])
        end
      end
      checks = checks + 1
    end
  end
end

reset()
assert(not queue.move(force, 'B', 1, 5))
assert(not queue.move(force, 'B', 2, 0))
assert(not queue.move(force, 'B', 2, 6))
assert(table.concat(data.queue) == table.concat(ids))
print('PASS ' .. checks .. ' moves and stale/out-of-range drops')
