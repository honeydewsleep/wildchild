// ---------------------------------------------------------------------------
// Sealed tic tac case — a fork of tictac_case.scad with a gasket
//
// Same outside, same hinge, same thumb divot, same closures.  What it adds is
// one continuous seal between the halves, so that what is inside cannot be
// smelled from outside:
//
//   * a groove in the base, all the way round INCLUDING the hinge side, for a
//     soft 2 mm cord (or silicone moulded in place);
//   * a narrow rib on the lid that beds 0.5 mm into it.
//
// The seal lies on the parting plane, which is also the plane the hinge axis
// is in.  That is deliberate: it is the only place where the lid arrives
// square-on all the way round.  Anything deeper would be swept sideways by
// the lid on the hinge side as it closes.
//
// Everything else is included from tictac_case.scad, not copied.
//
//   closure = "magnet"  ->  stl/tictac_sealed.stl        (4 x Ø6x3 magnets)
//   closure = "snap"    ->  stl/tictac_sealed_snap.stl   (no hardware)
// ---------------------------------------------------------------------------

/* [Seal] */
seal_cord   = 2.0;      // gasket cord diameter
seal_pinch  = 0.1;      // groove is this much narrower than the cord, so a
                        // foam cord stays put without glue
seal_rib_w  = 0.8;      // lid rib: two extrusion lines wide
seal_rib_h  = 0.5;      // ...and how far it beds into the gasket.  The hinge
                        // pin has 0.2 of play, so the lid can ride up that
                        // much at the back; this has to be comfortably more.
seal_wall_o = 1.9;      // wall outside the groove.  The thumb divot cuts 0.99
                        // into it, which leaves 0.91.
seal_wall_i = 0.9;      // wall inside the groove
seal_spine  = 2.95;     // wall outside the groove on the hinge side: the
                        // relief cut for the hinge barrel reaches 2.15 in
seal_room   = 0.5;      // snap only: air left inboard of the rim tongue.  The
                        // tongue has to lean 0.3 inward to let its bead past,
                        // and in the plain case it has the whole cavity to do
                        // it in.  Do not close this up.
seal_sep    = 0.6;      // snap only: wall between that air and the groove
seal_slot   = 1.2;      // snap only: depth of air kept under the tongue's
                        // overhang in the lid — see tictac_case.scad for why
                        // nothing may be put under it
shelf_lip   = 0.6;      // lid shelf: vertical edge before it slopes away

include <tictac_case.scad>

// --- overrides ---------------------------------------------------------------
// An override is evaluated where the variable was FIRST assigned, i.e. near the
// top of tictac_case.scad, so these two have to be plain numbers.  The asserts
// below check they still agree with the seal dimensions.
mag_x      = 7.65;      // magnets move 2.95 inboard, to sit inside the seal:
                        // where they were, their pockets cut straight through
                        // the only place a groove can go
mag_boss_r = 3.95;

// --- derived -----------------------------------------------------------------
seal_gw  = seal_cord - seal_pinch;          // groove width
seal_gd  = seal_cord;                       // groove depth: the cord sits flush
seal_x   = snaprim ? lip_x + lip_t + seal_room + seal_sep   // groove's outer edge,
                   : seal_wall_o;                           // in from the outline
seal_xc  = seal_x + seal_gw/2;              // groove centreline
seal_rc  = corner_r - seal_xc;              // its corner radius
seal_x1  = case_wid - seal_spine - seal_gw/2;   // centreline on the hinge side
seal_car = seal_rib_w/2 + 0.45;             // half-width of what carries the rib
seal_rs  = max(seal_rc, seal_x1 - (case_wid - corner_r));   // ...and on the hinge side
seal_len = 2*((seal_x1 - seal_xc) + (case_len - 2*seal_xc))
           - (4 - PI)*(seal_rc + seal_rs);

echo(str("SEAL  groove ", seal_gw, " x ", seal_gd, " mm, centreline ", seal_xc,
         " mm in, gasket length ", round(seal_len), " mm"));

