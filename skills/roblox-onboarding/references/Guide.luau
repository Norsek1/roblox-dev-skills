-- Pure ModuleScript. The caller owns replication, GUI objects and input.
local Guide = {}

function Guide.step(s)
    if not s.ready or not s.introFinished then return "Wait" end
    if s.racing or s.returning or s.completed then return "Hidden" end
    if not s.owned then
        if not s.shopOpen then return "Shop" end
        if not s.selected then return "Select" end
        return s.pending and "Pending" or "Buy"
    end
    if s.shopOpen then return "Hidden" end
    if s.energy >= s.goal then
        return s.training and "Exit" or "Start"
    end
    if s.training then return "Train" end
    return s.hasPlot and "Plot" or "Wait"
end

function Guide.ratio(remaining, capacity)
    if capacity <= 0 then return 0 end
    return math.clamp(remaining / capacity, 0, 1)
end

-- Input and output rectangles use x,y,width,height in the same GUI coordinates.
-- A nil result means hide the masks. Use an edge pointer for off-screen targets.
function Guide.spotlight(W, H, x, y, w, h, padding)
    if W <= 0 or H <= 0 or w <= 0 or h <= 0 then return nil end
    if x >= W or y >= H or x+w <= 0 or y+h <= 0 then return nil end
    local p = math.max(0, padding or 0)
    local l, t = math.max(0, x-p), math.max(0, y-p)
    local r, b = math.min(W, x+w+p), math.min(H, y+h+p)
    return {l, t, r-l, b-t}, {
        {0, 0, W, t}, {0, b, W, H-b},
        {0, t, l, b-t}, {r, t, W-r, b-t},
    }
end

return Guide
