# Sealed tic tac case

`scad/tictac_sealed.scad` → `stl/tictac_sealed.stl` (magnets),
`stl/tictac_sealed_snap.stl` (no hardware)

The [tic tac case](TICTAC_CASE.md) with a gasket, so that what is inside cannot
be smelled from outside. Same 50 × 35 × 11 mm outside, same hinge, same thumb
divot, same two closures — all included from `tictac_case.scad`, not copied.

![gasketed](preview/tictac_sealed.png)
![sections](preview/tictac_sealed_section.png)

**Neither version has been printed, and nothing here has been smelled.** The
geometry is checked; whether it is odor-tight is a prediction until you test
it (see [Testing](#testing)).

## What was leaking

- **The rim.** The halves met plastic on plastic, and a printed top surface is
  never flat enough to seal.
- **The hinge side.** The rim is 0.9 mm wide there, and the snap version's
  interlocking tongue stops 7 mm short of it.
- **The walls**, a little: layer lines and seams leave pinholes.

## What it adds

A groove in the base, all the way round **including the hinge side**, for a
soft 2 mm cord; and on the lid a rib 0.8 mm wide that beds 0.5 mm into it.

The seal lies on the parting plane, which is the plane the hinge axis is in.
That is the one place where the lid arrives square-on along its whole length;
a seal any deeper would be dragged sideways on the hinge side as the lid
closes.

| | plain, magnet | **sealed, magnet** | plain, snap | **sealed, snap** |
|---|---|---|---|---|
| Interior | 9.9 cm³ | **8.3 cm³** (−16 %) | 10.7 cm³ | **7.8 cm³** (−27 %) |
| Gasket length | — | 135 mm | — | 125 mm |
| Groove centreline, in from the edge | — | 2.85 mm | — | 4.95 mm |

What it costs, besides room:

- **The magnets move 2.95 mm inboard**, to sit inside the seal. Where they
  were, their pockets cut through the only place a groove can go. Same Ø6 × 3
  magnets, same pockets. They are 10 % closer to the hinge, so the pull at the
  thumb is about 10 % less.
- **The snap version loses more room** because its seal has to go inside the
  rim tongue, and the tongue needs air inboard of it to lean into. The snap
  rim itself is untouched: sliced, it matches the plain snap case exactly
  within 3 mm of the edge.

## Which gasket

The closure is the limit. Two pairs of Ø6 × 3 magnets pull with roughly 10 N
in all (my estimate, not measured), and the snap rim can take no steady push
at all — that is what sank the lozenge case. So the gasket has to seal with
almost no force. A solid O-ring cord will not do: squeezing 135 mm of it takes
ten times what the magnets have.

| | soft foam cord | silicone moulded in place |
|---|---|---|
| What | 2 mm silicone *sponge* (foam) cord | two-part platinum silicone, or 100 % silicone sealant |
| Push-back on the closure | ≈ 5 N (estimate) | none |
| Use with | magnets | magnets or **snap** |
| Seals print roughness | fairly well | completely — it is cast against it |
| Reversible | yes, it pulls out | no |

**Magnet version: start with the foam cord.** It is clean and you can take it
out. If the lid no longer pulls fully shut, the cord is too firm — mould it
instead.

**Snap version: mould it.** A cord pushing back would work against the snap.

### Fitting a foam cord

1. Cut it about 2 mm over length. Press it into the groove starting on a
   straight run away from the hinge; the groove is 0.1 mm narrower than the
   cord so it stays put.
2. Butt the two ends together square, with no gap. A touch of silicone on the
   joint.

### Moulding silicone in place

I have not done this on this case; it is the standard way to make a gasket
against a rough surface.

1. Fit the magnets first and work the hinge free.
2. **Release.** Wipe a thin film of petroleum jelly over the lid's rib and the
   lid's rim. Miss this and the case is glued shut.
3. Fill the groove to about **0.4 mm below the rim**, not flush: the rib
   displaces the rest.
4. Close the case and leave it closed. Two-part silicone sets in the time on
   its label, shut or not. One-part sealant cures from exposed surfaces
   inward and a closed lid starves it of air — allow several days.
5. Open, trim any flash, wash off the jelly, and leave it open until the smell
   of the cure has gone.

Use a food-safe silicone. The mints do not sit on the gasket, but they share
the air with it.

## Printing

Print **as exported**, open and flat, no supports, 0.2 mm layers.

For the **magnet** version, print it dense:

- PETG rather than PLA — it bonds between layers better.
- 4 or more wall lines. Every wall in this case is then solid.
- 3–5 % extra flow, and the seam placed on the hinge side.

For the **snap** version, **use exactly the settings of the snap print that
worked.** The snap depends on how the tongue's first layer lands on the rim
([why](TICTAC_CASE.md#how-the-snap-one-works)), and extra flow or a different
layer height will change it. If its walls weep, coat the *outside*.

## Testing

Put a drop of peppermint oil on a scrap of cotton, close it in the case, and
leave the case in a clean sealed jar overnight. Open the jar and smell the
jar, not the case.

## Parameters

| | |
|---|---|
| `closure` | `"magnet"` or `"snap"` |
| `seal_cord` | cord diameter (2.0). Sets the groove: 0.1 narrower, and as deep as the cord |
| `seal_rib_h` | how far the rib beds in (0.5). The hinge has 0.2 mm of play, so not much less |
| `seal_room` | snap only: air left inboard of the tongue (0.5). Do not close it up |
| `mag_y` | where the magnet pairs sit. `[12.5, 25, 37.5]` adds a third pair, for half as much pull again; it builds and passes the checks, but the snap of the lid will feel different |

## Checks

`./render.sh check` runs these on both versions, alongside the tic tac case's
own (`collide`, `shut`, `engage`, and `snapfit` for the snap version):

| check | must be | asks |
|---|---|---|
| `sealopen` | empty | is the groove clear all the way round |
| `sealfloor` | empty | is there floor under all of it |
| `sealouter` | empty | is the wall outside it whole |
| `sealinner` | empty | is the wall inside it whole |
| `sealrib` | empty | is the lid's rib one unbroken loop |
| `sealfit` | non-empty | with a cord in, is the rib pressing on it |

The middle four lay a thin band along the seal line and subtract the part;
anything left over is a gap, and a gap is a leak. `sealouter` earned its keep
on the first build: on the snap version the tongue's recess came within 0.3 mm
of the groove at the two hinge-side corners.

All 19 pass (9 per version, plus `snapfit`). `tools/fold_check.py` gives the same 0.044 mm as the plain case,
so the rib clears the base through the whole swing.

What no check here can tell you is whether it holds a smell.
