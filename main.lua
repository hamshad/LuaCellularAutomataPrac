local cellsize = 20

local LEN = 20

function love.load()
  grid = {}
  for y = 1, LEN do
    grid[y] = {}
    for x = 1, LEN do
      grid[y][x] = false
    end
  end

  grid[5][5] = true
  grid[4][6] = true
  grid[5][4] = true

  grid[1][1] = true
  grid[1][2] = true
  grid[2][1] = true

  grid[10][10] = true
  grid[9][10] = true
  grid[10][9] = true
end

function love.update(dt)
  -- Update game state, handle input, etc.
end

function love.draw()
  love.graphics.setColor(1, 1, 1)
  for y = 1, LEN do
    for x = 1, LEN do
      love.graphics.rectangle(grid[y][x] == true and 'fill' or 'line', (x - 1) * cellsize, (y - 1) * cellsize, cellsize,
        cellsize)
    end
  end
  -- countNeighbors(5, 5)
  -- countNeighbors(1, 1)
  countNeighbors(10, 10)
end

-- function dumbcountNeighbors(x, y)
--   local count = 0
--   local positions = {
--     { { -1, -1 }, { -1, 0 }, { -1, 1 } },
--     { { 0, -1 },  { 0, 0 },  { 0, 1 } },
--     { { 1, -1 },  { 1, 0 },  { 1, 1 } }
--   }
--   love.graphics.setColor(1, 1, 1)
--   for i = 1, 3 do
--     for j = 1, 3 do
--       local pos = positions[i][j]
--       if pos[1] == 0 and pos[2] == 0 then goto continue end
--       -- love.graphics.print(
--       --   "(" .. pos[1] .. ", " .. pos[2] .. ")",
--       --   200 + i * 60,
--       --   200 + j * 50
--       -- )
--       count = grid[x + pos[1]][y + pos[2]] == true and count + 1 or countlove.graphics.print("count = " .. count, 200, 200)

--       ::continue::
--     end
--   end
--   love.graphics.print("count = " .. count, 200, 200)
-- end


function countNeighbors(y, x)
  local count = 0
  for dy = -1, 1 do
    for dx = 1, -1, -1 do
      if not (dx == 0 and dy == 0) then
        if y + dy > 0 and y + dy <= LEN and x + dx > 0 and x + dx <= LEN then
          count = grid[y + dy][x + dx] and count + 1 or count
        end
      end
    end
  end
  -- love.graphics.print("count = " .. count, 200, 200)
  return count
end
