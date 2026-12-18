#!/usr/bin/env python3
"""Layer-by-layer printability check for a print-in-place STL.

The OpenSCAD fit checks ask whether the two halves clear each other.  None of
them asks whether the thing can actually be laid down: a feature can pass all
of them and still be standing on nothing.  This slices the model the way a
slicer would and, for every island in every layer, reports how much of it has
material directly underneath.

    python3 tools/print_check.py stl/tictac_case_snap.stl [layer_height]

Flags, per layer:
  FLOATING   an island with (almost) nothing under it at all
  OVERHANG   an island whose unsupported part reaches further than `reach`
             past its support (default 0.6 mm — more than a perimeter and a
             half hanging in air)
  THIN       material narrower than one extrusion line (0.4 mm) that is not
             just the feathered edge of something wider — a slicer either
             drops it or lays it down as a loose strand
Bridges that are anchored at both ends are reported separately as BRIDGE,
since those are printable by design (the lozenge springs are bridges).

Needs trimesh + shapely.  Not wired into render.sh, which stays pure OpenSCAD.
"""
import sys
import numpy as np
import trimesh
from shapely.geometry import Polygon
from shapely.ops import unary_union


def layer_polys(mesh, z):
    s = mesh.section(plane_origin=[0, 0, z], plane_normal=[0, 0, 1])
    if s is None:
        return []
    flat, _ = s.to_planar(to_2D=np.eye(4), check=False)
    out = []
    for poly in flat.polygons_full:
        p = poly.buffer(0)
        if not p.is_empty and p.area > 1e-4:
            out.extend(list(p.geoms) if p.geom_type == "MultiPolygon" else [p])
    return out


def depth_of(region):
    """How far the region reaches from its edge (inscribed half-width x2)."""
    d = 0.0
    while d < 6.0:
        if region.buffer(-(d + 0.05)).is_empty:
            break
        d += 0.05
    return 2 * d


def check(path, lh=0.2, reach=0.6, line=0.4):
    mesh = trimesh.load(path)
    zmax = mesh.bounds[1][2]
    n = int(round(zmax / lh))
    prev = None
    findings = []
    for k in range(n):
        z = (k + 0.5) * lh
        polys = layer_polys(mesh, z)
        if prev is not None:
            below = unary_union(prev) if prev else None
            for p in polys:
                if below is None or below.is_empty:
                    findings.append((z, "FLOATING", p, p.area, 0.0, p))
                    continue
                sup = p.intersection(below)
                frac = sup.area / p.area
                hang = p.difference(below.buffer(0.02))
                if frac < 0.02:
                    findings.append((z, "FLOATING", p, p.area, frac, hang))
                    continue
                if hang.is_empty or hang.area < 0.05:
                    continue
                parts = list(hang.geoms) if hasattr(hang, "geoms") else [hang]
                for h in parts:
                    if h.area < 0.05:
                        continue
                    d = depth_of(h)
                    if d < reach:
                        continue
                    # a bridge touches support on (at least) two separate sides
                    touch = h.buffer(0.06).intersection(sup)
                    nt = len(touch.geoms) if hasattr(touch, "geoms") else (0 if touch.is_empty else 1)
                    kind = "BRIDGE" if nt >= 2 else "OVERHANG"
                    findings.append((z, kind, p, h.area, frac, h))
        for p in polys:
            core = p.buffer(-line / 2).buffer(line / 2 + 0.01)
            thin = p.difference(core)
            parts = list(thin.geoms) if hasattr(thin, "geoms") else ([] if thin.is_empty else [thin])
            for t in parts:
                b = t.bounds
                if t.area > 0.3 and max(b[2] - b[0], b[3] - b[1]) > 2.0:
                    findings.append((z, "THIN", p, t.area, 1.0, t))
        prev = polys
    return findings


def main():
    if len(sys.argv) < 2:
        sys.exit(__doc__)
    path = sys.argv[1]
    lh = float(sys.argv[2]) if len(sys.argv) > 2 else 0.2
    f = check(path, lh)
    print(f"{path}  (layer {lh} mm)")
    if not f:
        print("  nothing floating, nothing overhanging past 0.6 mm")
        return 0
    print(f"  {'z':>5}  {'kind':9} {'area':>7} {'under':>6}   where (X, Y of the unsupported part)")
    bad = 0
    for z, kind, p, a, frac, h in f:
        b = h.bounds
        print(f"  {z:5.2f}  {kind:9} {a:7.2f} {frac*100:5.0f}%   "
              f"X {b[0]:6.2f}..{b[2]:6.2f}  Y {b[1]:6.2f}..{b[3]:6.2f}")
        bad += kind != "BRIDGE"
    print(f"  {bad} problem(s), {len(f) - bad} bridge(s)")
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
