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

Two latches, one in the middle of each short end. At each, an 18 mm stretch of
the lid's rim is cut free of the wall beneath it, so it is held only at its
two ends: a small beam, printed as a bridge. A wedge-shaped bead at its middle
hooks under a lip in the base wall. To open or close, the beam bows 0.45 mm out
of the way.

![section through a latch](preview/latch_section.png)
![the beam and its bead](preview/latch_detail.png)

That beam is a real spring, so the force to open is a number that follows from
its dimensions:

| | |
|---|---|
| Beam | 18 long × 0.8 thick × 2.9 tall, fixed at both ends |
| Catch depth | 0.45 mm |
| Side force to bow one beam that far | 5.5 N |
| Pull to pop one latch (45° ramp) | ≈ 10 N |
| At the thumb | **≈ 8–12 N**, about what the magnet version takes |
| Peak strain in the beam | 1.3 %, and only while it is passing |

The latches sit halfway between the hinge and the thumb nick, so the thumb has
two-to-one leverage over them: it supplies about half their combined pull.

The rim still interlocks all the way round — the lid's rim has a tongue that
drops into a recess in the base — but that is alignment only, with 0.25 mm of
clearance, and holds nothing.

**This is the third attempt, and both earlier ones were printed.**

1. *A bead on the tongue, no spring.* Could barely be opened. It counted on the
   case wall bowing outward to let the bead past, worked out as a long beam.
   The wall is joined to the floor a millimetre or three below the bead, so
   what actually has to bend is a stub that short: two rigid parts being forced
   past each other.
2. *Sprung beams, but a 0.20 mm catch.* Would not stay shut. The spring was
   right and the catch was not: it engaged by 0.20 mm, and the lip it caught on
   was one or two layers tall. A nozzle rounds every edge by about that much
   and a slicer has two layers to draw the whole thing with, so most of the
   catch was probably not there on the print. (That is the explanation that
   fits; I have not measured a printed one.) The beam was also only 14 mm long, which
   is why the catch was that shallow — a deeper one would have overstrained it.

What changed for this one:

- The catch is 0.45 mm deep, and both faces of it are 45° ramps several layers
  tall, backed by solid wall. Nothing about it is a feather edge.
- The beam is 18 mm, running a little into the corners at each end. Strain
  goes with catch depth over length squared, so the extra length is what pays
  for the deeper catch.
- Where the bead catches, the base wall is padded out to 0.10 mm from the
  beam. Before, the catch depth depended on the 0.25 mm loose fit of the
  tongue, and lost whatever the print added to it.

**Wear.** The holding faces are ramps riding on a spring, so they give rather
than grind. What changes with use is the beam relaxing slightly; a deeper catch
has more to lose before that matters.

**Tuning.** `latch_f` is the side force of each beam, in newtons. It changes
only how tall the beam is — not the catch depth and not the strain — so it can
be moved freely: 4 for a lighter close, 7 for a firmer one.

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
  the bed. The two latch beams are bridges, 18 mm long, with 0.8 mm of air
  under them. After printing, press each one sideways with a fingernail: it
  should move and spring back. If it does not, the bridge has sagged onto the
  floor of its slot and the latch will not work — more fan, slower bridges.
- **Print the test piece first.** `part="latch_test"` is one end of the case
  on its own — both halves, one latch, about ten minutes. Press them together
  and pull them apart; it should click in and take a firm pull, about a
  kilogram, to come apart. Too stiff or too easy: change `latch_f` (5.5).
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
| `latch_f` | side force of each latch beam, N (5.5). **The one to tune**: it sets how hard the case is to open and changes nothing else |
| `latch_d` | how far the latch bead engages (0.45). Deeper needs a longer beam; the file refuses a combination that overstrains it |
| `latch_E` | stiffness of the plastic, MPa (3000, PLA). Set 2000 for PETG and the beam is made taller to give the same force |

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

With `closure="snap"` the same three run again, plus three that test the
latch:

- `part="snapfit"` — **non-empty**: intersects the closed case against a base
  built *without* its latch grooves, so what survives is exactly the material
  the beads have to ride over. Measured, it is 0.45 mm deep.
- `part="latchhold"` — **non-empty**: lifts the lid 0.25 mm with the beams left
  where they are. The beads must already be biting into the base, i.e. the
  case cannot open unless the beams move.
- `part="latchroom"` — **empty**: each latch beam, pushed inward far enough for
  its bead to clear, must hit nothing. If this is not empty the latch cannot
  release however hard it is pulled.

What no check here can tell you is the force, or how much of a small feature
survives the nozzle — which is what the second version got wrong while passing
every check it had. The force is calculated from the beam and the printer has
the last word; hence the test piece.

Other parts for inspection: `left`, `right`, `closed`, `section`, `latch`
(the rim band on its own).
