function love.load()
  grid = {}
  for y = 1, 10 do
    grid[y] = {}
    for x = 1, 10 do
      grid[y][x] = false
    end
  end
end

function love.update(dt)
  -- Update game state, handle input, etc.
end

function love.draw()
  love.graphics.print("Hello, automata", 400, 300)
end
