# Lozenge Case — 8 tablets, no rattle

`scad/lozenge_case.scad` → `stl/lozenge_case_flush.stl` (hinge hidden in the
spine) and `stl/lozenge_case.stl` (the original's barrel hinge)

A fork of the [tic tac case](TICTAC_CASE.md) built around the tablets instead
of around a volume. Eight 12 mm lozenges in a 2 × 4 grid, each held still.
The hinge, the rolled exterior, the thumb divot and the hardware-free snap rim
are *included* from `tictac_case.scad` rather than copied, so a fix there lands
here as well.

![loaded](preview/lozenge_loaded.png)
![empty](preview/lozenge_flat.png)

|  | tic tac case | lozenge, barrel hinge | lozenge, flush hinge |
|---|---|---|---|
| Body | 50 × 35 × 11 mm | 56 × 31 × 8.0 mm | 56 × 34.8 × 8.0 mm |
| Width over the hinge | 37.4 | 33.4 | **34.8** — nothing protrudes |
| Holds | ~10 cm³ loose | 8 tablets, 12 × 4.7 mm | same |
| Closure | magnets or snap rim | snap rim (no hardware) | same |
| Divot, roll | — | identical | identical |

It comes out 3 mm thinner than the tic tac case, not thicker, because the
height is exactly two floors plus one tablet.

## How it stops the rattle

Two things, and neither is a tight fit — tablets vary too much for that.

**Posts, not walls.** There is a post at every corner of every tablet's cell,
so each tablet sits in the gap between four of them with 0.2 mm to spare. The
ones around the outside of the grid merge into the case wall. Nothing
separates neighbours except those columns, so a fingertip reaches every
tablet, and pressing one edge of a tablet tips the other edge up out of the
tray.

**A leaf spring under each row, inside the floor.** The floor beneath each
tablet is dished out, the two dishes of a row are joined by a slot, and one
thin strip bridges the lot from wall to wall. Each tablet sits on a small
raised button on that strip. The lid closes 0.5 mm short of where the tablets
would rest, so it presses every one into the spring. Held between spring and
lid, a tablet has no free travel in any direction — friction from the same
force stops it sliding sideways — so there is nothing to rattle.

The spring still costs almost nothing in height, because it replaces part of
the floor rather than sitting under the tablet. That floor is 2.2 mm — 0.8 of
skin, 1.0 of air, 0.4 of spring — and the case is 8.0 mm thick.

| | |
|---|---|
| Spring | 24.5 mm span × 3.0 wide × 0.4 thick, fixed both ends, two tablets on it |
| Working deflection | 0.5 mm (the preload) |
| Force per tablet | ≈ 0.5 N from bending, more once the strip is also in tension |
| Strain at 0.5 mm | 1.0 % |
| Hard stop | 1.0 mm — the dish floor |
| Load on the snap rim | ≈ 4–7 N in total, pushing the lid open the whole time it is shut |

All of those thicknesses are whole 0.2 mm layers on purpose.

**Why the first version still rattled.** It had one 12 mm strip per tablet and
0.2 mm of preload. A bridge that short can only move 0.2–0.3 mm before the
plastic is overstrained, so 0.2 was all it could be given — and a bridge sags
about that much when it is printed, while a tablet can easily be that much
thin. Between them they used the whole preload up and left the tablet sitting
free. Doubling the span lets the same strip travel three times as far, the
button means the tablet meets the spring where it is meant to even if the
bridge has sagged, and the wider strip makes it stronger as well.

On contouring the lid and floor to the tablet instead: it gives a lovely fit
for one exact tablet and a rattle for every other. A dome that is 0.2 mm
shallower than the pocket is loose; 0.2 mm deeper and the lid will not shut.
The spring takes up that difference, and it does not care whether the tablet
is domed, flat, bevelled or scored.

## The flush hinge

![flush, closed](preview/lozenge_flush_closed.png)
![flush, loaded](preview/lozenge_flush_loaded.png)

`loz_hinge = "flush"` moves the pivot 2.3 mm *inside* the spine face and cuts
the spine into five interleaved fingers — three on the base, two on the lid —
each the full height of the closed case, with the pin running through them
inside the wall. Closed, the spine keeps its taper and nothing stands proud.

It cannot be made seamless, and the reason is geometry rather than effort:
anything on the lid that lies outboard of the pivot swings down through the
same space on the base as the case opens. So at any point along the spine only
one half may own the material near the pivot. A finger is "everything within
4.2 mm of the pivot, over this stretch", and the other half is cleared to
4.4 mm over the same stretch. What that leaves visible:

- vertical seams down the spine, 0.3 mm wide, where fingers meet;
- two rectangles on each flat face near the spine, where a finger's skin
  meets the other half's. Those lines are about 0.5 mm wide, not hairlines,
  because the cut meets the flat face at a shallow angle.

What it costs:

- **Width.** The lid's fingers sweep a 4.2 mm circle through the tray as they
  turn, so the tablets stand 3.7 mm further off the spine. The body is
  34.8 mm against 31.0 — but the barrel version is 33.4 over its hinge, so
  the real difference in the pocket is 1.4 mm.
- **How the lid is attached.** Each lid finger joins the lid through the lid's
  own 1.4 mm skin over 10 mm of length. That is plenty for opening and
  closing; it is not the place to lever the case open past flat.

What it gains besides looks: the pivot being inside means the two rims never
pinch as they pass. The swing check reads a flat 0.2 mm all the way round,
where the barrel hinge drops to 0.044 mm at the rim corners. And it prints
more cleanly — the barrel hinge's round underside hangs in air for a layer or
two; these fingers are solid from the bed up.

The fingers are solid, not shells. The space inside that circle can hold
nothing anyway, and a solid finger has no roof to bridge.

## Printing

Print **as exported** — open flat, both cavities up. No supports.

- 0.2 mm layers. The spring is exactly two layers, so other layer heights
  change its stiffness: at 0.16 it comes out 0.32 or 0.48.
- The four spring strips are **bridges**, 24.5 mm long. They are the part of
  this print that depends on bridging quality. A slightly saggy underside is
  fine — there is a millimetre below them — but if your printer strings
  bridges badly, slow the bridge speed and turn the fan up.
- The snap tongue's first layer is mostly over air and will look rough
  underneath. That is meant, and it is why the layer height matters: see
  [the tic tac notes](TICTAC_CASE.md#how-the-snap-one-works). No supports.
- **PETG is the better material here.** PLA creeps under a load it holds for
  weeks, so the springs will gradually relax toward wherever the tablets hold
  them. They still take up the slack; they just press less. The snap rim
  carries the springs' push the whole time the case is shut.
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
| `tab_preload` | how far the lid presses each tablet into its spring (0.50). It also sets the case height, and the file insists the parting plane stays on the 0.2 mm layer grid |
| `strip_w`, `strip_t` | spring width and thickness. Width is the safe one to change: force goes up with it, strain does not |
| `lip_seat` | width of the ledge the snap tongue lands on (0.35, to match the tic tac case) |
| `scoop_flat` | length of the thumb nick's flat. The nick is 32 % of the case length here, 17.9 mm |
| `loz_hinge` | `"barrel"` or `"flush"` |

If a tablet still ticks, widen `strip_w` first. If the lid will not stay shut
with all eight in, narrow it: the snap rim has to hold whatever the springs
push with.

## Opening it, and keeping it shut

The thumb nick is 17.9 mm long here against 14.3 mm on the tic tac case — the
same share of the length, a little more.

The snap rim is the tic tac case's: same tongue, same bead, same clearance,
with nothing under the tongue. Why that matters, and the three versions that
got it wrong, are in the
[tic tac notes](TICTAC_CASE.md#how-the-snap-one-works).

**The tic tac case is a restoration; this one is a port.** That exact rim has
been printed on the tic tac case and snapped correctly. It has never been
printed on this case without the footing that ruined it. Three things differ
here and any of them could move the feel:

- The short ends are 12.5 mm straight, not 17, so the bead across each is
  10.5 mm long, not 15.
- The tongue is 1.4 mm tall, not 1.6, because the tray is shallower.
- The springs push the lid open with 4–7 N all the time. The tic tac case has
  nothing pushing on its lid.

The rim is drawn so that the tongue's first layer lands on the same 0.35 mm
of ledge as the tic tac case's does (`lip_seat`), which is the thing I believe
the snap depends on most. Print the tic tac case first: if that one is right
again, the explanation holds and this one is worth printing.

## Checks

`./render.sh check` runs these alongside the others:

- `collide`, `shut` — **empty**; `engage`, `snapfit` — **non-empty**. The
  same four hinge and rim checks as the tic tac case.
- `tabclear` — **empty**. With the lid shut and every tablet pressed
  `tab_preload` into its spring, a tablet may touch nothing else: not a post,
  not the wall, not the snap tongue. Run with `loz_strips=false`.
- `tabhold` — **non-empty**. The same tablets resting on undeflected springs
  must stand proud of the lid. If this comes up empty nothing is holding them.
- `tabsweep` (flush hinge) — **empty**. A tablet standing in the open tray must
  be outside the circle the lid's fingers turn in.

`tools/print_check.py <stl>` slices the model and reports what each layer is
standing on. The flush case should list eight bridges — four springs, the pin
crossing each lid finger and the bore roof over it — and one "problem": the
snap tongue's first layer, 35 % supported, which is meant. The barrel case
adds the round underside of its hinge barrel.

`tools/fold_check.py stl/lozenge_case_flush.stl 4.0` walks the lid through
its swing: 0.199 mm at every station.

## Not verified

Three versions of this case have been printed and none closed properly: the
first could not be opened, the next two would not stay shut. This one has not
been printed. Its snap rim is copied from the one version of the tic tac case
that worked, and whether it carries over to this case is a prediction — see
above.

The springs at 0.5 mm of preload have not been printed either.

The flush hinge adds another unknown. It has more print-in-place surface than the
barrel hinge — four 0.3 mm gaps between fingers, each the full 8.0 mm tall —
and whether those come off the bed free or fused is down to the printer. If
they fuse, raise `flush_yg` to 0.4; if the lid feels loose side to side, drop
it to 0.25.
