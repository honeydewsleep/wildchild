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
| Holds by | magnets meeting at the rim | two sprung latches, one at each end |
| Material | 7.7 cm³ | 7.5 cm³ |

![snap](preview/tictac_snap.png)

### How the snap one works

Two latches, one in the middle of each short end. At each, a 14 mm stretch of
the lid's rim is cut free of the wall beneath it, so it is held only at its
two ends: a small beam, printed as a bridge. A bead at its middle drops into a
groove in the base. To open or close, the beam bows 0.2 mm out of the way.

That beam is the whole point. It is a real spring with a stiffness you can
calculate — 17 N/mm sideways — so the force to open is a number, not a hope:

| | |
|---|---|
| Side force to bow one beam 0.20 mm | 3.4 N |
| Pull to pop one latch (45° ramp) | ≈ 6–9 N, depending on how rough the print is |
| At the thumb | **≈ 6–9 N**, about what the magnet version takes |
| Peak strain in the beam | 1.0 %, and only while it is passing |

The latches sit halfway between the hinge and the thumb nick, so the thumb has
two-to-one leverage over them: it supplies about half their combined pull.

The rim still interlocks all the way round — the lid's rim has a tongue that
drops into a recess in the base — but that is alignment only now, with 0.25 mm
of clearance, and holds nothing.

**What was wrong with the first version.** It put a snap bead on that tongue
and counted on the case wall bowing outward to let it past. I worked that out
as a long beam, 17–32 mm between corners, at 0.1–1 % strain. It is not a long
beam. The wall is joined to the floor along its whole length, a millimetre or
three below the bead, so what actually has to bend is a stub that short: about
110 N per millimetre of bead on this case, and over 1600 on the shallower
lozenge case. The "snap" was two rigid parts being forced past each other,
which is why it was hard to open here and impossible there. The tongue also
had only 0.15 mm of clearance round three sides, which printed as a friction
fit on top.

**Wear.** A bead that is forced wears fast; one that rides on a spring does
not, because the spring gives instead of the surface. What changes with use is
the beam relaxing slightly. If it loosens, `latch_d` puts it back, and the test
piece below means you can find the right number in ten minutes.

To stop loose contents jamming a latch, a low rib in the base stands just
behind each beam.

### Two print defects, fixed

The first snap build printed badly in two places, both found by slicing the
model layer by layer (`tools/print_check.py`) rather than by any of the fit
checks, none of which ask whether a feature has anything under it:

- **The tongue was standing on air.** It is 1.0 mm wide; 0.55 of that was over
  the wall and the rim chamfer took most of the rest, so its first layer was
  65 % unsupported and it tore away the first time the case was shut. The
  wall is now carried in underneath it, full height, wherever there is a
  tongue (`lip_footing`).
- **A 0.3 mm sliver ran along the hinge side of the opening.** The reliefs cut
  for the barrel and knuckles come within 0.3 mm of the cavity, leaving a
  20 mm strip of wall thinner than one extrusion line — which a slicer lays
  down as a loose strand across the mouth of the box. `spine_rib` adds 0.6 mm
  behind the hinge so that skin is 0.9. This one was in the magnet version
  too.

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
  the bed. The two latch beams are bridges, 14 mm long.
- **Print the test piece first.** `part="latch_test"` is one end of the case
  on its own — both halves, one latch, about ten minutes. Press them together
  and pull them apart. Too stiff: lower `latch_d` (0.20) by 0.05. Too easy:
  raise it by 0.05. Each step is roughly a quarter of the force.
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
| `latch_d` | how far the latch bead engages (0.20). The one number that sets how hard it is to open |
| `latch_k` | stiffness of each latch beam, N/mm (17). Sets the beam's height; leave it unless the beam will not fit |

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

With `closure="snap"` the same three run again, plus one more that is the only
real test of the latch:

- `part="snapfit"` — **non-empty**: intersects the closed case against a base
  built *without* its latch grooves, so what survives is exactly the material
  the beads have to ride over. If a bead were missing, too shallow, or at the
  wrong depth, the other three would all still pass and this would come up
  empty.
- `part="latchroom"` — **empty**: each latch beam, pushed inward far enough for
  its bead to clear the groove, must hit nothing. If this is not empty the
  latch cannot release however hard it is pulled — which is a fair description
  of the first version, and is exactly what none of the other checks ask.

What no check here can tell you is the force. That is calculated from the beam,
and the printer has the last word — hence the test piece.

Other parts for inspection: `left`, `right`, `closed`, `section`, `latch`
(the rim band on its own).
