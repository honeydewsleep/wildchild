# Lozenge Case — 8 tablets, no rattle

`scad/lozenge_case.scad` → `stl/lozenge_case.stl`

A fork of the [tic tac case](TICTAC_CASE.md) built around the tablets instead
of around a volume. Eight 12 mm lozenges in a 2 × 4 grid, each held still.
The hinge, the rolled exterior, the thumb divot and the hardware-free snap rim
are *included* from `tictac_case.scad` rather than copied, so a fix there lands
here as well.

![loaded](preview/lozenge_loaded.png)
![empty](preview/lozenge_flat.png)

|  | tic tac case | lozenge case |
|---|---|---|
| Closed size | 50 × 35 × 11 mm | **56 × 31 × 7.5 mm** |
| Holds | ~10 cm³ loose | 8 tablets, 12 × 4.7 mm |
| Closure | magnets or snap | snap (no hardware) |
| Hinge, divot, roll | — | identical |

It comes out 3.5 mm thinner than the tic tac case, not thicker, because the
height is exactly two floors plus one tablet.

## How it stops the rattle

Two things, and neither is a tight fit — tablets vary too much for that.

**Posts, not walls.** There is a post at every corner of every tablet's cell,
so each tablet sits in the gap between four of them with 0.2 mm to spare. The
ones around the outside of the grid merge into the case wall. Nothing
separates neighbours except those columns, so a fingertip reaches every
tablet, and pressing one edge of a tablet tips the other edge up out of the
tray.

**A leaf spring under each tablet, inside the floor.** The floor beneath each
tablet is dished out and a thin strip bridges the dish. The tablet rests on
the strip; the lid closes 0.2 mm short of the tablet's height, so it presses
every tablet into its spring. Held between spring and lid, a tablet has no
free travel in any direction — friction from the same force stops it sliding
sideways — so there is nothing to rattle.

The spring costs no height at all, which is the surprising part: it does not
sit *under* the tablet, it replaces part of the floor. The floor in that half
is 1.6 mm instead of 1.4 — 0.8 of skin, 0.4 of air, 0.4 of spring.

| | |
|---|---|
| Spring | 12 mm span × 1.8 wide × 0.4 thick, fixed both ends |
| Working deflection | 0.2 mm (the preload) |
| Strain at 0.2 mm | 0.67 % |
| Hard stop | 0.4 mm — the dish floor; 1.3 % strain there |
| Force per tablet | ≈ 0.6 N in PLA, ≈ 0.4 N in PETG (a tablet weighs ~0.01 N) |
| Load on the latch | ≈ 3–5 N in total |

All of those thicknesses are whole 0.2 mm layers on purpose.

On contouring the lid and floor to the tablet instead: it gives a lovely fit
for one exact tablet and a rattle for every other. A dome that is 0.2 mm
shallower than the pocket is loose; 0.2 mm deeper and the lid will not shut.
The spring takes up that difference, and it does not care whether the tablet
is domed, flat, bevelled or scored.

## Printing

Print **as exported** — open flat, both cavities up. No supports.

- 0.2 mm layers. The spring is exactly two layers, so other layer heights
  change its stiffness: at 0.16 it comes out 0.32 or 0.48.
- The eight strips are **bridges**, 12 mm long, one layer of air under them.
  They are the only part of this print that depends on bridging quality.
  A slightly saggy underside is fine — there is 0.4 mm below — but if your
  printer strings bridges badly, slow the bridge speed and turn the fan up.
- **PETG is the better material here.** PLA creeps under a load it holds for
  weeks, so the springs will gradually relax toward wherever the tablets hold
  them. They still take up the slack; they just press less.
- Work the hinge loose with a fingernail before the first full close.

## Fitting it to a different tablet

Everything at the top of `scad/lozenge_case.scad` is a tablet dimension, and
the case redraws itself around them:

| | |
|---|---|
| `tab_d`, `tab_h` | diameter and height at the highest point (12, 4.7) |
| `tab_cols`, `tab_rows` | the grid (2 × 4) |
| `tab_gap` | space between neighbours (0.5) — also sets how fat the posts are |
| `tab_clr` | tablet-to-post clearance (0.20) |
| `tab_preload` | how hard the lid presses (0.20). Raise it if tablets run thin |
| `strip_w`, `strip_t` | spring width and thickness |

If the lid is hard to shut with all eight in, drop `tab_preload` to 0.15 or
narrow `strip_w`. If a tablet still ticks, it is thinner than 4.7 − 0.2: raise
`tab_preload`.

## Checks

`./render.sh check` runs these alongside the others:

- `collide`, `shut` — **empty**; `engage`, `snapfit` — **non-empty**. The same
  four hinge and latch checks as the tic tac case.
- `tabclear` — **empty**. With the lid shut and every tablet pressed
  `tab_preload` into its spring, a tablet may touch nothing else: not a post,
  not the wall, not the snap tongue. Run with `loz_strips=false`.
- `tabhold` — **non-empty**. The same tablets resting on undeflected springs
  must stand proud of the lid. If this comes up empty nothing is holding them.

`tools/print_check.py stl/lozenge_case.stl` slices the model and reports what
each layer is standing on. It should list ten bridges — the eight springs and
two in the hinge — and nothing floating or thin.

## Not verified

Nobody has printed this. The geometry is checked; the spring rate and the
latch force are calculated, not measured, and they are the two numbers a real
printer will have an opinion about.
