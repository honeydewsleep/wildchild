// ---------------------------------------------------------------------------
// Lozenge case — a fork of tictac_case.scad built around the tablets
//
// Holds 8 round lozenges (12 mm x 4.7 mm) in a 2 x 4 grid and does not rattle.
// Same hinge, same rolled exterior, same thumb divot, same hardware-free snap
// rim — all of that is included from tictac_case.scad, not copied, so a fix
// there lands here too.  What this file adds is the inside:
//
//   * a lattice of posts.  Each tablet sits in the gap between four of them,
//     so the "walls" between tablets are just columns and a fingertip can get
//     at every one.
//   * a leaf spring under each tablet.  The floor is dished out beneath it and
//     a thin strip bridges the dish; the tablet rests on the strip and the lid
//     presses it 0.2 mm into it.  Nothing is loose, so nothing rattles, and
//     the spring adds no height at all — it lives inside the floor.
//
// Everything is driven by the tablet size.  Change tab_d / tab_h / the grid
// and the case redraws itself around them.
//
//   ./render.sh stl     -> stl/lozenge_case.stl
// ---------------------------------------------------------------------------

/* [Tablets] */
tab_d       = 12.0;     // diameter
tab_h       =  4.7;     // height at the highest point
tab_cols    = 2;        // across the width
tab_rows    = 4;        // along the length
tab_gap     =  0.5;     // between neighbouring tablets
tab_clr     =  0.20;    // tablet <-> post, radial
tab_preload =  0.60;    // how far the lid presses each tablet into its spring.
                        // The first version used 0.20, which a sagging bridge
                        // and a slightly thin tablet between them used up.

/* [Leaf spring] — all multiples of a 0.2 mm layer
   One strip per ROW, running under both tablets from wall to wall, not one per
   tablet.  A 12 mm strip can only move 0.2-0.3 mm before the plastic is
   overstrained; at 24.5 mm the same strip takes three times the travel. */
strip_t     =  0.4;     // spring thickness (two layers)
strip_w     =  3.0;     // spring width
strip_room  =  1.0;     // air under the spring: its travel, and its hard stop
loz_pad     =  0.2;     // a raised button under each tablet, so the tablet
                        // meets the spring there and nowhere else — and so a
                        // bridge that sags a little still reaches it
loz_skin    =  0.8;     // floor left under the dish
loz_strips  = true;     // false = dishes only (used by the fit check)

/* [Hinge] */
loz_hinge   = "barrel"; // "barrel" = the original's, 2.4 mm proud of the spine
                        // "flush"  = hidden inside the spine; see tictac_case.scad

// --- derived, and they have to be worked out BEFORE the include: an override
// is evaluated where the variable was first assigned, i.e. at the top of
// tictac_case.scad, so it can only use names that already exist by then.
loz_keep   = 3.05;                              // rim zone: lip_x + lip_t + lip_clr
loz_edge   = loz_keep + tab_clr + tab_d/2;      // tablet centre, in from the outline
loz_pitch  = tab_d + tab_gap;
loz_len    = 2*loz_edge + (tab_rows - 1)*loz_pitch;
loz_floor  = loz_skin + strip_room + strip_t;   // the floor that holds the springs
loz_lid    = 1.40;                              // the plain floor of the other half
loz_half_h = (loz_floor + loz_lid + tab_h + loz_pad - tab_preload) / 2;
loz_post_r = loz_pitch/sqrt(2) - tab_d/2 - tab_clr;
loz_er     = 7.107 * loz_half_h / 7.6;          // the original's roll, scaled to
loz_et     = 5.42  * loz_half_h / 7.6;          // this height like everything else
// A flush hinge sweeps a cylinder of the tray clear, so on the spine side the
// tablets stand off further.  These repeat flush_d / flush_gap / flush_rho
// from the include, for the reason given above; an assert checks they agree.
loz_fd     = 2.30;
loz_fgap   = 0.20;
loz_rho    = sqrt(pow(loz_fd - (loz_er - sqrt(loz_er*loz_er - loz_et*loz_et)), 2)
                  + loz_half_h*loz_half_h) + 0.10;
loz_spine  = (loz_hinge == "flush") ? loz_fd + loz_rho + loz_fgap + 0.10 : loz_keep;
loz_wid    = loz_edge + (tab_cols - 1)*loz_pitch + tab_d/2 + tab_clr + loz_spine;

include <tictac_case.scad>

// --- overrides ---------------------------------------------------------------
closure      = "snap";          // magnet bosses would land in the pockets
case_wid     = loz_wid;         // 31.0, or 34.35 with the flush hinge
case_len     = loz_len;         // 56.0
half_h       = loz_half_h;      // 3.75 -> 7.5 mm closed
corner_r     = loz_edge;        // corner arcs concentric with the corner tablets
floor_pin    = loz_floor;       // the pin half is the tray the tablets sit in
floor_barrel = loz_lid;
edge_r       = loz_er;
edge_tan     = loz_et;
hinge        = loz_hinge;
flush_d      = loz_fd;
flush_gap    = loz_fgap;
lip_hinge_keepout = (loz_hinge == "flush") ? 7.4 : 7.0;
// The latch.  This tray is only 1.75 deep, so everything about the bead is a
// little smaller than on the tic tac case; the beam is thicker to make up the
// force, because here the springs are pushing the lid open all the time.
lip_h        = 1.38;            // tongue height: as tall as the tray allows
latch_d      = 0.40;
latch_t      = 0.90;
latch_f      = 6.5;
latch_z0     = 0.20;
latch_flat   = 0.05;
latch_air    = 0.70;
latch_x      = loz_edge + loz_pitch/2;  // centred between the two columns, so
                                        // the beam bows into the gap between
                                        // tablets and not into a tablet
