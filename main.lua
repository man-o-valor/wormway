local tileset
local quads = {}
local canvas
local scale = 1
local TSIZE = 16
local ground = {}
local worm = {}
local wormDirection = {
    x = 1,
    y = 0
}
local gem = {
    x = 15,
    y = 10
} 

local tileExits = {{false, false, false, false}, {false, true, false, true}, {true, false, true, false},
                   {false, true, true, false}, {false, false, true, true}, {true, false, false, true},
                   {true, true, false, false}, {false, true, true, true}, {true, false, true, true},
                   {true, true, false, true}, {true, true, true, false}, {true, true, true, true},
                   {false, true, false, false}, {false, false, false, true}, {true, false, false, false},
                   {false, false, true, false}}

local board = {}
for tileId, exits in pairs(tileExits) do
    local key = (exits[1] and "1" or "0") .. (exits[2] and "1" or "0") .. (exits[3] and "1" or "0") ..
                    (exits[4] and "1" or "0")
    board[key] = tileId
end

function love.load()
    love.graphics.setDefaultFilter('nearest', 'nearest')

    tileset = love.graphics.newImage("assets/tileset.png")
    tileset:setFilter('nearest', 'nearest')

    local imageWidth = tileset:getWidth()
    local imageHeight = tileset:getHeight()

    quads.dirt = {}
    table.insert(quads.dirt, love.graphics.newQuad(0 * TSIZE, 2 * TSIZE, TSIZE, TSIZE, imageWidth, imageHeight))
    table.insert(quads.dirt, love.graphics.newQuad(1 * TSIZE, 2 * TSIZE, TSIZE, TSIZE, imageWidth, imageHeight))
    table.insert(quads.dirt, love.graphics.newQuad(2 * TSIZE, 2 * TSIZE, TSIZE, TSIZE, imageWidth, imageHeight))
    table.insert(quads.dirt, love.graphics.newQuad(3 * TSIZE, 2 * TSIZE, TSIZE, TSIZE, imageWidth, imageHeight))
    table.insert(quads.dirt, love.graphics.newQuad(4 * TSIZE, 2 * TSIZE, TSIZE, TSIZE, imageWidth, imageHeight))
    table.insert(quads.dirt, love.graphics.newQuad(5 * TSIZE, 2 * TSIZE, TSIZE, TSIZE, imageWidth, imageHeight))
    table.insert(quads.dirt, love.graphics.newQuad(6 * TSIZE, 2 * TSIZE, TSIZE, TSIZE, imageWidth, imageHeight))
    table.insert(quads.dirt, love.graphics.newQuad(7 * TSIZE, 2 * TSIZE, TSIZE, TSIZE, imageWidth, imageHeight))
    table.insert(quads.dirt, love.graphics.newQuad(0 * TSIZE, 3 * TSIZE, TSIZE, TSIZE, imageWidth, imageHeight))
    table.insert(quads.dirt, love.graphics.newQuad(1 * TSIZE, 3 * TSIZE, TSIZE, TSIZE, imageWidth, imageHeight))
    table.insert(quads.dirt, love.graphics.newQuad(2 * TSIZE, 3 * TSIZE, TSIZE, TSIZE, imageWidth, imageHeight))
    table.insert(quads.dirt, love.graphics.newQuad(3 * TSIZE, 3 * TSIZE, TSIZE, TSIZE, imageWidth, imageHeight))
    table.insert(quads.dirt, love.graphics.newQuad(4 * TSIZE, 3 * TSIZE, TSIZE, TSIZE, imageWidth, imageHeight))
    table.insert(quads.dirt, love.graphics.newQuad(5 * TSIZE, 3 * TSIZE, TSIZE, TSIZE, imageWidth, imageHeight))
    table.insert(quads.dirt, love.graphics.newQuad(6 * TSIZE, 3 * TSIZE, TSIZE, TSIZE, imageWidth, imageHeight))
    table.insert(quads.dirt, love.graphics.newQuad(7 * TSIZE, 3 * TSIZE, TSIZE, TSIZE, imageWidth, imageHeight))

    quads.dirtcover = love.graphics.newQuad(4 * TSIZE, 4 * TSIZE, TSIZE, TSIZE, imageWidth, imageHeight)

    quads.gem = love.graphics.newQuad(0 * TSIZE, 4 * TSIZE, TSIZE, TSIZE, imageWidth, imageHeight)

    quads.worm = {}
    table.insert(quads.worm, love.graphics.newQuad(0 * TSIZE, 0 * TSIZE, TSIZE, TSIZE, imageWidth, imageHeight))
    table.insert(quads.worm, love.graphics.newQuad(1 * TSIZE, 0 * TSIZE, TSIZE, TSIZE, imageWidth, imageHeight))
    table.insert(quads.worm, love.graphics.newQuad(2 * TSIZE, 0 * TSIZE, TSIZE, TSIZE, imageWidth, imageHeight))
    table.insert(quads.worm, love.graphics.newQuad(3 * TSIZE, 0 * TSIZE, TSIZE, TSIZE, imageWidth, imageHeight))
    table.insert(quads.worm, love.graphics.newQuad(4 * TSIZE, 0 * TSIZE, TSIZE, TSIZE, imageWidth, imageHeight))
    table.insert(quads.worm, love.graphics.newQuad(5 * TSIZE, 0 * TSIZE, TSIZE, TSIZE, imageWidth, imageHeight))
    table.insert(quads.worm, love.graphics.newQuad(6 * TSIZE, 0 * TSIZE, TSIZE, TSIZE, imageWidth, imageHeight))
    table.insert(quads.worm, love.graphics.newQuad(7 * TSIZE, 0 * TSIZE, TSIZE, TSIZE, imageWidth, imageHeight))
    table.insert(quads.worm, love.graphics.newQuad(0 * TSIZE, 1 * TSIZE, TSIZE, TSIZE, imageWidth, imageHeight))
    table.insert(quads.worm, love.graphics.newQuad(1 * TSIZE, 1 * TSIZE, TSIZE, TSIZE, imageWidth, imageHeight))
    table.insert(quads.worm, love.graphics.newQuad(2 * TSIZE, 1 * TSIZE, TSIZE, TSIZE, imageWidth, imageHeight))
    table.insert(quads.worm, love.graphics.newQuad(3 * TSIZE, 1 * TSIZE, TSIZE, TSIZE, imageWidth, imageHeight))
    table.insert(quads.worm, love.graphics.newQuad(4 * TSIZE, 1 * TSIZE, TSIZE, TSIZE, imageWidth, imageHeight))
    table.insert(quads.worm, love.graphics.newQuad(5 * TSIZE, 1 * TSIZE, TSIZE, TSIZE, imageWidth, imageHeight))

    quads.gem = love.graphics.newQuad(0 * TSIZE, 4 * TSIZE, TSIZE, TSIZE, imageWidth, imageHeight)
    quads.gemshadow = love.graphics.newQuad(1 * TSIZE, 4 * TSIZE, TSIZE, TSIZE, imageWidth, imageHeight)
    quads.endplate = love.graphics.newQuad(2 * TSIZE, 4 * TSIZE, TSIZE, TSIZE, imageWidth, imageHeight)

    gem = {
        x = 15,
        y = 8
    }
    
    worm = {{
        x = 10,
        y = 8
    }, {
        x = 9,
        y = 8
    }, {
        x = 8,
        y = 8
    }, {
        x = 7,
        y = 8
    }, {
        x = 6,
        y = 8
    }, {
        x = 5,
        y = 8
    }}

    for j = 1, 15 do
        ground[j] = {}
        for i = 1, 20 do
            if j == gem.y and i == gem.x then
                ground[j][i] = {false, true, false, true}
            elseif j == gem.y and i + 1 == gem.x then
                ground[j][i] = {false, true, false, false}
            elseif j == gem.y and i - 1 == gem.x then
                ground[j][i] = {false, false, false, true}
            elseif j == worm[2].y and i == worm[2].x then
                ground[j][i] = {false, true, false, false}
            else
                ground[j][i] = {false, false, false, false}
            end
        end
    end

    canvas = love.graphics.newCanvas(320, 240)
