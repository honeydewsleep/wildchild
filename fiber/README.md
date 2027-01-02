# Fiber metering / pre-opening wand

Hand-held attachment for the 4" suction hose of a pillow blower. It meters
how much siliconized microfiber reaches the fan at once and pre-opens the
bale layers, so the fan blades can finish the job without a carding pass.

Modular stack, every joint is the same screw thread (same 45° profile and
0.30 clearance as the test-printed lamp base thread):

    funnel  ->  stage (one or more, any order)  ->  base (handle + hose cuff)

| File | What it is |
|---|---|
| `stl/cuff_test.stl` | Hose cuff only. Print first to check the hose fit. |
| `stl/funnel.stl` | Bell mouth. Prints mouth-down. |
| `stl/base.stl` | Handle rail (5 mm wall), reducer, 4" hose cuff. |
| `stl/base_5in.stl`, `stl/cuff_test_5in.stl` | Same base and cuff test for a 5" hose (`-D hose_id=127`): cuff OD 126.6 tapering to 125.0. |
| `stl/top_handle.stl` | Top carry handle (leaf-blower style). Prints lying on its side. Slides onto the base rail, locked by two M5x30 bolts + nuts. |
| `stl/wand_4in.stl`, `stl/wand_5in.stl` | ONE-PIECE wand (no threads): Ø90 mouth, six bleed slots, three bar layers (6 + 6 + 12 full-span spokes, clocked 15°), handle rail and hose cuff. 236 / 226 mm tall, prints mouth-down. |
| `stl/wand_*_2layer.stl` | One-piece wand, two layers of six spokes 59 mm apart (`-D w_layers=2`). Made after the three-layer wand clogged in testing. |
| `stl/wand_*_open.stl` | Same with four spokes per layer and four wider slots (`-D w_layers=2 -D w_n=4`). |
| `stl/wand_*_basket.stl` | One-piece wand with NO bars across the bore (`-D w_basket=true`): 24 free-tipped fingers form a slotted cone with a Ø22 centre opening. Built after bars meeting at the centre packed with fiber; aims to strip a clump from the outside in. Untested. |
| `stl/handle_hd.stl` | Heavy-duty handle for the one-piece wand only: 8 mm deep dovetail, four M5x35 bolts (two through the rail, one at each end). Prints on its side. |
| `stl/head.stl` | Funnel + stage in one, use INSTEAD of funnel + stage: Ø110 mouth, six bleed slots, two layers of six full-span spokes + twelve wall fingers. 152 mm tall. |
| `stl/handle_{loop,saw,hook}_{wand,base}.stl` | Ergonomic handles with finger grooves and rounded edges: closed loop, raked saw grip with knuckle guard, open hook. `_wand` fits the one-piece wand rail (4 x M5x35), `_base` the threaded base rail (2 x M5x30). All slide on from the hose end. |
| `stl/head_basket.stl` | Screw-on head with the finger basket (Ø90 mouth, six slots, 24 free-tipped fingers, Ø22 centre opening). For the threaded base; use INSTEAD of funnel + stage or `head`. 146 mm tall. |
| `stl/stage_bars_45.stl`, `_32`, `_22` | Graduated stages to STACK, coarse to fine: one layer of parallel tent bars each (2, 3, 4 bars; 45, 32, 22 mm gaps), turned 0/90/45° so they cross when screwed together. Made after every design that converged on the centre packed with fiber. Each adds 88 mm. |
| `stl/stage_basket_wide.stl` | Plain stage with 12 free-tipped fingers and a Ø45 centre opening (gaps 19-32 mm). A much more open version of the finger basket, for comparing against the bar stages. Adds 64 mm. |
| `stl/stage_fingers.stl` | A: two crosses of full-span spokes meeting on the axis + short wall fingers. Largest straight-through hole Ø16. |
| `stl/stage_grid.stl` | B: two layers of wall-to-wall tent bars, 26 mm pitch. Largest hole Ø21. |
| `stl/stage_grid_fine.stl` | B-fine: same, 18 mm pitch. Largest hole Ø13. |
| `stl/stage_baffle.stl` | C: three 45° comb-edged shelves in a spiral, teeth cross the axis. |
| `stl/stage_cyclone.stl` | D: tangential air slots, then six full-span spokes + six wall fingers. |

No stage has an open centre: 0.9 denier fiber under this suction slides
straight through any central gap (user's shop experience), so every main
bar spans the bore.

All parts print as exported (upstream end on the bed), no supports.
Everything is parametric in `scad/fiber_opener.scad` (`hose_id`, finger
lengths, shelf coverage, slot count/width, ...). `scad/preview.scad`
renders the half-section images in `preview/` from the STLs.

    openscad -o stl/stage_fingers.stl -D 'part="stage_fingers"' scad/fiber_opener.scad
    python3 ../scripts/stl2bin.py stl/*.stl
