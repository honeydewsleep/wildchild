// ---------------------------------------------------------------------------
// Pocket clamshell case — hollow "tic tac" version
//
// Reworked from the 6 mm-magnet clamshell (case_6mm.stl).  Kept: the print-in-
// place pin hinge, the Ø6.3 magnet pockets, and the rolled-edge exterior.
// Changed: interior is now a plain open box, length 60 -> 50 mm, closed height
// 15.2 -> 11.0 mm.
//
// Printed FLAT (open, both cavities up) exactly like the original — no
// supports, hinge prints in place.
//
//   ./render.sh stl     -> stl/tictac_case.stl
// ---------------------------------------------------------------------------

part = "case";          // "case" | "left" | "right" | "section" | "closed"
                        //        | "collide" | "shut" | "engage" | "snapfit" | "latchroom" | "latchhold"
                        //        | "latch" | "latch_test"

// How it stays shut.  "magnet" is the original: 4 x Ø6x3 discs in the rim.
// "snap" needs no hardware at all — an interlocking rim with a snap bead —
// and is dimensionally identical from the outside.
closure = "magnet";     // "magnet" | "snap"

/* [Shell] ---------------------------------------------------------------- */
case_len   = 50.0;      // Y — was 60
case_wid   = 35.0;      // X, per half — unchanged
half_h     =  5.5;      // per half -> 11.0 mm closed (was 7.6 -> 15.2)
corner_r   =  9.0;      // plan corner radius — unchanged
wall       =  2.45;     // side wall — unchanged
floor_t    =  1.40;     // floor — unchanged
floor_pin    = floor_t; // per-half floors, for forks that need them to differ
floor_barrel = floor_t;
rim_cham   =  0.40;     // chamfer on the inner rim edge — unchanged
base_cham  =  0.80;     // fillet where the wall meets the floor

// Rolled outer edge.  The original is a circular arc r=7.107 that turns
// vertical 2.18 mm below the rim; both are scaled by the height change
// (5.5/7.6) so the silhouette stays proportionally identical.
edge_r     =  5.14;     // arc radius            (orig 7.107)
edge_tan   =  3.92;     // Z where it goes vertical (orig 5.42)

/* [Magnets] — sizes unchanged from the original ------------------------- */
mag_dia    =  6.30;     // pocket Ø  (6 mm magnet + 0.3 clearance)
mag_depth  =  3.20;     // pocket depth — a 3 mm magnet sits 0.2 mm below the rim
mag_x      =  4.70;     // centre, in from the outer face — as original
mag_boss_r =  4.45;     // boss around the pocket
mag_y      = [case_len*0.25, case_len*0.75];   // two pairs
magnets    = (closure == "magnet");
snaprim    = (closure == "snap");

/* [Hinge style] ---------------------------------------------------------
   "barrel" is the original's hinge: a pin in a barrel that stands 2.4 mm
   proud of the spine.  "flush" hides it.  The pivot moves 2.3 mm INSIDE the
   spine face and the spine itself is cut into interleaved fingers, each the
   full height of the closed case, with the pin running through them inside
   the wall.  Nothing protrudes; what shows is seam lines.

   Why fingers and not something tidier: anything on one half that lies
   outboard of the pivot swings down through the same space on the other half
   as the case opens.  So along the spine, at any given point, only ONE half
   may own material near the pivot.  A finger is "everything within flush_rho
   of the pivot, over this stretch" — and the other half is cleared to that
   radius over the same stretch. */
hinge      = "barrel";  // "barrel" | "flush"
flush_d    =  2.30;     // pivot, in from the spine face (>= barrel_r hides it)
flush_gap  =  0.20;     // finger <-> the half it turns in, radial
flush_yg   =  0.30;     // between neighbouring fingers
flush_len  = 10.0;      // length of each of the lid's two fingers
flush_span = 20.0;      // their spacing, centre to centre

/* [Hinge] — every dimension measured off case_6mm.stl ------------------- */
half_gap   =  0.50;     // between the halves when laid flat
pin_r      =  1.15;     // Ø2.30 pin                        (orig 1.150)
barrel_r   =  2.15;     // Ø4.30 barrel / knuckles          (orig 2.149)
pin_clr    =  0.20;     // pin <-> barrel bore              (orig bore r 1.350)
body_clr   =  0.25;     // barrel <-> the facing shell      (orig relief r 2.399)
ring_len   = 19.40;     // length of the barrel ring        (orig 20.30..39.70)
knuckle_l  =  1.10;     // full-radius knuckle at each end
cap_l      =  2.50;     // domed tip beyond it — an ELLIPSOID, not a hemisphere:
                        // the original runs out over 2.50 mm, not barrel_r