end

function love.keypressed(key)
    if key == 'right' or key == 'd' then
        moveWorm({
            x = 1,
            y = 0
        })
    elseif key == 'left' or key == 'a' then
        moveWorm({
            x = -1,
            y = 0
        })

    elseif key == 'down' or key == 's' then
        moveWorm({
            x = 0,
            y = 1
        })
    elseif key == 'up' or key == 'w' then
        moveWorm({
            x = 0,
            y = -1
        })
    end
end

function getDirectionIndex(dx, dy)
    if dx == 0 and dy == -1 then
        return 0
    end
    if dx == 1 and dy == 0 then
        return 1
    end
    if dx == 0 and dy == 1 then
        return 2
    end
    if dx == -1 and dy == 0 then
        return 3
    end
    return 0
end

function getWormSegmentQuad(segmentIndex)
    if segmentIndex == 1 then
        local dirIndex = getDirectionIndex(wormDirection.x, wormDirection.y)
        dirIndex = (3 - dirIndex)
        return dirIndex + 1
    elseif segmentIndex == #worm then
        local prevSegment = worm[segmentIndex - 1]
        local dx = worm[segmentIndex].x - prevSegment.x
        local dy = worm[segmentIndex].y - prevSegment.y
        local dirIndex = getDirectionIndex(dx, dy)
        return 11 + dirIndex
    else
        local prevSegment = worm[segmentIndex - 1]
        local nextSegment = worm[segmentIndex + 1]
        local prevDx = worm[segmentIndex].x - prevSegment.x
        local prevDy = worm[segmentIndex].y - prevSegment.y
        local nextDx = nextSegment.x - worm[segmentIndex].x
        local nextDy = nextSegment.y - worm[segmentIndex].y

        if prevDx == nextDx and prevDy == nextDy then
            local dirIndex = getDirectionIndex(nextDx, nextDy)
            return 5 + (dirIndex % 2)
        else
            local dirIndex = getDirectionIndex(nextDx, nextDy)
            local prevdirIndex = getDirectionIndex(prevDx, prevDy)
            local bendIndex = 0
            if (prevdirIndex == 0 and dirIndex == 1) or (prevdirIndex == 3 and dirIndex == 2) then
                bendIndex = 1
            elseif (prevdirIndex == 1 and dirIndex == 2) or (prevdirIndex == 0 and dirIndex == 3) then
                bendIndex = 2
            elseif (prevdirIndex == 2 and dirIndex == 3) or (prevdirIndex == 1 and dirIndex == 0) then
                bendIndex = 3
            elseif (prevdirIndex == 3 and dirIndex == 0) or (prevdirIndex == 2 and dirIndex == 1) then
                bendIndex = 0
            end
            return 7 + bendIndex
        end
    end
