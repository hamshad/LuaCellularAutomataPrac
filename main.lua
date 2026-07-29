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
end
