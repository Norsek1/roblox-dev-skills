---
name: roblox-stud-maps
description: Create or extend bright classic Roblox stud maps with rideable routes, terraced hubs, distinct themed zones, block props and roadside wildlife. Use for Roblox Studio maps in this style, including cycling simulators and requests in Russian for карты со Studs, базы, подъёмы и локации.
---

# Roblox Stud Maps

Build an editable world in the requested place. Keep the player's speed, route and sight lines in mind when choosing the scale. The screenshots here illustrate one cycling map. Adapt the layout, palette and props to the user's game.

## Start with a route

1. Identify the intended Studio session, its edit/play state, existing spawn, grouped models and terrain heights. Use the current Roblox MCP skill list and best practices. Preserve unrelated work and the user's running test. For an extension, read the existing final road transform and width before placing anything.
2. Block out the route, then build outward. A convenient coordinate convention is X lateral, Y height, negative Z forward. Use the helper in [references/road.luau](references/road.luau) for a continuous road. A 21 stud wide road, 44 stud grassy corridor and rise of 19 over 72 work well for a gentle first hill. Increase difficulty by varying one thing at a time. Keep the riding surface solid and stripes, curbs, painted arrows and trim non-collidable.
3. For a [six-plot hub](assets/hub.jpg), try plot centres at X ±38 and Z −56, 0, 56. Make each lot 40 by 44 with clipped corners, a thin charcoal edge, a vivid accent stripe and a stencilled number. Preserve clear exits. Put each lot's unique prop on the rear strip. For bikes try a repair bench, pump, prize podium, drink stand, bike display and helmets. Use two visible terraces at +9 and +19 with a gap along the route. Put spectator stands or lights on the lower shelf and vary the upper skyline.
4. Split large work into named models by zone, with separate road, decor, wildlife and gates. Assemble batches off-tree, parent each batch and yield. Keep static construction out of gameplay scripts. Anchor solids. Set all six surfaces of each plastic Part to Studs. Prefer colour and silhouette over dense micro-detail.

## Pace the course

For an uphill simulator, [estimate training time per gate](references/progression.md) before extending the world. Place the training target inside the assigned plot with a clear exit toward the route. Verify world markers from a moving camera at the actual approach speed.

## Art direction

Open the relevant images before dressing the zone. Use a dominant ground colour, a darker vertical face and a bright edge or landmark. Alternate a pair of nearby grass or sand colours on large tiles. Break long cliff rims with irregular short turf overhangs. Vary scale, rotation and grouping. Leave clearings and a readable horizon between clusters.

- [Forest](assets/forest.jpg) — stepped conifers, apple crowns, a cut log and low mushrooms. Leave open grass beside the track for motion.
- [Jungle](assets/jungle.jpg) — darker hanging canopy, warm bark, long looping vines. Contrast palms with a shallow turquoise stepped pool, lilies and basalt waterfall.
- [Desert](assets/desert.jpg) — alternate rust and honey bands on mesas. Offset a natural bridge with ribs, agave and flowering cacti.
- [Lava](assets/lava.jpg) — carry the road across a dark causeway. Place molten channels below road height, tiered volcanoes on opposite sides and small hot accents. Keep the lane markings brighter than the road.
- [Orbit](assets/orbit.jpg) — use local dark sky panels, small star clusters, one tilted ring planet, a rocket and a satellite. Check the approach from the previous zone for exposed panel edges. Keep global daylight for earlier zones.
- [Jump silhouette](assets/jump.jpg) — frame the subject against a quiet patch of ground, with a visible ground shadow.

## Model and animate

When Blender is requested, use the user's preferred bridge. For live iteration, switch the visible Blender window to the working scene and frame the models. Keep unrelated objects intact. Build named cuboid components with a consistent ground pivot and separate moving limbs. For Blender Z-up to Studio Y-up use (x,z,−y) and conjugate each rotation by that basis change. Rebuild boxes as editable Parts when that preserves the shape. Verify one asymmetric detail, size and colours.

For roadside creatures choose a bounded patch clear of props. Pick a new target by drawing a heading and hop length, rejecting points outside the patch. Keep the whole patch on one side. Minimum absolute X must exceed half the road width plus maximum rotated reach plus a safety margin. Interpolate across the hop with height 4hu(1−u), crouch before takeoff, then settle. Turn toward the new bearing using the shortest angular difference. Give swinging animals discrete vine anchors with reachable neighbours. For client-only motion cache rest transforms, handle streamed models and skip distant actors.

## Optional cinematic stage

For a [cycling close-up](assets/bike.jpg), reuse the wheelbase, road markings and foliage palette. Isolate the stage from the playable route. Budget for streaming and camera travel. Put the wheel pivots at the axles so rim rotation matches distance divided by radius. Test that cancellation and normal playback both restore the camera, release controls and remove stand-ins.

## Finish in Studio

Use SurfaceGui text on gantries so labels stay editable. Check from a rider's camera and a wide view. Raycast down the centre, both wheel paths and both edges, especially just before and after every seam. Compare hits with expected heights. Test exit paths and play through motion. Measure moving parts including tails, using their rotated extents. Report any untested vehicle physics separately. Remove temporary test objects. Preserve a local backup when requested and verify it reopens. Publishing requires authorization.
