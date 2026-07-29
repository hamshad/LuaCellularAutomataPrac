local cellsize = 20

function love.load()
  grid = {}
  for y = 1, 10 do
    grid[y] = {}
    for x = 1, 10 do
      grid[y][x] = false
    end
  end

  grid[5][5] = true
  grid[4][6] = true
end

function love.update(dt)
  -- Update game state, handle input, etc.
end

function love.draw()
  love.graphics.setColor(1, 1, 1)
  for y = 1, 10 do
    for x = 1, 10 do
      love.graphics.rectangle(grid[y][x] == true and 'fill' or 'line', (x - 1) * cellsize, (y - 1) * cellsize, cellsize,
        cellsize)
    end
  end
  countNeighbors(5, 5)
end

function countNeighbors(x, y)
  local count = 0
  local positions = {
    { { -1, -1 }, { -1, 0 }, { -1, 1 } },
    { { 0, -1 },  { 0, 0 },  { 0, 1 } },
    { { 1, -1 },  { 1, 0 },  { 1, 1 } }
  }
  love.graphics.setColor(1, 1, 1)
  for i = 1, 3 do
    for j = 1, 3 do
      local pos = positions[i][j]
      if pos[1] == 0 and pos[2] == 0 then goto continue end
      -- love.graphics.print(
      --   "(" .. pos[1] .. ", " .. pos[2] .. ")",
      --   200 + i * 60,
      --   200 + j * 50
      -- )
      count = grid[x + pos[1]][y + pos[2]] == true and count + 1 or count

      ::continue::
    end
  end
  love.graphics.print("count = " .. count, 200, 200)
end
