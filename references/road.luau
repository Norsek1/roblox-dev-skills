-- Paste this helper before the calls in a Studio edit command.
-- dist increases towards -Z. Heights refer to the TOP of the asphalt.
local function road(parent, x, dist, height, run, rise, width, color)
    assert(run > 0 and width > 0)
    local cf = CFrame.new(x, height + rise/2, -dist - run/2)
        * CFrame.Angles(math.atan2(rise, run), 0, 0)
    local length = math.sqrt(run*run + rise*rise)
    local function strip(name, offset, y, w, t, colour, solid)
        local p = Instance.new("Part")
        p.Name = name
        p.Size = Vector3.new(w,t,length + .012)
        p.CFrame = cf * CFrame.new(offset,y-t/2,0)
        p.Color = Color3.fromHex(colour)
        p.Material = Enum.Material.Plastic
        p.Anchored = true
        p.CanCollide = solid
        p.CanTouch = false
        p.CanQuery = solid
        for _, face in {"Top","Bottom","Left","Right","Front","Back"} do
            p[face.."Surface"] = Enum.SurfaceType.Studs
        end
        p.Parent = parent
    end
    strip("Asphalt",0,0,width,.55,color or "495874",true)
    for _,s in {-1,1} do
        strip("Edge",s*(width/2-1),.025,.45,.08,"FFF9DF",false)
    end
    return dist+run,height+rise
end
-- Example:
-- local d,h = road(workspace,0,0,0,72,19,21)
-- road(workspace,0,d,h,80,0,21)

