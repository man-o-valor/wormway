local tileset
local quads = {}
local canvas
local scale = 2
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
local endPlate = {
    x = 5,
    y = 5
}  
local obstacles = {}  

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
    quads.obstacle = love.graphics.newQuad(5 * TSIZE, 4 * TSIZE, TSIZE, TSIZE, imageWidth, imageHeight)
    quads.obstacle2wide1 = love.graphics.newQuad(6 * TSIZE, 4 * TSIZE, TSIZE, TSIZE, imageWidth, imageHeight)
    quads.obstacle2wide2 = love.graphics.newQuad(7 * TSIZE, 4 * TSIZE, TSIZE, TSIZE, imageWidth, imageHeight)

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
    quads.endPlate = love.graphics.newQuad(2 * TSIZE, 4 * TSIZE, TSIZE, TSIZE, imageWidth, imageHeight)
    quads.endPlate = love.graphics.newQuad(2 * TSIZE, 4 * TSIZE, TSIZE, TSIZE, imageWidth, imageHeight)
    quads.endplate = love.graphics.newQuad(2 * TSIZE, 4 * TSIZE, TSIZE, TSIZE, imageWidth, imageHeight)

    
    spawnEntities()

    for j = 1, 15 do
        ground[j] = {}
        for i = 1, 20 do
            ground[j][i] = {false, false, false, false}
        end
    end

    canvas = love.graphics.newCanvas(320, 240)

    
    clearArea(endPlate.x, endPlate.y)
    clearArea(gem.x, gem.y)
    
    
    generateObstacles()
end

function spawnEntities()
    local occupied = {}
    
    
    repeat
        endPlate.x = math.random(3, 18)
        endPlate.y = math.random(3, 13)
    until not occupied[endPlate.y * 20 + endPlate.x]
    occupied[endPlate.y * 20 + endPlate.x] = true
    
    
    repeat
        gem.x = math.random(3, 18)
        gem.y = math.random(3, 13)
        
        
        local distSq = (gem.x - endPlate.x)^2 + (gem.y - endPlate.y)^2
        
    until not occupied[gem.y * 20 + gem.x] and distSq >= 64
    occupied[gem.y * 20 + gem.x] = true
    
    
    local wormHeadX, wormHeadY
    repeat
        
        
        wormHeadX = math.random(6, 19) 
        wormHeadY = math.random(2, 14)
    until not occupied[wormHeadY * 20 + wormHeadX]
    
    
    worm = {}
    for i = 0, 5 do
        local x = wormHeadX - i
        
        
        if x < 1 then
            x = x + 20
        end
        
        if occupied[wormHeadY * 20 + x] then
            break
        end
        table.insert(worm, {x = x, y = wormHeadY})
        occupied[wormHeadY * 20 + x] = true
    end
    
    
    if #worm < 2 then
        worm = {{x = wormHeadX, y = wormHeadY}, {x = wormHeadX - 1, y = wormHeadY}}
    end
    
    wormDirection = {x = 1, y = 0}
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
    elseif key == 'r' then
        resetLevel()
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

function isObstacleAt(x, y)
    for _, obstacle in ipairs(obstacles) do
        if obstacle.x == x and obstacle.y == y then
            return true
        end
    end
    return false
end

function generateObstacles()
    obstacles = {}
    local placed = 0
    local maxAttempts = 500
    local attempts = 0
    
    
    while placed < 30 and attempts < maxAttempts do
        attempts = attempts + 1
        local x = math.random(1, 20)
        local y = math.random(1, 15)
        
        local exits = ground[y][x]
        local hasOpenPath = exits[1] or exits[2] or exits[3] or exits[4]
        
        local occupied = false
        for _, segment in ipairs(worm) do
            if segment.x == x and segment.y == y then
                occupied = true
                break
            end
        end
        
        if not occupied and not (gem.x == x and gem.y == y) and 
           not (endPlate.x == x and endPlate.y == y) and 
           not isObstacleAt(x, y) and 
           not hasOpenPath then
            
            table.insert(obstacles, {x = x, y = y, type = "normal"})
            placed = placed + 1
        end
    end

    
    for i = 1, #obstacles do
        local obsA = obstacles[i]
        
        
        if obsA.type == "normal" then
            for j = 1, #obstacles do
                local obsB = obstacles[j]
                
                
                if obsB.type == "normal" and obsB.y == obsA.y and obsB.x == obsA.x + 1 then
                    
                    if math.random() > 0.2 then
                        obsA.type = "wideLeft"
                        obsB.type = "wideRight"
                    end
                    break 
                end
            end
        end
    end