latch_guard  = false;           // the tablets cannot wander behind the beam
// A longer nick for a longer, slimmer case: 32 % of the length, against the
// 14.3 mm (29 %) it is on the 50 mm tic tac case.
scoop_flat   = 0.32*loz_len - 4.24;

assert(abs(loz_keep - (lip_x + lip_t + lip_clr)) < 0.001,
       "loz_keep must equal lip_x + lip_t + lip_clr");
assert(loz_hinge != "flush" || abs(flush_rho - loz_rho) < 0.01,
       "loz_rho has drifted from flush_rho");
assert(loz_post_r >= 1.2, "tab_gap too small: the posts would be too thin to print");
assert(strip_room >= tab_preload + 0.3, "spring would bottom out on a tall tablet");

function tab_xy() = [ for (i = [0 : tab_cols-1], j = [0 : tab_rows-1])
                        [loz_edge + i*loz_pitch, loz_edge + j*loz_pitch] ];

// the lattice of posts: one at every corner of every tablet's cell.  Those on
// the outside of the grid land half in the wall and are trimmed to the cavity.
module loz_posts()
    intersection() {
        for (i = [0 : tab_cols], j = [0 : tab_rows])
            translate([loz_edge + (i - 0.5)*loz_pitch,
                       loz_edge + (j - 0.5)*loz_pitch, loz_floor - 0.01])
                cylinder(r = loz_post_r, h = half_h - loz_floor + 0.01, $fn = 64);
        translate([0, 0, loz_floor - 0.02]) linear_extrude(half_h)
            offset(r = -(wall - 0.2)) plan();
    }

// the dish under each tablet, and a slot joining the dishes of a row so the
// spring has nothing under it from one side of the tray to the other
module loz_dishes() {
    for (c = tab_xy())
        translate([c[0], c[1], loz_skin])
            cylinder(d = tab_d, h = loz_floor - loz_skin + 0.01, $fn = 96);
    for (j = [0 : tab_rows-1])
        translate([loz_edge, loz_edge + j*loz_pitch - (strip_w + 1.2)/2, loz_skin])
            cube([(tab_cols - 1)*loz_pitch, strip_w + 1.2, loz_floor - loz_skin + 0.01]);
}

// ...and the strip that bridges it: a two-layer bridge the width of the tray,
// anchored in the floor at both ends, with a button where each tablet sits.
module loz_springs()
    if (loz_strips) {
        for (j = [0 : tab_rows-1])
            translate([loz_edge - tab_d/2 - 0.6, loz_edge + j*loz_pitch - strip_w/2,
                       loz_floor - strip_t])
                cube([(tab_cols - 1)*loz_pitch + tab_d + 1.2, strip_w, strip_t]);
        for (c = tab_xy())
            translate([c[0], c[1], loz_floor - 0.01])
                cylinder(d = strip_w, h = loz_pad + 0.01, $fn = 32);
    }

module tray_add(kind)  { if (kind == "pin") loz_posts(); }
module tray_cut(kind)  { if (kind == "pin") loz_dishes(); }
module tray_last(kind) { if (kind == "pin") loz_springs(); }

// --- a stand-in tablet, for pictures and for the fit check -------------------
tab_band = 1.5;                                   // guess at the straight edge
module tablet() {
    c = (tab_h - tab_band)/2;                     // dome height
    R = (pow(tab_d/2, 2) + c*c) / (2*c);          // dome radius
    intersection() {
        cylinder(d = tab_d, h = tab_h, $fn = 48);
        translate([0, 0, tab_h - R]) sphere(r = R, $fn = 72);
        translate([0, 0, R])         sphere(r = R, $fn = 72);
    }
}
// tablets where they sit in the open tray (pin half, mirrored into place),
// pushed `sink` into their springs
module tablets(sink = 0)
    translate([2*hinge_ax, 0, 0]) mirror([1, 0, 0])
        for (c = tab_xy()) translate([c[0], c[1], loz_floor + loz_pad - sink]) tablet();

if (part == "loaded") { case_flat(); color("white") tablets(); }
if (part == "loaded_section")
    difference() {
        union() { case_closed(); tablets(tab_preload); }
        translate([-10, -1, -1]) cube([2*hinge_ax + 20, loz_edge + 1, 2*half_h + 4]);
    }

// fit check: must render EMPTY.  With the lid shut and every tablet pressed
// tab_preload into its spring, a tablet may touch nothing but that spring —
// run with loz_strips=false so the springs themselves are out of the picture.
if (part == "tabclear")
    intersection() { case_closed(); tablets(tab_preload); }

// fit check (flush hinge): must render EMPTY.  The lid's fingers turn inside
// flush_rho of the pivot; a tablet standing in the open tray must be outside it.
if (part == "tabsweep")
    intersection() {
        tablets(0);
        translate([2*hinge_ax, 0, 0]) mirror([1, 0, 0])
            for (s = flush_lid) flush_cyl(flush_rho, s[0], s[1]);
    }

// fit check: must render NON-EMPTY.  The same tablets resting on their springs
// undeflected must stand proud of the lid by tab_preload, or nothing is being
// held and they are free to rattle.
// fit check: must render EMPTY.  As a latch lets go its beam bows into the
// tray; bowed as far as it ever goes, it must not reach a tablet.
if (part == "latchbow")
    intersection() { tablets(tab_preload); fold_shut() latch_bowed(latch_d + 0.10); }

if (part == "tabhold")
    intersection() { fold_shut() tray("barrel"); tablets(0); }