hinge_ygap =  0.35;     // axial gap ring <-> knuckle       (orig 0.35 / 0.30)
spine_rib  =  0.60;     // extra wall behind the hinge.  The reliefs for the
                        // barrel and knuckles come within 0.3 mm of the
                        // cavity, which left a 20 mm sliver no slicer can lay
                        // down as a wall; this makes that skin 0.9.
// overall = ring_len + 2*(hinge_ygap + knuckle_l + cap_l) = 27.30, as measured

/* [Snap rim] — closure = "snap" only ------------------------------------
   The rims step into each other rather than butting: the inner part of one
   rim (the tongue) stands proud by lip_h and drops into a recess in the
   other.  That is ALIGNMENT ONLY.  It has clearance all round and holds
   nothing shut.

   The first version of this put a snap bead on the tongue and relied on the
   case wall bowing out to let it past.  It cannot: the wall is tied to the
   floor a millimetre or two below the bead, so it is a stub, not a beam, and
   the "snap" was two rigid parts forced past each other.  Printed, it was
   somewhere between very hard and impossible to open.  The holding is now
   done by the latch below, which has an actual spring in it. */
lip_h      =  1.70;     // tongue height above the parting plane
lip_x      =  1.90;     // outer wall left in front of the tongue.  Sized off
                        // the divot: it cuts 0.99 deep, so this leaves 0.91.
lip_t      =  0.90;     // tongue thickness
lip_clr    =  0.25;     // clearance, tongue <-> recess.  Loose on purpose.
lip_tip    =  0.20;     // lead-in chamfer on the tongue tip
lip_hinge_keepout = 7.0;   // tongue stops short of the hinge

/* [Latch] — closure = "snap" only ---------------------------------------
   One at the middle of each short end.  A stretch of the tongue is cut free
   of the wall beneath it, so it becomes a beam held only at its two ends —
   printed as a bridge — with a bead at mid-span that drops into a groove in
   the other half.  To open or close, the beam bows inward by latch_d.

   The version before this one engaged by 0.20-0.25 mm and held by a lip one
   or two layers tall.  A nozzle rounds every edge by about that much, so on a
   real print most of the catch was probably not there; printed, the case
   would not stay shut.  What changed:
     * the catch is latch_d deep, twice what it was, and both faces of it are
       45 deg ramps several layers tall rather than a feather edge;
     * a deeper catch needs a longer beam or the plastic is overstrained, so
       the beam now runs latch_over past the straight end into the corners;
     * the wall it catches on is padded out to latch_c from the beam, so the
       engagement no longer depends on the loose fit of the tongue.

   The numbers that set the feel are physical:
     side force per latch  = latch_f, reached as the bead clears
     pull to pop one latch = about 1.9 x that   (45 deg ramp, PLA on PLA)
   and because the latches sit halfway between the hinge and the thumb nick,
   the thumb supplies about half of the total.

   Tuning: latch_f.  It changes only how tall the beam is — not the catch
   depth, and not the strain in the plastic — so it is safe to move. */
latch_f    =  5.5;      // N, side force of each beam with the bead fully out
latch_E    = 3000;      // MPa.  PLA; about 2000 for PETG
latch_d    =  0.45;     // how far the bead engages
latch_c    =  0.10;     // gap between the beam and the pad the bead catches on
latch_t    =  0.80;     // beam thickness (two extrusion lines)
latch_max  = 18.0;      // longest beam to use
latch_over =  2.75;     // how far a beam may run past the straight, into the
                        // corner.  The wall it leaves there is still > 0.8.
latch_x    = -1;        // beam centre along the end; < 0 = middle of the room
latch_bead =  5.0;      // bead length, centred on the beam
latch_z0   =  0.35;     // where the bead's holding face starts, above the
                        // parting plane: the wall lip that holds it is this
                        // thick at its thinnest