assert(seal_rc - seal_gw/2 - seal_wall_i > 1.5, "seal corners too tight for the cord");
assert(seal_wall_o - scoop_deep > 0.6, "thumb divot leaves too little wall outside the groove");
assert(!magnets || mag_x - mag_dia/2 >= seal_x + seal_gw + 0.65,
       "magnet pocket too close to the gasket groove: raise mag_x");
assert(!magnets || abs(mag_boss_r - (mag_dia/2 + 0.8)) < 0.01, "mag_boss_r should be mag_dia/2 + 0.8");
assert(case_wid - seal_spine - (barrel_r + body_clr - half_gap/2) <= case_wid - seal_spine
       && seal_spine >= barrel_r + body_clr - half_gap/2 + 0.75,
       "hinge relief breaks into the gasket groove: raise seal_spine");
assert(seal_gd + 0.6 < half_h - floor_pin, "gasket groove is deeper than the base wall is tall");
assert(seal_rib_h >= 0.4, "rib too low to stay in the gasket when the hinge takes up its play");

// The seal line grown by g: a rounded rectangle, further in on the hinge side.
// The two hinge-side corners start turning where the case outline does
// (seal_rs), not later: otherwise the seal runs straight on while the outline
// curves in under it, and the wall between them thins to nothing.
module seal_plan(g = 0)
    hull() {
        for (y = [seal_xc + seal_rc, case_len - seal_xc - seal_rc])
            translate([seal_xc + seal_rc, y]) circle(r = seal_rc + g, $fn = 120);
        for (y = [seal_xc + seal_rs, case_len - seal_xc - seal_rs])
            translate([seal_x1 - seal_rs, y]) circle(r = seal_rs + g, $fn = 120);
        // $fn is not 96: the case outline uses 96, and facets that line up
        // with its rim leave zero-thickness scraps in the export
    }

module seal_ring(a, b)          // the band between the seal line grown by a and by b
    difference() { seal_plan(a); seal_plan(b); }

// the cavity outline, taken from just inside the wall so that what is added
// overlaps it and fills the rim chamfer rather than sealing a void behind it
module seal_wall_line() offset(r = -(wall - rim_cham - 0.55)) plan();

// base: the wall carried inward, full height, to hold the groove
// (It stops 2 microns short of the rim.  Flush, its top lies in the same plane
// as the rim's own and the export picks up zero-thickness scraps there.)
module seal_base_fill()
    translate([0, 0, floor_pin - 0.01]) linear_extrude(half_h - floor_pin + 0.01 - 0.002)
        difference() { seal_wall_line(); seal_plan(-(seal_gw/2 + seal_wall_i)); }

module seal_groove()
    translate([0, 0, half_h - seal_gd]) linear_extrude(seal_gd + 1)
        seal_ring(seal_gw/2, -seal_gw/2);

// base, snap only: the air the tongue leans into
module seal_tongue_room()
    translate([0, 0, half_h - lip_h - lip_clr]) linear_extrude(lip_h + lip_clr + 1)
        intersection() {
            difference() {
                offset(r = -(lip_x + lip_t - 0.05)) plan();
                offset(r = -(lip_x + lip_t + seal_room)) plan();
            }
            lip_zone(lip_clr);
        }

// lid: a shelf under the rib.  Vertical for shelf_lip, then falling away at
// 45 deg so it prints without support and costs as little room as possible.
// With the snap rim, the top seal_slot of it stands clear of the outer wall
// wherever there is a tongue: the tongue must have air under its overhang.
module seal_lid_shelf() {
    dz = 0.2;
    n  = floor((half_h - floor_barrel)/dz);
    for (i = [0 : n-1]) {
        d    = (i + 0.5)*dz;                        // depth below the rim
        grow = max(0, d - shelf_lip);
        translate([0, 0, half_h - (i + 1)*dz]) linear_extrude(dz + 0.002)
            difference() {
                seal_wall_line();
                seal_plan(-seal_car + grow);
                if (snaprim && d < seal_slot)
                    difference() { lip_zone(1); seal_plan(seal_car); }
            }
    }
}

