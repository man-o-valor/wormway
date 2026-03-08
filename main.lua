local tileset
local quads = {}
local canvas
local scale = 1
local numTilesX, numTilesY
local tileWidth, tileHeight = 16, 16

function love.load()
    love.graphics.setDefaultFilter('nearest', 'nearest')

    tileset = love.graphics.newImage("assets/tileset.png")
    tileset:setFilter('nearest', 'nearest')

    local imageWidth = tileset:getWidth()
    local imageHeight = tileset:getHeight()

    numTilesX = math.floor(imageWidth / tileWidth)
    numTilesY = math.floor(imageHeight / tileHeight)

    for y = 0, numTilesY - 1 do
        for x = 0, numTilesX - 1 do
            table.insert(quads, love.graphics.newQuad(x * tileWidth, y * tileHeight, tileWidth, tileHeight, imageWidth, imageHeight))
        end
    end
    
    canvas = love.graphics.newCanvas(320, 240)
    
    love.resize(love.graphics.getWidth(), love.graphics.getHeight())
end

function love.resize(w, h)
    local scaleX = math.floor(w / 320)
    local scaleY = math.floor(h / 240)
    scale = math.min(scaleX, scaleY)
    if scale < 1 then scale = 1 end
end

function love.draw()
    love.graphics.setCanvas(canvas)
    love.graphics.clear(44/256, 27/256, 46/256)

    for j = 0, 14 do  -- 15 rows
        for i = 0, 19 do  -- 20 columns
            --local quadIndex = (j % numTilesY) * numTilesX + (i % numTilesX) + 1
            love.graphics.draw(tileset, quads[quadIndex], i * tileWidth, j * tileHeight)
        end
    end
    love.graphics.setCanvas()

    local w, h = love.graphics.getWidth(), love.graphics.getHeight()
    local canvasWidth = 320 * scale
    local canvasHeight = 240 * scale
    local canvasX = (w - canvasWidth) / 2
    local canvasY = (h - canvasHeight) / 2
    
    love.graphics.draw(canvas, canvasX, canvasY, 0, scale, scale)
end