latch_flat =  0.10;     // flat on the crest of the bead
latch_play =  0.03;     // vertical slack before the holding faces meet
latch_gap  =  0.35;     // printed gap between the beam and the wall beside it
latch_air  =  0.80;     // air under the beam — what the bridge spans
latch_room =  0.90;     // space behind the beam for it to bow into
latch_strain_max = 0.016;   // refuse a beam that is worked harder than this
latch_guard = true;     // a rib that stops loose contents getting behind the
                        // beam and jamming it.  Not needed where the contents
                        // are held in place.

/* [Thumb scoop] — the divot you get a nail into -------------------------
   Cut by a capsule lying along the rim line, exactly as on case_6mm.stl:
   a rod of radius scoop_r with its axis ON the parting plane, sunk so it
   bites scoop_deep into the flank.  That gives a flat-bottomed groove with
   rounded run-outs, not a dish — which is what it feels like under a thumb.
   Fitted to the original: RMS 0.04 mm over its full depth. */
scoop      = true;
scoop_r    =  2.766;    // capsule radius
scoop_flat = 10.098;    // length of the flat-bottomed part (the axis segment)
scoop_deep =  0.989;    // depth at the rim
// => 14.34 mm long at the rim, running out 2.12 mm below it

$fa = 2; $fs = 0.4;

assert(corner_r <= case_wid/2 && corner_r <= case_len/2, "corner_r too large for the plan");
assert(!magnets || mag_x - mag_dia/2 > 0.8, "magnet pocket breaks out through the outer wall");
assert(closure == "magnet" || closure == "snap", "closure must be \"magnet\" or \"snap\"");
assert(lip_x - scoop_deep > 0.6, "snap rim leaves too little wall under the divot");
assert(!snaprim || half_h - lip_h - lip_clr >= floor_pin + 0.1,
       "snap rim recess reaches the floor and leaves slivers: lower lip_h");
assert(!snaprim || latch_len >= 12, "ends too short for a latch beam");
assert(!snaprim || latch_bh >= 1.0, "latch beam under 1 mm tall: raise latch_f or shorten it");
assert(!snaprim || latch_below + latch_air < half_h - floor_barrel - 0.3,
       "latch beam too tall for the lid: lower latch_f");
assert(!snaprim || latch_z0 + 2*latch_p + latch_flat <= latch_top + 0.001,
       "latch bead is taller than the beam: raise lip_h or lower latch_d");
assert(!snaprim || latch_z0 + latch_below >= 0.4,
       "latch bead starts on the bridge layers: it needs 0.4 of clean beam under it");
assert(!snaprim || latch_strain <= latch_strain_max,
       "latch beam is overstrained: lengthen it, thin it, or lower latch_d");
assert(!snaprim || (latch_c > 0 && latch_c < lip_clr), "latch_c must be between 0 and lip_clr");
assert(!magnets || mag_depth < half_h - floor_t, "magnet pocket is deeper than the wall is tall");
assert(hinge_len + 2 <= case_len, "hinge is longer than the case");
assert(hinge == "barrel" || hinge == "flush", "hinge must be \"barrel\" or \"flush\"");
assert(hinge != "flush" || flush_d >= barrel_r, "flush pivot too near the spine face to hide");
assert(hinge != "flush" || !snaprim ||
       lip_hinge_keepout >= flush_d + flush_rho + flush_gap + lip_clr + 0.2,
       "snap rim runs into the flush hinge: raise lip_hinge_keepout");
assert(scoop_deep < scoop_r, "scoop depth must be less than the capsule radius");

// === geometry ===============================================================

// The latch beam.  Length from the room at each end: the straight run plus
// latch_over into each corner, less on the spine side of a flush hinge, whose
// fingers run the whole length.  Height from the force asked for
// (fixed-fixed beam, centre load:  P = 16 E b t^3 d / L^3,  strain = 12 d t / L^2).
latch_x0    = corner_r - latch_over;
latch_x1    = (hinge == "flush")
                ? min(case_wid - corner_r + latch_over, case_wid - lip_hinge_keepout - 1)
                : case_wid - corner_r + latch_over;
latch_xc    = (latch_x < 0) ? (latch_x0 + latch_x1)/2 : latch_x;
latch_len   = min(latch_max, 2*min(latch_xc - latch_x0, latch_x1 - latch_xc));
latch_bh    = latch_f * pow(latch_len, 3) / (16 * latch_E * pow(latch_t, 3) * latch_d);
latch_strain = 12 * latch_d * latch_t / pow(latch_len, 2);
latch_top   = lip_h - 0.10;                 // beam top, above the parting plane
latch_below = latch_bh - latch_top;         // ...and how far it runs below it
latch_p     = latch_d + latch_c;            // how far the bead stands off the beam
latch_stub  = 0.75;                         // how far each end is let into the wall
if (closure == "snap")
    echo(str("LATCH  beam ", latch_len, " x ", latch_t, " x ", latch_bh,
             " mm, catch ", latch_d, " mm, strain ", round(latch_strain*10000)/100,
             " %, side ", latch_f, " N, pull per latch ~", round(latch_f*18.6)/10, " N"));
