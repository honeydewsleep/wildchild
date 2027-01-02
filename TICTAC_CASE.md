# Pocket Clamshell Case — hollow "tic tac" version

`scad/tictac_case.scad` → `stl/tictac_case.stl` (magnets) and
`stl/tictac_case_snap.stl` (no hardware)

A rework of the 6 mm-magnet clamshell (`case_6mm.stl`) into a plain pocket
container for tic tacs. The parts that give it its character — the
print-in-place pin hinge, the Ø6 magnet snap, the rolled pebble exterior and
the thumb scoop — are carried over unchanged. The shaped tool pockets are gone
and it is shorter and much flatter.

![flat](preview/tictac_flat.png)
![closed](preview/tictac_closed.png)

> There is also a **[gasketed version](SEALED_CASE.md)** of both closures, for
> keeping a smell in.

## What changed

| | original | this |
|---|---|---|
| Length | 60 mm | **50 mm** |
| Closed height | 15.2 mm | **11.0 mm** |
| Width (excl. hinge) | 35 mm | 35 mm |
| Interior | shaped tool pockets, retaining post, 2 tool-holding magnets | **plain open box** |
| Closure magnets | 1 pair | **2 pairs** |
| Magnet pocket | Ø6.30 × 3.2 deep | unchanged |
| Hinge | Ø2.30 pin, Ø4.30 barrel | unchanged |

Closed it is **50 × 35 × 11 mm**, plus the 2.4 mm the hinge barrel stands
proud of the spine (37.4 mm over the hinge). Interior capacity ≈ 10 cm³ —
roughly two-thirds of a shop tic tac box. About 9 g of PLA.

The original carried four magnets: one closure pair, plus two more sunk in the
pocket floor to grip the steel tool it was built around. Those two are useless
for sweets, so the count is reused as a **second closure pair** — same four
magnets per case, twice the snap, and it can't be twisted open from one end.

## Keeping the feel

The exterior is the original's construction, not an approximation of it: a flat
bottom, a circular-arc roll up the flank, then a short straight band to the
parting line. The original's arc is r = 7.107 turning vertical 2.18 mm below
the rim; both are scaled by the height change (5.5/7.6) to r = 5.14 at
3.92 mm, so the silhouette stays proportionally identical instead of going
slab-sided. Plan corner radius (9 mm), wall (2.45 mm), floor (1.4 mm), rim
chamfer (0.4 mm) are all as measured.

The thumb divot is the original's exact construction: a **capsule lying along
the rim line** — a rod of radius 2.766 with its axis *on* the parting plane,
sunk 0.989 mm into the flank, with a 10.098 mm straight run. Fitted to the
original at 0.04 mm RMS over its full depth. It matters that it is a capsule
and not a dish: it gives a flat-bottomed groove 14.34 mm long that a thumb pad
sits in, rather than a lens that a thumb skates off.

The hinge is reproduced dimension for dimension off the original, and every
number below was measured back off `case_6mm.stl` rather than chosen:

| | original | here |
|---|---|---|
| pin | r 1.150 | 1.15 |
| barrel outer | r 2.149 | 2.15 |
| pin ↔ barrel bore | 0.200 mm | 0.200 |
| barrel ↔ facing shell | 0.249 mm | 0.250 |
| barrel ring length | 19.40 mm | 19.35 |
| axial gap ring ↔ knuckle | 0.35 / 0.30 | 0.30 |
| overall hinge length | 27.30 mm | 27.20 |

The knuckle tips are **ellipsoidal, running out over 2.50 mm** — not
hemispherical. That one detail is what sets the overall length: capping a
2.15 mm barrel with hemispheres instead stretches the hinge to 31.3 mm.

The pin half and the barrel half are the same tray mirrored about the pivot, so
the two shells and their magnets line up exactly when it shuts.

## Two closures

`closure` picks how it stays shut. Both are dimensionally identical from the
outside — 50 × 35 × 11 mm either way.

