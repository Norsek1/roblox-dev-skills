---
name: roblox-cutscenes
description: Author or repair Roblox character animations and cinematics with Blender and Roblox Studio. Use for R15 poses, vehicle and prop contacts, facial reactions, camera cuts, intro playback, skip UI, or requests for анимации персонажей и катсцены Roblox.
---

# Roblox character animation and cutscenes

## Build the shot around the action

Identify the active Studio place, target rig, end pose, direction of travel and timing from the request. Preserve the user's existing animation pipeline and work in their open Blender scene via MCP when requested. Keep a copy of existing actions before changing keys. For a timing-only change, retime the approved action and its props together.

Write a beat sheet in seconds and frames. Put contact, release and recovery on separate keys. For a rider who jumps clear, specify which side and whether the rider stands, rolls or slides. Put the first readable face reaction after the cause. Keep bystanders outside the frame until their cue.

## Pose and transfer

- Take segment lengths, joint offsets, axes and scale from the target rig. R15 has knees and elbows. R6 needs its own blocking with rigid limbs. Never invent missing joints or claim parity without a second test.
- Key pose bones on an armature. Inspect the silhouette in side and front views with stepped keys. Then shape the curves and stagger secondary reactions. Check half frames around reversals. A held grip and a spinning axle have different interpolation needs.
- Establish one coordinate convention. With Blender +Y forward and +Z up, the point (x,y,z) maps to Roblox (x,z,-y). For rotations use a change of basis on both sides of the matrix. Convert local rest axes before applying the pose. Keep global travel in one place to avoid double movement.
- Prefer an Animator for standard avatar actions. For a local cinematic double driven by baked transforms, capture rest attachments before disabling animation. Traverse parent first. With matching joint axes, childWorld = parentWorld * C0 * localPose * inverse(C1). Preserve accessory weld offsets. Avoid inheriting live idle rotations, scale changes or player movement.
- Keep prop pivots separate. Spin a wheel by signed arc distance divided by radius. After release use its independent path and spin. Interpolate axle position plus orientation, then apply each spoke's fixed offset. Phase the two pedals half a turn apart and counter-rotate their platforms. Solve wrists against the rotating grips, knees against the pedal paths, then release each contact explicitly.

## Verify contacts

Use [contacts.py](references/contacts.py) inside Blender on the evaluated scene. Give each marker a local offset in its pose bone's coordinate frame. For a rotating handlebar, compare the palm marker to the grip marker every frame. For planted feet, compare the sole to its first contact point. Set tolerances in scene units and check real mesh clearance separately. Run again on the saved file. Record actual worst errors and untested cases.

## Stage in Studio

Use a local copy for each actor. Match skin across HumanoidDescription, BodyColors and parts. Check the spawned NPC under gameplay lighting. Replace the double's face when drawing expressions and check glasses, hats and hair in close-up. Keep the real avatar intact.

Build a shot list with distinct jobs. A chase view establishes direction, a low insert shows the impact, a three-quarter front view shows the reaction, and a wide frame keeps the landing and prop in view. Maintain screen direction across cuts. Check the horizon from spawn as well as the ends of the set. Hide isolated scenery outside playback and ensure it is streamed in before the opening shot.

For an intro, create a black overlay before loading the cast. Gate autoplay per client session, wait for the avatar with a timeout, and fade after placing the camera. Keep an accessible Skip button above the fade, with touch and keyboard support. Use one cleanup path for normal completion, cancellation, respawn and errors. Release input, remove temporary UI and doubles, restore camera mode, focus and FOV, and leave replay usable.

## Acceptance

Play the whole sequence in Studio, then skip on a second pass. Verify movement and camera recovery, avatar appearance, foot lock, wheel direction, and the exact frame when other actors become visible. Test narrow screens if available. Deliver editable actions and the requested game artifact. Distinguish Blender previews from the final in-game cut and report any remaining limitations.