flush    = (hinge == "flush");
hinge_ax = flush ? case_wid - flush_d           // X of the pivot axis
                 : case_wid + half_gap/2;
// Radius that takes in everything outboard of a flush pivot: the far corner
// of the spine profile, found by walking down the roll, plus a little.
flush_rho = max([ for (i = [0 : 40]) let (z = edge_tan*i/40)
                    sqrt(pow(flush_d - roll_inset(z), 2) + pow(half_h - z, 2)) ]) + 0.10;
// the stretches of spine the lid owns; the base owns everything else
flush_lid = [ for (c = [-1, 1]) [ case_len/2 + c*flush_span/2 - flush_len/2,
                                  case_len/2 + c*flush_span/2 + flush_len/2 ] ];
flush_base = [ [-1, flush_lid[0][0]], [flush_lid[0][1], flush_lid[1][0]],
               [flush_lid[1][1], case_len + 1] ];
function flush_own(kind) = (kind == "pin") ? flush_base : flush_lid;
function flush_mate(kind) = (kind == "pin") ? flush_lid : flush_base;
hz  = half_h;                                   // hinge axis height (parting plane)
ymid = case_len/2;
by0 = ymid - ring_len/2;                        // barrel ring span
by1 = ymid + ring_len/2;
hy0 = by0 - hinge_ygap;                         // knuckle cylinders, outboard of the ring
hy1 = by1 + hinge_ygap;
hinge_len = ring_len + 2*(hinge_ygap + knuckle_l + cap_l);   // 27.30 overall

function roll_inset(z) = (z >= edge_tan) ? 0
    : edge_r - sqrt(max(0, edge_r*edge_r - (edge_tan - z)*(edge_tan - z)));

module plan()
    hull() for (x = [corner_r, case_wid - corner_r],
                y = [corner_r, case_len - corner_r])
        translate([x, y]) circle(r = corner_r, $fn = 96);

// outer solid: flat bottom, arc-rolled flank, straight band up to the rim
module outer_solid() {
    n = 18;
    for (i = [0 : n-1]) {
        z0 = edge_tan * i / n;
        z1 = edge_tan * (i+1) / n;
        hull() {
            translate([0,0,z0]) linear_extrude(0.01) offset(r = -roll_inset(z0)) plan();
            translate([0,0,z1]) linear_extrude(0.01) offset(r = -roll_inset(z1)) plan();
        }
    }
    translate([0,0,edge_tan]) linear_extrude(half_h - edge_tan) plan();
}

// the open box: filleted at the floor, chamfered at the rim
module cavity(ft = floor_t) {
    zb = ft + base_cham;
    zt = half_h  - rim_cham;
    hull() {
        translate([0,0,ft]) linear_extrude(0.01) offset(r = -(wall + base_cham)) plan();
        translate([0,0,zb])      linear_extrude(0.01) offset(r = -wall) plan();
    }
    translate([0,0,zb]) linear_extrude(zt - zb + 0.01) offset(r = -wall) plan();
    hull() {
        translate([0,0,zt])      linear_extrude(0.01) offset(r = -wall) plan();
        translate([0,0,half_h])  linear_extrude(0.01) offset(r = -(wall - rim_cham)) plan();
    }
    translate([0,0,half_h]) linear_extrude(barrel_r + 2) offset(r = -(wall - rim_cham)) plan();
}

module axis_cyl(r, ya, yb)
    translate([hinge_ax, ya, hz]) rotate([-90,0,0]) cylinder(r = r, h = yb - ya, $fn = 72);
module axis_ball(r, y)
    translate([hinge_ax, y, hz]) sphere(r = r, $fn = 72);

// A domed tip.  The original's is NOT a hemisphere — it runs out over 1.25 mm,
// not 2.15, which is what kept its hinge 27.3 mm long overall instead of 31.3.
module axis_cap(r, ylen, y, dir)
    translate([hinge_ax, y, hz]) scale([1, ylen/r, 1]) sphere(r = r, $fn = 72);