end

function moveWorm(wD)
    local head = worm[1]
    local newHead = {
        x = head.x + wD.x,
        y = head.y + wD.y
    }

    
    for i, segment in ipairs(worm) do
        if newHead.x == segment.x and newHead.y == segment.y then
            return 
        end
    end

    
    local pushingGem = (newHead.x == gem.x and newHead.y == gem.y)
    local newGem = nil
    local oldGemX, oldGemY = gem.x, gem.y
    if pushingGem then
        newGem = {
            x = gem.x + wD.x,
            y = gem.y + wD.y
        }
        
        if newGem.x < 1 or newGem.x > 20 or newGem.y < 1 or newGem.y > 15 then
            return 
        end
        
        local gemExits = ground[newGem.y][newGem.x]
        if not (gemExits[1] or gemExits[2] or gemExits[3] or gemExits[4]) then
            return 
        end
        
        for i, segment in ipairs(worm) do
            if newGem.x == segment.x and newGem.y == segment.y then
                return 
            end
        end
    end

    
    if newHead.x < 1 or newHead.x > 20 or newHead.y < 1 or newHead.y > 15 then
        return 
    end

    
    table.insert(worm, 1, newHead)

    
    if pushingGem then
        gem.x = newGem.x
        gem.y = newGem.y
        
        if wD.x ~= 0 then
            ground[oldGemY][oldGemX][2] = true 
            ground[oldGemY][oldGemX][4] = true 
            
            if wD.x == 1 then
                ground[newGem.y][newGem.x][2] = true 
            else
                ground[newGem.y][newGem.x][4] = true 
            end
        elseif wD.y ~= 0 then
            ground[oldGemY][oldGemX][1] = true 
            ground[oldGemY][oldGemX][3] = true 
            
            if wD.y == 1 then
                ground[newGem.y][newGem.x][3] = true 
            else
                ground[newGem.y][newGem.x][1] = true 
            end
        end
    end

    wormDirection = wD

    if #worm > 1 then
        local trailSegment = worm[2]
        local nextSegment = worm[3]

        if nextSegment then
            local prevDx = trailSegment.x - nextSegment.x
            local prevDy = trailSegment.y - nextSegment.y

            if wormDirection.y == 1 then
                ground[trailSegment.y][trailSegment.x][1] = true
            end
            if prevDy == -1 then
                ground[trailSegment.y][trailSegment.x][1] = true
            end
            if wormDirection.x == -1 then
                ground[trailSegment.y][trailSegment.x][2] = true
            end
            if prevDx == 1 then
                ground[trailSegment.y][trailSegment.x][2] = true
            end
            if wormDirection.y == -1 then
                ground[trailSegment.y][trailSegment.x][3] = true
            end
            if prevDy == 1 then
                ground[trailSegment.y][trailSegment.x][3] = true
            end
            if wormDirection.x == 1 then
                ground[trailSegment.y][trailSegment.x][4] = true
            end
            if prevDx == -1 then
                ground[trailSegment.y][trailSegment.x][4] = true
            end
        end
    end

    table.remove(worm)
