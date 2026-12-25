"""Run in Blender. Example: check(scene, 20, 40, (rig, 'LeftFoot', (0,0,0))).
For grip lock, pass target=(bike, 'Steer', grip_offset) in bone-local coordinates.
"""
from mathutils import Vector


def marker(spec):
    rig, name, offset = spec
    return rig.matrix_world @ rig.pose.bones[name].matrix @ Vector(offset)


def check(scene, start, end, source, target=None, tolerance=0.02):
    """Return the largest marker separation, sampling whole and half frames."""
    if end < start or tolerance < 0:
        raise ValueError("Invalid frame interval or tolerance")
    saved = scene.frame_current, scene.frame_subframe
    try:
        scene.frame_set(start)
        fixed = marker(source).copy()
        errors = []
        for tick in range(2 * start, 2 * end + 1):
            scene.frame_set(tick // 2, subframe=(tick % 2) / 2)
            expected = marker(target) if target is not None else fixed
            errors.append(((marker(source) - expected).length, tick / 2))
        distance, frame = max(errors)
        return dict(passed=distance <= tolerance, distance=distance, frame=frame)
    finally:
        scene.frame_set(saved[0], subframe=saved[1])