// pin half of the hinge: two knuckles, each a short cylinder with a domed tip
module hinge_knuckles(rc = 0, yc = 0) {
    r = barrel_r + rc;
    cl = cap_l + yc;
    axis_cyl(r, hy0 - knuckle_l, hy0 + yc);  axis_cap(r, cl, hy0 - knuckle_l, -1);
    axis_cyl(r, hy1 - yc, hy1 + knuckle_l);  axis_cap(r, cl, hy1 + knuckle_l, +1);
}
// ... joined by the pin, which runs the whole span and is what the barrel
// rides on.  Inflated by rc it also cuts the barrel's bore.
// Spans knuckle to knuckle, not out to the cap tips: at the tip the clearance
// envelope has tapered to about the pin radius, so a full-length rod would
// touch it and fuse the halves.  The caps are solid, so the pin is continuous
// with them regardless.
module hinge_pin_rod(rc = 0)
    axis_cyl(pin_r + rc, hy0 - knuckle_l, hy1 + knuckle_l);

module hinge_pin_side(rc = 0, yc = 0) {
    hinge_knuckles(rc, yc);
    hinge_pin_rod(rc);
}

// what the barrel half must clear: the knuckles at body_clr, the pin at pin_clr
module hinge_pin_clearance() {
    hinge_knuckles(body_clr, hinge_ygap);
    hinge_pin_rod(pin_clr);
}

// barrel half of the hinge (a plain closed ring rides the pin)
module hinge_barrel_side(rc = 0, yc = 0)
    axis_cyl(barrel_r + rc, by0 - yc, by1 + yc);

// === snap rim ===============================================================
// The rim ring the tongue lives in.  da moves the OUTER face out, db moves the
// INNER face in, so lip_ring(-c,-c) is the tongue grown by c all round.
module lip_ring(da = 0, db = 0)
    difference() {
        offset(r = -(lip_x + da)) plan();
        offset(r = -(lip_x + lip_t - db)) plan();
    }

// Where the tongue is allowed: the three free sides, stopping short of the
// hinge.  It runs unbroken past the divot — that is why lip_x is 1.90.
module lip_zone(g = 0)
    offset(r = g)
    translate([-20, -20]) square([case_wid - lip_hinge_keepout + 20, case_len + 40]);

// A tapered run of the rim ring, built as a short stack of slices.
// NOT hull() — these slices are rings, and the convex hull of a ring fills its
// middle in and bridges straight across any gap.
module lip_stack(z0, z1, da0, da1, db0, db1, g = 0, n = 6)
    for (i = [0 : n-1]) {
        tm = (i + 0.5) / n;
        translate([0, 0, z0 + (z1 - z0)*i/n])
            linear_extrude((z1 - z0)/n + 0.002)
                intersection() {
                    lip_ring(da0 + (da1 - da0)*tm, db0 + (db1 - db0)*tm);
                    lip_zone(g);
                }
    }

// the tongue: a plain rib with a chamfered tip
module lip_tongue() {
    // rooted 0.3 down in the wall and footing rather than sat on top of them
    translate([0,0,half_h - 0.3]) linear_extrude(lip_h - lip_tip + 0.3)
        intersection() { lip_ring(); lip_zone(); }
    lip_stack(half_h + lip_h - lip_tip, half_h + lip_h, 0, lip_tip, 0, lip_tip);
}

// the recess the tongue drops into
module lip_recess()
    translate([0,0,half_h - lip_h - lip_clr]) linear_extrude(lip_h + lip_clr + 1)
        intersection() { lip_ring(-lip_clr, -lip_clr); lip_zone(lip_clr); }

// === latch ===================================================================
// Everything is drawn for the end at Y = 0 and mirrored to the other one.
module latch_ends() { children(); translate([0, case_len, 0]) mirror([0, 1, 0]) children(); }

// a profile drawn in (y, z) and run along X
module latch_prof(x0, len, pts)
    translate([x0, 0, 0]) rotate([90, 0, 90]) linear_extrude(len) polygon(pts);

// lid: cut the tongue, its footing and the inner part of the wall away over
// the length of the beam, down to latch_air below where the beam will start
module latch_trench()
    latch_ends()
        translate([latch_xc - latch_len/2, lip_x - latch_gap, half_h - (latch_below + latch_air)])
            cube([latch_len, latch_gap + latch_t + latch_room + 1, latch_bh + latch_air + 3]);