end

function clearArea(x, y)
    
    ground[y][x] = {true, true, true, true}
    ground[y-1][x] = {true, true, false, true}
    ground[y+1][x] = {false, true, true, true}
    ground[y][x-1] = {true, false, true, true}
    ground[y][x+1] = {true, true, true, false}
    ground[y-1][x-1] = {true, false, false, true}
    ground[y-1][x+1] = {true, true, false, false}
    ground[y+1][x-1] = {false, false, true, true}
    ground[y+1][x+1] = {false, true, true, false}
end

function resetLevel()
    
    for j = 1, 15 do
        for i = 1, 20 do
            ground[j][i] = {false, false, false, false}
        end
    end
    
    spawnEntities()
    
    clearArea(endPlate.x, endPlate.y)
    clearArea(gem.x, gem.y)
    
    generateObstacles()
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

    
    if isObstacleAt(newHead.x, newHead.y) then
        return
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
        
        if isObstacleAt(newGem.x, newGem.y) then
            return
        end
    end

    if newHead.x < 1 or newHead.x > 20 or newHead.y < 1 or newHead.y > 15 then
        return
    end

    table.insert(worm, 1, newHead)

    if pushingGem then
        gem.x = newGem.x
        gem.y = newGem.y

        
        if gem.x == endPlate.x and gem.y == endPlate.y then
            resetLevel()
            return
        end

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
    love.graphics.clear(44 / 255, 27 / 255, 46 / 255)

    
    for j = 1, 15 do
        for i = 1, 20 do
            local exits = ground[j][i]
            local key = (exits[1] and "1" or "0") .. (exits[2] and "1" or "0") .. (exits[3] and "1" or "0") ..
                            (exits[4] and "1" or "0")
            local tileId = board[key] or 1
            love.graphics.draw(tileset, quads.dirt[tileId], (i - 1) * TSIZE, (j - 1) * TSIZE)
        end
    end

    
    love.graphics.draw(tileset, quads.endplate, (endPlate.x - 1) * TSIZE, (endPlate.y - 1) * TSIZE)

    
    for j = 2, 14 do
        for i = 2, 19 do
            local tl = ground[j - 1][i - 1]
            local tr = ground[j - 1][i]
            local bl = ground[j][i - 1]
            local br = ground[j][i]

            if tl[4] and tl[1] and tr[2] and tr[1] and bl[4] and bl[3] and br[2] and br[3] then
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

    
    for _, obstacle in ipairs(obstacles) do
        local q = quads.obstacle 
        
        if obstacle.type == "wideLeft" then
            q = quads.obstacle2wide1
        elseif obstacle.type == "wideRight" then
            q = quads.obstacle2wide2
        end
        
        love.graphics.draw(tileset, q, (obstacle.x - 1) * TSIZE, (obstacle.y - 1) * TSIZE)
    end

    
    love.graphics.draw(tileset, quads.gemshadow, (gem.x - 1) * TSIZE, (gem.y - 1) * TSIZE)
    love.graphics.draw(tileset, quads.gem, (gem.x - 1) * TSIZE, (gem.y - 1) * TSIZE)

    
    love.graphics.setCanvas()

    local w, h = love.graphics.getWidth(), love.graphics.getHeight()
    local canvasWidth = 320 * scale
    local canvasHeight = 240 * scale
    local canvasX = (w - canvasWidth) / 2
    local canvasY = (h - canvasHeight) / 2
    
    love.graphics.draw(canvas, canvasX, canvasY, 0, scale, scale)
end