module seal_rib() {
    c = 0.15;                                       // softened tip
    translate([0, 0, half_h - 0.01]) linear_extrude(seal_rib_h - c + 0.01)
        seal_ring(seal_rib_w/2, -seal_rib_w/2);
    translate([0, 0, half_h + seal_rib_h - c]) linear_extrude(c)
        seal_ring(seal_rib_w/2 - c, -(seal_rib_w/2 - c));
}

module tray_add(kind) {
    if (kind == "pin")    seal_base_fill();
    if (kind == "barrel") { seal_lid_shelf(); seal_rib(); }
}
module tray_cut(kind) {
    if (kind == "pin") { seal_groove(); if (snaprim) seal_tongue_room(); }
}

// --- a stand-in gasket, for pictures and for the checks ----------------------
module seal_cord_solid(r = seal_cord/2)
    translate([0, 0, half_h - seal_gd + seal_cord/2])
        minkowski() {
            linear_extrude(0.001) seal_ring(0.001, -0.001);
            sphere(r = r, $fn = 16);
        }
module in_base() translate([2*hinge_ax, 0, 0]) mirror([1, 0, 0]) children();

if (part == "gasketed") { case_flat(); color("crimson") in_base() seal_cord_solid(); }

// fit check: must render NON-EMPTY.  With a cord in the groove and the lid
// shut, the rib has to be pressing into it.
if (part == "sealfit")
    intersection() { in_base() seal_cord_solid(); fold_shut() tray("barrel"); }

// fit checks for the groove itself.  Each lays a thin band along the seal line
// and takes the base away from it; whatever is left is a place the band found
// no plastic.  ALL FOUR MUST RENDER EMPTY — except sealopen, which asks the
// opposite question and intersects instead.
//   sealopen  — a band lying in the groove: nothing may block it
//   sealfloor — a band just under the groove's floor
//   sealouter — a band in the wall outside the groove, at mid depth
//   sealinner — a band in the wall inside it, at mid depth
// A magnet pocket, the thumb divot, the hinge relief or the snap recess
// breaking into the groove shows up in one of the last three as a gap, and a
// gap is a leak.  (sealouter is what caught the snap version's tongue recess
// coming within 0.3 mm of the groove at the hinge-side corners.)
probe_w = 0.3;
module probe(off, z0, h)
    in_base() translate([0, 0, z0]) linear_extrude(h)
        seal_ring(off + probe_w/2, off - probe_w/2);
module base_placed() translate([2*hinge_ax, 0, 0]) mirror([1, 0, 0]) tray("pin");

if (part == "sealopen")
    intersection() { base_placed(); probe(0, half_h - seal_gd + 0.1, seal_gd - 0.1); }
if (part == "sealfloor")
    difference() { probe(0, half_h - seal_gd - 0.4, 0.3); base_placed(); }
if (part == "sealouter")
    difference() { probe(seal_gw/2 + 0.3, half_h - seal_gd/2 - 0.15, 0.3); base_placed(); }
if (part == "sealinner")
    difference() { probe(-(seal_gw/2 + 0.3), half_h - seal_gd/2 - 0.15, 0.3); base_placed(); }
// ...and the same question of the lid's rib: must render EMPTY
if (part == "sealrib")
    difference() {
        translate([0, 0, half_h + 0.05]) linear_extrude(seal_rib_h - 0.25)
            seal_ring(probe_w/2, -probe_w/2);
        tray("barrel");
    }

// the space inside the closed case, for measuring what it holds
if (part == "inside")
    difference() {
        translate([2*hinge_ax, 0, 0]) mirror([1, 0, 0]) closed_solid();
        case_closed();
        in_base() seal_cord_solid(seal_cord/2 + 0.3);      // plug the groove
    }