// lid: the beam itself, let into the wall at both ends, and its bead.  The
// bead is a wedge: a 45 deg holding face, a short flat, a 45 deg lead-in.
// `shift` moves it inward and `stub` drops the anchors — both for the fit check.
module latch_beam(shift = 0, stub = latch_stub)
    latch_ends() translate([0, shift, 0]) {
        translate([latch_xc - latch_len/2 - stub, lip_x, half_h - latch_below])
            cube([latch_len + 2*stub, latch_t, latch_bh]);
        latch_prof(latch_xc - latch_bead/2, latch_bead, [
            [lip_x + 0.02,    half_h + latch_z0 - 0.02],
            [lip_x - latch_p, half_h + latch_z0 + latch_p],
            [lip_x - latch_p, half_h + latch_z0 + latch_p + latch_flat],
            [lip_x + 0.02,    half_h + latch_z0 + 2*latch_p + latch_flat + 0.02] ]);
    }

// the same beam bowed the way it is as the bead clears: the true deflected
// shape, in short straight pieces, each a little further in than it need be
module latch_bowed(d, n = 12)
    latch_ends()
        for (i = [0 : n-1]) {
            u  = (i + 0.5)/n;
            v  = (u < 0.5) ? u : 1 - u;
            dy = d * 4*v*v*(3 - 4*v) + 0.05;
            translate([latch_xc - latch_len/2 + latch_len*i/n, lip_x + dy, half_h - latch_below])
                cube([latch_len/n + 0.01, latch_t, latch_bh]);
        }

// base: where the bead will catch, the wall is left latch_c from the beam
// instead of lip_clr.  Drawn as the volume the recess does NOT take.
module latch_pad()
    latch_ends()
        translate([latch_xc - latch_bead/2 - 1.2, lip_x - lip_clr - 0.05, 0])
            cube([latch_bead + 2.4, lip_clr - latch_c + 0.05, half_h + 2]);

// base: the groove the bead drops into, cut in that pad and the wall behind it
module latch_groove(g = 0.12) {
    yf = lip_x - latch_c;                               // face of the pad
    D  = latch_d + g;                                   // groove depth
    za = latch_z0 + latch_c - latch_play;               // holding ramp starts
    zc = latch_z0 + latch_p + latch_flat + 0.15;        // far ramp starts
    latch_ends()
        latch_prof(latch_xc - latch_bead/2 - 0.5, latch_bead + 1.0, [
            [yf + 0.02, half_h - za + 0.02],
            [yf - D,    half_h - za - D],
            [yf - D,    half_h - zc],
            [yf + 0.02, half_h - zc - D - 0.02] ]);
}

// base: room for the beam — it overruns the curved recess at the corners —
// and behind it for it to bow into
module latch_relief()
    latch_ends()
        translate([latch_xc - latch_len/2 - latch_stub - 0.3, lip_x - lip_clr,
                   half_h - lip_h - lip_clr])
            cube([latch_len + 2*latch_stub + 0.6, lip_clr + latch_t + latch_room,
                  lip_h + lip_clr + 1]);

// base: a rib behind that room, so nothing loose can wedge the beam
module latch_guard_rib(ft)
    latch_ends()
        translate([latch_xc - latch_len/2 - 1, lip_x + latch_t + latch_room, ft - 0.01])
            cube([latch_len + 2, 0.8, half_h - ft + 0.01]);

// What the tongue stands on.  The tongue is 1.0 wide but only 0.55 of that is
// over the wall, and the rim chamfer eats most of the rest: its first layer was
// 65 % in mid-air and it tore off the first time the case was shut.  This
// carries the wall in under it, full height, wherever there is a tongue.
module lip_footing(ft)
    translate([0, 0, ft - 0.01]) linear_extrude(half_h - ft + 0.01)
        intersection() {
            difference() {
                // starts inside the wall, outboard of where the rim chamfer
                // begins — stopping short of it leaves a sealed hairline void
                offset(r = -(wall - rim_cham - 0.25)) plan();
                offset(r = -(lip_x + lip_t)) plan();
            }
            lip_zone();
        }

// extra wall on the cavity side of the hinge — see spine_rib
module hinge_rib(ft)
    translate([case_wid - wall - spine_rib, ymid - hinge_len/2 - 1, ft - 0.01])
        cube([spine_rib + 0.3, hinge_len + 2, half_h - ft + 0.01]);

