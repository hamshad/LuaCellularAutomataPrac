local grid = {}

local LEN = 20
local CELLSIZE = 20

local timer = 0
local stepInterval = 0.2 -- its like percent, if the Love2d works on ~60fps than the dt is 1/60, we are setting to get the percentage of 60 we have completed in a second

function love.load()
  love.window.setTitle("Cellular Automata")
  love.window.setMode(1280, 720, {
    resizable = true
  })
  math.randomseed(os.time())

  LEN = 20
  for y = 1, LEN do
    grid[y] = {}
    for x = 1, LEN do
      if x <= LEN / 2 and y <= LEN / 2 then -- top-left
        grid[y][x] = math.random() > 0.5
        -- grid[y][x] = y == 3 and x == 5
      elseif x > LEN / 2 and y <= LEN / 2 then -- top-right
        grid[y][x] = grid[y][(LEN - x) + 1]
      elseif x <= LEN / 2 and y > LEN / 2 then -- bottom-left
        grid[y][x] = grid[(LEN - y) + 1][x]
      elseif x > LEN / 2 and y > LEN / 2 then  -- bottom-right
        grid[y][x] = grid[(LEN - y) + 1][(LEN - x) + 1]
      end
    end
  end

  -- grid[5][5] = true
  -- grid[4][6] = true
  -- grid[5][4] = true
  -- grid[6][5] = true
  -- grid[7][5] = true
  -- grid[7][6] = true

  -- grid[7][7] = true
  -- grid[8][7] = true
  -- grid[9][7] = true
  -- grid[9][8] = true
  -- grid[10][8] = true
  -- grid[11][8] = true

  -- grid[9][11] = true
  -- grid[9][12] = true
  -- grid[9][13] = true
  -- grid[8][13] = true
  -- grid[7][12] = true
  -- grid[10][11] = true

  -- grid[15][15] = true
  -- grid[15][16] = true
  -- grid[15][17] = true
  -- grid[16][15] = true
  -- grid[17][16] = true
  -- grid[17][17] = true
  -- grid[17][18] = true
  -- grid[18][17] = true
  -- grid[18][18] = true
  -- grid[18][19] = true
  -- grid[19][18] = true

  -- grid[30][30] = true
  -- grid[30][31] = true
  -- grid[31][30] = true
  -- grid[32][30] = true
  -- grid[32][31] = true
  -- grid[31][30] = true

  -- grid[1][1] = true
  -- grid[1][2] = true
  -- grid[2][1] = true

  -- grid[LEN][LEN] = true
  -- grid[LEN - 1][LEN] = true
  -- grid[LEN][LEN - 1] = true
end

function love.update(dt)
  timer = timer + dt
  if timer >= stepInterval then
    timer = 0
    stepGrid()
  end
end

function love.draw()
  love.graphics.setColor(1, 1, 1)
  for y = 1, LEN do
    for x = 1, LEN do
      if grid[y][x] == true then
        love.graphics.rectangle('fill', (x - 1) * CELLSIZE, (y - 1) * CELLSIZE, CELLSIZE,
          CELLSIZE)
      end
      -- love.graphics.rectangle(grid[y][x] == true and 'fill' or 'line', (x - 1) * CELLSIZE, (y - 1) * CELLSIZE, CELLSIZE, CELLSIZE)
    end
  end
  -- countNeighbors(5, 5)
  -- countNeighbors(1, 1)
  -- countNeighbors(LEN, LEN)
end

function countNeighbors(y, x)
  local count = 0
  for dy = -1, 1 do
    for dx = 1, -1, -1 do
      if not (dx == 0 and dy == 0) then
        -- if y + dy > 0 and y + dy <= LEN and x + dx > 0 and x + dx <= LEN then
        local wrappedY = (((y + dy) - 1) % LEN) + 1
        local wrappedX = (((x + dx) - 1) % LEN) + 1
        count = grid[wrappedY][wrappedX] and count + 1 or count
        -- end
      end
    end
  end
  -- love.graphics.print("count = " .. count, 200, 200)
  return count
end

function stepGrid()
  local newGrid = {}
  for j = 1, LEN do
    newGrid[j] = {}
    for i = 1, LEN do
      local gridCount = countNeighbors(j, i)
      local gridCell = grid[j][i]
      if (gridCell == false and (gridCount == 3 or gridCount == 6)) or (gridCell == true and (gridCount == 2 or gridCount == 3)) then
        newGrid[j][i] = true
      else
        newGrid[j][i] = false
      end
    end
  end
  grid = newGrid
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