| | `"magnet"` (default) | `"snap"` |
|---|---|---|
| STL | `tictac_case.stl` | `tictac_case_snap.stl` |
| Hardware | 4 × Ø6 × 3 mm discs | **none** |
| Holds by | magnets meeting at the rim | a snap bead on an interlocking rim |
| Material | 7.7 cm³ | 7.5 cm³ |

![snap](preview/tictac_snap.png)

### How the snap one works

The rims step into each other instead of butting. The inner part of the lid's
rim — the tongue, 1.0 mm wide and 1.6 tall — stands proud and drops into a
recess in the base. On the tongue's outer face is a bead 0.45 mm proud, on the
straight runs only: 15 mm across each short end and 7 mm by each front corner.
It snaps into a groove in the recess. With 0.15 mm of clearance the net catch
is 0.30 mm.

**The tongue is the spring, and it works because it is barely attached.** It
is 1.0 mm wide, but only 0.15 of that is over the wall; the rim chamfer falls
away under the rest. Sliced at 0.2 mm, its first layer lands on about a third
of its width and the other two thirds are printed over air. That narrow seat
is what lets the tongue lean and bow out of the bead's way, and where the
beads push hardest it peels off its seat altogether and becomes a small beam
held at the corners. That is the snap.

This is the geometry of the first snap version, restored exactly. Slice for
slice it matches that version's file everywhere except the hinge side, where
`spine_rib` (below) is kept.

**How it was lost, and why it is back.** Four versions were printed:

1. *The original.* Snapped shut with the right force. It also looked broken: a
   stretch of tongue came away from the rim the first time it was closed.
2. *The "fix".* A layer-by-layer check showed the tongue's first layer 65 %
   unsupported, so I filled in the wall underneath it. That turned the tongue
   from a flexing strip into a rigid stub 1.6 mm tall, and the case could
   barely be opened. I blamed the bead and never suspected the fix.
3. *Sprung latch beams, 0.20 mm catch.* Would not stay shut.
4. *Sprung latch beams, 0.45 mm catch.* Still would not latch.

The stretch of tongue that came away in version 1 was not the fault. It was
the mechanism, forming itself. So nothing is under the tongue now, and there
is an assert-style warning at the top of the snap section of the file saying
so.

I have not confirmed this on a print. It rests on one fact — the only version
that worked is the one without the footing — and on the geometry matching.

**What to expect.** The tongue will come off its seat in places, most likely
across the two short ends, the first few times the case is closed. It stays
attached round the corners, where there is no bead pushing on it. If a length
of tongue ever comes away completely, that is a real failure and worth telling
me about.

### One print defect, fixed

**A 0.3 mm sliver ran along the hinge side of the opening.** The reliefs cut
for the barrel and knuckles come within 0.3 mm of the cavity, leaving a 20 mm
strip of wall thinner than one extrusion line — which a slicer lays down as a
loose strand across the mouth of the box. `spine_rib` adds 0.6 mm behind the
hinge so that skin is 0.9. This is on the far side of the case from the snap
rim and does not touch it. It was in the magnet version too.

## Printing

Print **as exported** — laid open flat, both cavities up, hinge in place. No
supports.

- 0.2 mm layers, 3 walls, 15 % infill, PLA or PETG.
- The barrel bridges over the pin on one layer; that gap is the original's
  0.20 mm and wants no ironing or elephant-foot compensation on the first
  layer. If your printer squashes it shut, raise `pin_clr` to 0.25.
- **`tictac_case.stl` only — 4 × Ø6 × 3 mm disc magnets.** Press them into the
  four rim pockets after printing. Check the polarity across the closed case
  before gluing — the pairs must attract, and the two pairs must agree with
  each other. A drop of CA once you're sure; they sit 0.2 mm below the rim so
  the shells still meet face to face.