// === flush hinge ============================================================
module flush_cyl(r, y0, y1)
    translate([hinge_ax, y0, hz]) rotate([-90,0,0]) cylinder(r = r, h = y1 - y0, $fn = 128);

// both shells together, as they sit when the case is shut
module closed_solid() {
    outer_solid();
    translate([0, 0, 2*half_h]) mirror([0, 0, 1]) outer_solid();
    // the two meet exactly face to face, and "exactly" is not something
    // floating point promises: a slab across the joint makes them one solid
    translate([0, 0, half_h - 0.05]) linear_extrude(0.10) plan();
}

// The fingers this half owns.  Solid, not shells: the space inside flush_rho
// is swept by the other half's fingers and can hold nothing anyway, and a
// solid finger prints from the bed up with no roof to bridge.
module flush_fingers(kind)
    for (s = flush_own(kind))
        intersection() {
            closed_solid();
            flush_cyl(flush_rho, s[0] + flush_yg/2, s[1] - flush_yg/2);
        }

// ...and the room this half leaves for the other half's fingers to turn in
module flush_reliefs(kind)
    for (s = flush_mate(kind))
        flush_cyl(flush_rho + flush_gap, s[0] - flush_yg/2, s[1] + flush_yg/2);

// the pin: part of the base, running through the lid's two fingers
module flush_pin(rc = 0)
    flush_cyl(pin_r + rc, flush_lid[0][0] - 3, flush_lid[1][1] + 3);

// Hooks for forks (see lozenge_case.scad): geometry added to a tray before the
// clearance cuts, and geometry cut from it.  Empty here.
module tray_add(kind) {}
module tray_cut(kind) {}
module tray_last(kind) {}       // added after every cut — nothing trims it

function floor_of(kind) = (kind == "pin") ? floor_pin : floor_barrel;

module magnet_bores()
    for (y = mag_y)
        translate([mag_x, y, half_h - mag_depth])
            cylinder(d = mag_dia, h = mag_depth + 1, $fn = 64);

module thumb_scoop()
    if (scoop)
        hull()
            for (s = [-1, 1])
                translate([scoop_deep - scoop_r,
                           case_len/2 + s*scoop_flat/2,
                           half_h])
                    sphere(r = scoop_r, $fn = 96);

// one tray.  kind = "pin" (knuckles + pin) or "barrel" (ring)
//
// The pin is unioned on AFTER the clearance cuts.  The barrel-clearance cut
// that notches this shell clear of the mating ring is a solid cylinder on the
// axis, so cutting with it first would shear the pin off inside the barrel —
// leaving a case that passes both "must be EMPTY" checks and still falls apart.
module tray(kind, groove = true)
    difference() {
        tray_solid(kind, groove);
        // the lid is bored for the flush pin right through — fingers AND the
        // stretch of its own spine wall they are made from
        if (flush && kind == "barrel") flush_pin(pin_clr);
    }

module tray_solid(kind, groove = true) {
    union() {
        difference() {
            union() {
                difference() {
                    outer_solid();
                    difference() {                  // cavity, less the magnet bosses
                        cavity(floor_of(kind));
                        if (magnets)
                            for (y = mag_y)
                                translate([mag_x, y, 0])
                                    cylinder(r = mag_boss_r, h = half_h + 1, $fn = 64);
                    }
                }
                if (!flush) {
                    if (kind == "pin")    hinge_knuckles();
                    if (kind == "barrel") hinge_barrel_side();
                    hinge_rib(floor_of(kind));
                }
                if (snaprim && kind == "barrel") { lip_footing(floor_of(kind)); lip_tongue(); }
                tray_add(kind);
            }
            if (magnets) magnet_bores();
            if (snaprim && kind == "pin") {
                difference() { union() { lip_recess(); latch_relief(); } latch_pad(); }
                if (groove) latch_groove();
            }
            if (snaprim && kind == "barrel") latch_trench();
            thumb_scoop();
            tray_cut(kind);
            // clearance for the mating half's hinge
            if (!flush) {
                if (kind == "barrel") hinge_pin_clearance();
                if (kind == "pin")    hinge_barrel_side(body_clr, body_clr);
            } else
                flush_reliefs(kind);
        }
        if (!flush && kind == "pin") hinge_pin_rod();
        if (snaprim && kind == "barrel") latch_beam();
        if (snaprim && kind == "pin" && latch_guard) latch_guard_rib(floor_of(kind));
        tray_last(kind);
        // flush fingers go on last, after every cut
        if (flush) { flush_fingers(kind); if (kind == "pin") flush_pin(); }
    }
}