end

function love.resize(w, h)
    local scaleX = math.floor(w / 320)
    local scaleY = math.floor(h / 240)
    scale = math.min(scaleX, scaleY)
    if scale < 1 then
        scale = 1
    end
end

function love.draw()
    love.graphics.setCanvas(canvas)
    love.graphics.clear(44 / 256, 27 / 256, 46 / 256)

    for j = 1, 15 do
        for i = 1, 20 do
            local exits = ground[j][i]
            local key = (exits[1] and "1" or "0") .. (exits[2] and "1" or "0") .. (exits[3] and "1" or "0") ..
                            (exits[4] and "1" or "0")
            local tileId = board[key] or 1
            love.graphics.draw(tileset, quads.dirt[tileId], (i - 1) * TSIZE, (j - 1) * TSIZE)
        end
    end

    
    for j = 2, 14 do
        for i = 2, 19 do
            local tl = ground[j - 1][i - 1]
            local tr = ground[j - 1][i]
            local bl = ground[j][i - 1]
            local br = ground[j][i]

            
            if tl[4] and tl[1] and 
            tr[2] and tr[1] and 
            bl[4] and bl[3] and 
            br[2] and br[3] then 
                
                love.graphics.draw(tileset, quads.dirtcover, ((i - 1) - (1 / 2)) * TSIZE, ((j - 1) - (1 / 2)) * TSIZE)
            end
        end
    end

    for i, segment in ipairs(worm) do
        local quadIndex = getWormSegmentQuad(i)
        if quadIndex and quads.worm[quadIndex] then
            love.graphics.draw(tileset, quads.worm[quadIndex], (segment.x - 1) * TSIZE, (segment.y - 1) * TSIZE)
        end
    end

    love.graphics.draw(tileset, quads.gemshadow, (gem.x - 1) * TSIZE, (gem.y - 1) * TSIZE)
    love.graphics.draw(tileset, quads.gem, (gem.x - 1) * TSIZE, (gem.y - 1) * TSIZE)

    love.graphics.setCanvas()

    love.resize(love.graphics.getWidth(), love.graphics.getHeight())
    local w, h = love.graphics.getWidth(), love.graphics.getHeight()
    local canvasWidth = 320 * scale
    local canvasHeight = 240 * scale
    local canvasX = (w - canvasWidth) / 2
    local canvasY = (h - canvasHeight) / 2
    love.graphics.draw(canvas, canvasX, canvasY, 0, scale, scale)
end