- **`tictac_case_snap.stl` — nothing to add**, it is done when it comes off
  the bed. **Print it at 0.2 mm layers with a 0.2 mm first layer.** The snap
  depends on how the tongue's first layer lands on the rim, and that depends
  on where the rim (5.5 mm up) falls on the layer grid. Other layer heights
  will print, but may snap harder or softer.
- The tongue's first layer is mostly over air and will look rough underneath.
  That is expected. Do not add supports there.
- Work the hinge loose with a fingernail before the first full close.

## Parameters

Everything lives at the top of `scad/tictac_case.scad`. The ones worth
touching:

| | |
|---|---|
| `case_len` | length (50) |
| `half_h` | per-half height — closed height is twice this (5.5) |
| `mag_dia` / `mag_depth` | magnet pocket, sized for Ø6 × 3 discs |
| `mag_y` | where the closure pairs sit along the length |
| `pin_clr` / `body_clr` | hinge clearances, as measured off the original (0.20 / 0.25) |
| `scoop` | set `false` to drop the thumb divot |
| `closure` | `"magnet"` or `"snap"` |
| `hinge` | `"barrel"` (the original's) or `"flush"` (hidden in the spine). The flush hinge is built and checked on the [lozenge case](LOZENGE_CASE.md) only — not yet on this one |
| `bead_d` | how far the snap bead stands proud (0.45). Net catch is this less `lip_clr` |
| `lip_clr` | clearance between tongue and recess (0.15) |
| `lip_seat` | 0 here. A fork whose rim falls elsewhere on the layer grid can set the width of ledge the tongue lands on; 0.35 is what this case gets at 0.2 mm layers |

The snap numbers are the ones from the version that worked. Change one at a
time and print between.

Raising `half_h` to 6.0 gives a 12 mm case with a deeper box; the exterior roll
does not rescale automatically, so nudge `edge_r`/`edge_tan` by the same ratio
(× h/5.5) if you change it much.

## Rendering and checks

```bash
./render.sh stl      # writes both tictac_case.stl and tictac_case_snap.stl
./render.sh check    # hinge checks — see what each must report, below
./render.sh png      # preview images
```

Three fit checks guard the hinge, in the style of `scad/fit_check.scad`:

- `part="collide"` — **empty**: the two halves must not touch anywhere on the
  bed, or the hinge prints as one fused lump.
- `part="shut"` — **empty**: with the case folded, nothing may interfere. The
  rims are expected to meet exactly on the parting plane (that is the seal), so
  that plane is excluded from the test.
- `part="engage"` — **non-empty**: the pin must actually run through the
  barrel. Note that the two emptiness checks above cannot catch a missing pin —
  deleting it makes them pass *more* easily — which is exactly how a pinless
  first cut of this model got through review.

All three only test two poses: flat, and fully shut. A rub that happens
*between* them — while the lid is swinging — passes all three. `tools/fold_check.py`
walks the fold and prints the worst clearance at stations along the hinge:

```bash
python3 tools/fold_check.py stl/tictac_case.stl 5.5      # this case
python3 tools/fold_check.py case_6mm.stl        7.6      # the original, to compare
```

It needs trimesh/shapely/scipy, so it is deliberately not wired into
`render.sh` — that stays a pure-OpenSCAD build. Current result matches the
original station for station: 0.199 mm through the barrel, and a 0.044 mm
pinch where the two rim corners pass each other at ~170°, which is inherent to
the 0.50 mm gap between the halves and is present on the original too.

With `closure="snap"` the same three run again, plus one:

- `part="snapfit"` — **non-empty**: intersects the closed case against a base
  built *without* its bead groove, so what survives is exactly the material
  the bead has to ride over.

`tools/print_check.py stl/tictac_case_snap.stl` will report the tongue's first
layer as an overhang, 35 % supported, and its tip as thin. Both are meant.
Every attempt to make that report clean has made the case worse.

What no check here can tell you is how it feels. Three versions passed every
check they had and failed in the hand.

Other parts for inspection: `left`, `right`, `closed`, `section`.