// the left tray folded 180 deg about the pivot, i.e. the case shut
module fold_shut()
    translate([hinge_ax,0,hz]) rotate([0,180,0]) translate([-hinge_ax,0,-hz]) children();

module case_closed() {
    translate([2*hinge_ax, 0, 0]) mirror([1,0,0]) tray("pin");
    fold_shut() tray("barrel");
}

module case_flat() {
    tray("barrel");                                         // left  half
    translate([2*hinge_ax, 0, 0]) mirror([1,0,0]) tray("pin");   // right half
}

if (part == "case")    case_flat();
if (part == "left")    tray("barrel");
if (part == "right")   tray("pin");
if (part == "section")
    difference() {
        case_flat();
        translate([-10, -1, -1]) cube([2*hinge_ax + 20, case_len/2 + 1, half_h + 10]);
    }

// fit check: must render EMPTY — the two halves may not touch anywhere, or the
// print-in-place hinge fuses solid on the bed.
if (part == "collide")
    intersection() {
        tray("barrel");
        translate([2*hinge_ax, 0, 0]) mirror([1,0,0]) tray("pin");
    }

if (part == "closed") case_closed();

// fit check: with closure="snap" this must be NON-EMPTY, and it is the only
// check that proves the bead has anything to snap over.  It intersects the
// closed case against a base built WITHOUT its latch grooves, so what is left
// is exactly the material the beads have to ride over on the way in.  If the
// bead were missing, or too shallow, or landed at the wrong depth, every other
// check would still pass and this one would come up empty.
if (part == "snapfit")
    intersection() {
        translate([2*hinge_ax, 0, 0]) mirror([1,0,0]) tray("pin", false);
        fold_shut() tray("barrel");
    }

// fit check: must render EMPTY.  Each latch beam, pushed inward far enough for
// its bead to clear the groove, must hit nothing in the other half.  If this
// is not empty the latch cannot release however hard you pull.
if (part == "latchroom")
    intersection() {
        translate([2*hinge_ax, 0, 0]) mirror([1,0,0]) tray("pin");
        fold_shut() latch_beam(latch_d + 0.20, 0);
    }

// fit check: must render NON-EMPTY.  Lift the lid straight up by 0.25 mm with
// the beams left where they are and the beads must already be biting into the
// base — i.e. the case cannot open unless the beams move.
if (part == "latchhold")
    intersection() {
        translate([2*hinge_ax, 0, 0]) mirror([1,0,0]) tray("pin");
        translate([0, 0, 0.25]) fold_shut() latch_beam(0, 0);
    }

// One end of the case on its own: a ten-minute print that tells you how the
// latch feels on your printer before you commit to the whole case.
if (part == "latch_test")
    intersection() {
        case_flat();
        translate([-10, -10, -1]) cube([2*hinge_ax + 20, 10 + corner_r, 3*half_h]);
    }

// the snap rim on its own, for eyeballing where tongue and latch actually land
if (part == "latch")
    intersection() {
        case_flat();
        translate([-10, -10, half_h - lip_h - 1]) cube([2*hinge_ax + 20, case_len + 20, lip_h + 3]);
    }

// fit check: must render NON-EMPTY — the pin has to actually run through the
// barrel, or the halves are two loose trays.  The EMPTY checks above cannot
// catch a missing pin: deleting it makes them pass more easily.
if (part == "engage")
    intersection() {
        translate([2*hinge_ax, 0, 0]) mirror([1,0,0]) tray("pin");
        if (flush) flush_cyl(pin_r - 0.1, flush_lid[0][0], flush_lid[0][1]);
        else       axis_cyl(barrel_r, by0, by1);
    }

// fit check: must render EMPTY.  The halves are expected to meet exactly on the
// parting plane (that is the seal), so that plane is excluded; anything left
// over is real interference.
if (part == "shut")
    difference() {
        intersection() {
            translate([2*hinge_ax, 0, 0]) mirror([1,0,0]) tray("pin");
            fold_shut() tray("barrel");
        }
        translate([-10, -10, hz - 0.05]) cube([2*hinge_ax + 20, case_len + 20, 0.10]);
    }
