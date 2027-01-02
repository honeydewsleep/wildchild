// =====================================================================
// Fiber metering / pre-opening wand for a pillow blower (4" suction hose)
//
// Modular stack, all joined by the same screw thread:
//
//     [funnel] -> [stage] (-> [stage] ...) -> [base: handle + hose cuff]
//      fiber in                                 to blower
//
// Every part is modelled in PRINT orientation: z=0 on the bed is the
// UPSTREAM end (fiber enters at z=0 and travels +z). All internal
// features rise toward +z at >=45 deg, so nothing needs supports and
// every finger/shelf is swept downstream (fiber slides off, no stapling).
//
//   part = "funnel" | "base" | "top_handle" | "cuff_test" | "fit_grip"
//        | "stage_fingers" | "stage_grid" | "stage_grid_fine"
//        | "stage_baffle" | "stage_cyclone"
//        | "stage_bars_45" | "stage_bars_32" | "stage_bars_22"  (stack these)
//        | "head"  (funnel + stage in one; use INSTEAD of funnel + stage)
//        | "assembly"   (preview only)
//   cut  = true  -> half-section (preview only)
// =====================================================================
use <../../scad/lib/threads.scad>

part = "assembly";
cut  = false;
asm_stage = "stage_fingers";   // which stage the assembly preview shows

// ---- hose (MEASURE YOURS, print "cuff_test" first) -------------------
hose_id     = 101.6;   // 4" hose inner diameter
cuff_taper  = 1.6;     // cuff tip is this much smaller in diameter
cuff_len    = 50;
cuff_wall   = 3.2;

// ---- body ------------------------------------------------------------
R    = 65;             // bore radius (Ø130: 1.6x the hose area, so the
                       // internals can block ~35% and still not choke)
WALL = 3;
Ro   = R + WALL;

// ---- joint thread: same profile + clearance as the test-printed lamp
//      base thread (45 deg flanks, depth 1.6, pitch 5, clr 0.30) -------
thr_depth = 1.6;
thr_pitch = 5;
thr_len   = 18;
thr_clr   = 0.30;
thr_steps = 144;
Rc        = Ro + thr_clr + thr_depth + 3.1;   // socket collar outer r

$fn = 144;
EPS = 0.01;

// =====================================================================
// shared pieces
// =====================================================================
module tube(h) difference() {
    cylinder(r = Ro, h = h);
    translate([0, 0, -1]) cylinder(r = R, h = h + 2);
}

// male thread on the upstream end, z = 0..thr_len (added to a tube)
module male_end() difference() {
    intersection() {
        thread_male(Ro, thr_depth, thr_pitch, thr_len,
                    steps = thr_steps, slices_per_turn = 72);
        union() {            // lead-in taper at the tip (z=0)
            cylinder(h = 2, r1 = Ro + 0.3, r2 = Ro + thr_depth + EPS);
            translate([0, 0, 2]) cylinder(h = thr_len, r = Ro + thr_depth + EPS);
        }
    }
    translate([0, 0, -1]) cylinder(r = R, h = thr_len + 2);
}

// female socket on the downstream end; the next part's tip seats on the
// tube's end face at z = L
module socket(L) difference() {
    union() {
        translate([0, 0, L - (Rc - Ro)]) cylinder(h = Rc - Ro, r1 = Ro, r2 = Rc);
        translate([0, 0, L]) cylinder(h = thr_len, r = Rc);
    }
    translate([0, 0, L])
        thread_female_cavity(Ro, thr_depth, thr_pitch, thr_len + 1, thr_clr,
                             steps = thr_steps, slices_per_turn = 72);
    translate([0, 0, L + thr_len - 2.8])     // mouth chamfer
        cylinder(h = 2.8 + EPS, r1 = Ro + thr_clr, r2 = Ro + thr_clr + thr_depth + 1.2);
    translate([0, 0, L - 20]) cylinder(r = R, h = 21);
}

// a stage shell of length L: male below, socket above
module stage_shell(L) {
    tube(L);
    male_end();
    socket(L);
}

// keeps internals fused into the wall without poking through it
module clip(L) intersection() {
    cylinder(r = Ro - 0.6, h = L);
    children();
}

// swept radial finger: triangular blade, leading edge rises 45 deg from
// the wall to a free tip at radius rt
module fin(ang, z0, rt, root = 18, rb = 3, rtip = 2.2, sfn = 16)
    rotate([0, 0, ang]) hull() {
        translate([R + 1.5, 0, z0 + rb]) sphere(rb, $fn = 16);
        translate([R + 1.5, 0, z0 + rb + root]) sphere(rb, $fn = 16);
        translate([rt, 0, z0 + rb + (R + 1.5 - rt)]) sphere(rtip, $fn = sfn);
    }

// fills the small pocket that spokes meeting on the axis would trap
module hub_plug(z0) translate([0, 0, z0 + 3 + R + 1.5 - 12]) cylinder(h = 12, r1 = 0.6, r2 = 3.4, $fn = 24);
// swept straight finger for the grid: starts on the wall at (x, side*yw),
// runs toward the centreline, free tip `gap/2` short of it
module bar(x, side, z0, gap = 0, root = 18, rb = 3, rtip = 3) {
    yw = sqrt(pow(R + 1.5, 2) - x * x);
    hull() {
        translate([x, side * yw, z0 + rb]) sphere(rb, $fn = 16);
        translate([x, side * yw, z0 + rb + root]) sphere(rb, $fn = 16);
        translate([x, side * gap / 2, z0 + rb + yw - gap / 2]) sphere(rtip, $fn = 16);
    }
}

// =====================================================================
// STAGE A - swept spokes. NO open centre: each row is four spokes that
// rise 45 deg from the wall and join at a peak on the axis; the second
// row is clocked 45 deg, and short wall fingers split the outer cells.
// Seen from the mouth every opening is ~20 mm.
// =====================================================================
LA = 124;
module stage_fingers() {
    stage_shell(LA);
    clip(LA) {
        for (i = [0:3]) {
            fin(i * 90,      12, 0, rtip = 3.5);    // row 1 cross
            fin(i * 90 + 45, 44, 0, rtip = 3.5);    // row 2 cross (clocked 45)
        }
        for (i = [0:7]) fin(i * 45 + 22.5, 12, 36); // short wall fingers
    }
}

// =====================================================================
// STAGE B - full-span grid: two layers of tent-shaped bars at 90 deg.
// Each bar runs wall to wall (two 45 deg legs meeting at a peak), so
// there is no open centre. The layers are at different heights, so no
// bar crosses another.
// =====================================================================
LB = 162;
grid_x      = [-39, -13, 13, 39];             // 26 mm pitch
grid_x_fine = [-45, -27, -9, 9, 27, 45];      // 18 mm pitch
module stage_grid(xs = grid_x) {
    stage_shell(LB);
    clip(LB) {
        for (x = xs, s = [-1, 1]) bar(x, s, 12);
        rotate([0, 0, 90]) for (x = xs, s = [-1, 1]) bar(x, s, 86);
    }
}

// ---------------------------------------------------------------------
// GRADUATED BAR STAGES - meant to be stacked, coarse to fine. Each is ONE
// layer of parallel tent bars: the gap between bars is the same along
// their whole length, so nothing narrows toward a point. The thread
// seats every stage at the same angle, so the crossing is built in:
// each stage's bars are turned (rot) relative to the thread.
//   stage_bars_45 : 2 bars, 45 mm gap,  0 deg
//   stage_bars_32 : 3 bars, 32 mm gap, 90 deg
//   stage_bars_22 : 4 bars, 22 mm gap, 45 deg
// ---------------------------------------------------------------------
// STAGE_BASKET_WIDE - free-tipped fingers leaning in (as in head_basket),
// but far more open: 12 fingers instead of 24 and a 45 mm centre opening
// instead of 22. A plain stage (no mouth, no slots) so it can be compared
// like-for-like with the bar stages between the same funnel and base.
LBW = 64;  bw_orifice = 45;
module stage_basket_wide() {
    stage_shell(LBW);
    clip(LBW) for (i = [0:5]) {
        fin(i * 60,      12, bw_orifice / 2 + 2.2);
        fin(i * 60 + 30, 12, 42, root = 15);
    }
}
LBAR = 88;
module stage_bars(xs, rot = 0) {
    stage_shell(LBAR);
    clip(LBAR) rotate([0, 0, rot]) for (x = xs, s = [-1, 1]) bar(x, s, 12);
}

// =====================================================================
// STAGE C - spiral baffle: three 45 deg shelves, 120 deg apart, each
// ending in comb teeth. Fiber must corkscrew around them.
// =====================================================================
LC = 172;
shelf_xe    = -14;     // shelf edge
shelf_tooth = 18;      // teeth reach 4 mm PAST the axis: no open centre
module shelf2d() {
    translate([-80, -80]) square([80 + shelf_xe, 160]);
    for (y = [-56:16:56]) hull() {
        translate([shelf_xe - 1, y - 3.5]) square([1, 7]);
        translate([shelf_xe + shelf_tooth - 3.5, y]) circle(r = 3.5, $fn = 24);
    }
}
module shelf(ang, z0) rotate([0, 0, ang])
    multmatrix([[1, 0, 0, 0], [0, 1, 0, 0], [1, 0, 1, z0 + R], [0, 0, 0, 1]])
        linear_extrude(height = 5) shelf2d();
module stage_baffle() {
    stage_shell(LC);
    clip(LC) {
        shelf(0, 12);
        shelf(120, 52);
        shelf(240, 92);
    }
}

// =====================================================================
// STAGE D - cyclone: tangential bleed slots spin the air and peel the
// clump, then a spoke cage (no open centre) meters it.
// =====================================================================
LD = 142;
slot_n = 8;  slot_w = 4;  slot_h = 42;  slot_ang = 60;
module stage_cyclone() {
    difference() {
        union() {
            stage_shell(LD);
            difference() {         // thick band so the slots act as nozzles
                union() {
                    translate([0, 0, 10]) cylinder(h = 6, r1 = Ro, r2 = Ro + 6);
                    translate([0, 0, 16]) cylinder(h = 46, r = Ro + 6);
                    translate([0, 0, 62]) cylinder(h = 6, r1 = Ro + 6, r2 = Ro);
                }
                translate([0, 0, 9]) cylinder(r = R, h = 60);
            }
        }
        for (i = [0:slot_n - 1]) rotate([0, 0, i * 360 / slot_n])
            translate([R, 0, 18]) rotate([0, 0, slot_ang])
                translate([-12, -slot_w / 2, 0]) cube([40, slot_w, slot_h]);
    }
    // six full-span spokes joined on the axis (no open centre) + six
    // short wall fingers between them
    clip(LD) for (i = [0:5]) {
        fin(i * 60,      66, 0, rtip = 3.5);
        fin(i * 60 + 30, 66, 30);
    }
}

// =====================================================================
// FUNNEL - bell mouth, prints mouth-down
// =====================================================================
LF = 57;  mouth_r = 95;
module funnel() {
    difference() {
        union() {
            cylinder(h = 45, r1 = mouth_r + WALL, r2 = Ro);
            cylinder(h = 6, r = mouth_r + 5);          // rolled rim
            translate([0, 0, 45]) cylinder(h = LF - 45, r = Ro);
        }
        translate([0, 0, -EPS]) cylinder(h = 45 + 2 * EPS, r1 = mouth_r, r2 = R);
        translate([0, 0, 45]) cylinder(h = LF, r = R);
    }
    socket(LF);
}

// =====================================================================
// BASE - handle rail + reducer + hose cuff
// =====================================================================
HS = 120;  cone_h = 30;
cuff_r0 = hose_id / 2 - 0.2;               // at the shoulder
cuff_r1 = cuff_r0 - cuff_taper / 2;        // at the tip
cuff_bore = cuff_r1 - cuff_wall;

module cuff(z) {
    translate([0, 0, z]) difference() {
        union() {
            cylinder(h = cuff_len, r1 = cuff_r0, r2 = cuff_r1);
            translate([0, 0, cuff_len - 12]) cylinder(h = 2, r1 = cuff_r1, r2 = cuff_r0 + 0.1);
            translate([0, 0, cuff_len - 10]) cylinder(h = 2, r1 = cuff_r0 + 0.1, r2 = cuff_r1);
        }
        translate([0, 0, -1]) cylinder(h = cuff_len + 2, r = cuff_bore);
    }
}
// ---- top handle: separate part on a dovetail rail, two M5 cross bolts --
// Rail (on the base, +X side): neck 12 wide at the wall, head 20 wide,
// 4 tall, 45 deg flanks; prints as a plain vertical extrusion.
Rb       = Ro + 2;             // base wall is 5 mm thick where the handle mounts
zb       = thr_len + 1;        // end of the plain thread shoulder
grip_z0  = zb + 2.5;           // front (mouth side) of the saddle, clears the stage collar
rail_z0  = grip_z0 + 13.5;  rail_z1 = rail_z0 + 70;
rail_h = 4;  rail_neck = 6;  rail_head = 10;  rail_clr = 0.30;
grip_T   = 36;                 // handle thickness
bolt_x   = Rb + 3;
bolt_zf  = rail_z0 - 4.54;     // front bolt, tangent to the rail's lead-in ramp
bolt_zr  = rail_z1 + 2.6;      // rear bolt, against the rail's square end
sad_z1   = rail_z1 + 11;       // rear end of the saddle

module rail_prof()             // 2D, coords [y, x]
    polygon([[-rail_neck, Rb - 2], [rail_neck, Rb - 2], [rail_neck, Rb],
             [rail_head, Rb + rail_h], [-rail_head, Rb + rail_h], [-rail_neck, Rb]]);
module rail() {
    module ext(h) rotate([0, 0, 90]) mirror([0, 1, 0]) linear_extrude(height = h) rail_prof();
    translate([0, 0, rail_z0]) ext(rail_z1 - rail_z0);
    hull() {                   // 45 deg lead-in so the rail start needs no support
        translate([0, 0, rail_z0]) rotate([0, 0, 90]) mirror([0, 1, 0]) linear_extrude(height = 0.01)
            polygon([[-rail_neck, Rb - 0.01], [rail_neck, Rb - 0.01], [rail_head, Rb + rail_h], [-rail_head, Rb + rail_h]]);
        translate([Rb - 0.01, -rail_neck, rail_z0 - rail_h]) cube([0.01, 2 * rail_neck, 0.01]);
    }
}

// Handle is modelled in its PRINT orientation, lying on its side:
//   X = along the tube axis (base z), Y = radial (base x), Z = thickness.
sad_top = Rb + 14;             // top of the saddle block
bar_v   = sad_top + 42 + 15;   // grip bar centreline: 42 mm finger clearance
bar_u1  = 200;                 // rear end of the grip bar (overhangs the hose)
module stroke(a, b, r) hull() { translate(a) circle(r = r, $fn = 64); translate(b) circle(r = r, $fn = 64); }
module handle2d() {
    translate([grip_z0, Rb - 4]) square([sad_z1 - grip_z0, sad_top - Rb + 4]);
    stroke([grip_z0 + 13, sad_top - 6], [grip_z0 + 16.5, bar_v], 12);   // front leg
    stroke([grip_z0 + 16.5, bar_v], [bar_u1, bar_v], 15);              // grip bar
    stroke([bar_u1, bar_v], [sad_z1 - 10, sad_top - 4], 11);           // rear strut
}
module handle_blank(c = 4, st = 0.5) {
    n = round(c / st);
    for (i = [0:n - 1]) {
        translate([0, 0, i * st]) linear_extrude(height = st + EPS) offset(delta = -(c - i * st)) handle2d();
        translate([0, 0, grip_T - (i + 1) * st - EPS]) linear_extrude(height = st + EPS) offset(delta = -(c - i * st)) handle2d();
    }
    translate([0, 0, c]) linear_extrude(height = grip_T - 2 * c) handle2d();
}
// slot profile in [p = radial(Y), q = thickness offset] for rotate([90,0,90]) extrude
module slot2d() polygon([[Rb - 8, -rail_neck - rail_clr], [Rb, -rail_neck - rail_clr],
    [Rb + rail_h + rail_clr, -rail_head - 2 * rail_clr], [Rb + rail_h + rail_clr, rail_head + 2 * rail_clr],
    [Rb, rail_neck + rail_clr], [Rb - 8, rail_neck + rail_clr]]);
module top_handle() difference() {
    handle_blank();
    translate([0, 0, grip_T / 2]) {
        translate([-50, 0, 0]) rotate([0, 90, 0]) cylinder(r = Rb + rail_clr, h = 400);     // saddle
        translate([-50, 0, 0]) rotate([90, 0, 90]) linear_extrude(height = 400) slot2d();   // through slot
    }
    for (bz = [bolt_zf, bolt_zr]) {
        translate([bz, bolt_x, -1]) cylinder(r = 2.7, h = grip_T + 2, $fn = 32);            // M5
        translate([bz, bolt_x, -EPS]) cylinder(r = 4.8, h = 4.4, $fn = 6);                  // nut trap (bed side)
        translate([bz, bolt_x, grip_T - 5.4]) cylinder(r = 4.7, h = 5.5, $fn = 32);         // head recess
    }
}
// handle placed on the base (for the assembly preview and the fit check)
module grip_placed() multmatrix([[0, 1, 0, 0], [0, 0, 1, -grip_T / 2], [1, 0, 0, 0], [0, 0, 0, 1]]) top_handle();
// fit check: rail + a wall chunk vs the placed handle -> must render EMPTY
module fit_grip() intersection() {
    union() { rail(); difference() { cylinder(r = Rb, h = HS); translate([0,0,-1]) cylinder(r = R, h = HS + 2); } }
    grip_placed();
}
module base() {
    difference() {
        union() {
            cylinder(h = zb, r = Ro);
            translate([0, 0, zb]) cylinder(h = Rb - Ro, r1 = Ro, r2 = Rb);
            translate([0, 0, zb + Rb - Ro]) cylinder(h = HS - zb - (Rb - Ro), r = Rb);
            translate([0, 0, HS]) cylinder(h = cone_h, r1 = Rb, r2 = cuff_r0);
            rail();
        }
        translate([0, 0, -1]) cylinder(h = HS + 1 + EPS, r = R);
        translate([0, 0, HS]) cylinder(h = cone_h + EPS, r1 = R, r2 = cuff_bore);
    }
    male_end();
    cuff(HS + cone_h);
}
module cuff_test() { cuff(0); }

// =====================================================================
// HEAD - funnel + stage in one part. Narrow Ø110 mouth (same as the bare
// hose), opening out to the Ø130 bore; six tangential bleed slots keep
// air moving when the mouth is buried in fiber; then two layers of six
// full-span spokes (second layer clocked 30 deg) plus twelve short wall
// fingers. Prints mouth-down. Screws straight onto the base.
// =====================================================================
LH = 134;  head_mouth_r = 55;  head_band = 6;
hslot_n = 6;  hslot_w = 6;  hslot_z0 = 24;  hslot_h = 30;
module head() {
    difference() {
        rotate_extrude() polygon([
            [head_mouth_r + 1.5, 0], [head_mouth_r + 5, 0], [head_mouth_r + 5, 8],
            [Ro + head_band, 8 + Ro + head_band - head_mouth_r - 5],
            [Ro + head_band, hslot_z0 + hslot_h + 4],
            [Ro, hslot_z0 + hslot_h + 4 + head_band], [Ro, LH], [R, LH],
            [R, 8 + R - head_mouth_r], [head_mouth_r, 8], [head_mouth_r, 1.5]]);
        for (i = [0:hslot_n - 1]) rotate([0, 0, 30 + i * 360 / hslot_n])
            translate([R, 0, hslot_z0]) rotate([0, 0, slot_ang])
                translate([-12, -hslot_w / 2, 0]) cube([40, hslot_w, hslot_h]);
    }
    socket(LH);
    clip(LH) {
        for (i = [0:5]) {
            fin(i * 60,      20, 0, rtip = 3.5);                    // layer 1, between the slots
            fin(i * 60 + 30, hslot_z0 + hslot_h + 3, 0, rtip = 3.5); // layer 2, above the slots
        }
        for (i = [0:11]) fin(i * 30 + 15, hslot_z0 + hslot_h + 3, 44, root = 12);
    }
}

// =====================================================================
// ONE-PIECE WAND - mouth, bleed slots, three bar layers, handle rail and
// hose cuff in a single print (mouth-down). No threaded joints.
//   part = "wand"  (set hose_id: 101.6 for 4", 127 for 5")
// Heavy-duty handle: 8 mm deep dovetail, two M5 bolts THROUGH the rail
// plus one M5 at each end of it.   part = "handle_hd"
// =====================================================================
w_mouth_r = 45;                 // Ø90 mouth
w_slot_z0 = 34;  w_slot_h = 30; // six tangential bleed slots
w_band_z1 = w_slot_z0 + w_slot_h + 4;
// Variants (override with -D):
//   w_layers = 3, w_n = 6 : original, 6 + 6 + 12 spokes, layers nested 22-37 mm apart (CLOGGED in test)
//   w_layers = 2, w_n = 6 : "2layer" - 6 + 6 spokes, layers 59 mm apart
//   w_layers = 2, w_n = 4 : "open"   - 4 + 4 spokes, layers 59 mm apart
//   w_basket = true       : "basket" - no bars cross the bore. 24 free-tipped fingers lean
//                           in to form a slotted cone with a central orifice (w_orifice).
//                           The clump sits in the cone; air through the slots strips its
//                           outside; the core is drawn out through the orifice as a strand.
w_layers = 3;
w_n      = 6;                   // spokes per layer (and number of bleed slots)
w_basket = false;
sl_dz = 0;  sl_dy = 0;          // for the slide_hd check
w_orifice = 22;                 // clear centre opening of the basket
w_bz = w_slot_z0 + w_slot_h + 3;   // basket fingers start above the slots
w_l1 = 30;                      // layer 1, between the slots
w_l2 = w_layers == 3 ? w_slot_z0 + w_slot_h + 3 : 89;   // layer 2, clocked half a pitch
w_l3 = w_l2 + 22;               // layer 3 (only if w_layers == 3): 12 spokes, clocked 15
w_top = 166;                    // end of the straight body
w_cone = max(10, (Rb - hose_id / 2) + 1);   // 45 deg reducer to the cuff
hd_z0 = w_band_z1 + head_band + 10;         // handle saddle start (+4 mm nose in front)
hd_h = 8;  hd_neck = 6;  hd_head = hd_neck + hd_h;
hd_r0 = 13.5;  hd_r1 = 83.5;    // rail span, local to hd_z0
hd_bx = Rb + 4.5;               // all four bolts at this radius
hd_bolts_thru = [hd_r0 + 23.3, hd_r0 + 46.7];
hd_bolts_end  = [hd_r0 - 7.04, hd_r1 + 2.6];
hd_T = 40;

module hd_rail_prof()           // 2D, coords [y, x]
    polygon([[-hd_neck, Rb - 2], [hd_neck, Rb - 2], [hd_neck, Rb],
             [hd_head, Rb + hd_h], [-hd_head, Rb + hd_h], [-hd_neck, Rb]]);
module hd_ext(h) rotate([0, 0, 90]) mirror([0, 1, 0]) linear_extrude(height = h) hd_rail_prof();
module hd_rail() difference() {
    union() {
        translate([0, 0, hd_z0 + hd_r0]) hd_ext(hd_r1 - hd_r0);
        hull() {
            translate([0, 0, hd_z0 + hd_r0]) rotate([0, 0, 90]) mirror([0, 1, 0]) linear_extrude(height = 0.01)
                polygon([[-hd_neck, Rb - 0.01], [hd_neck, Rb - 0.01], [hd_head, Rb + hd_h], [-hd_head, Rb + hd_h]]);
            translate([Rb - 0.01, -hd_neck, hd_z0 + hd_r0 - hd_h]) cube([0.01, 2 * hd_neck, 0.01]);
        }
    }
    for (u = hd_bolts_thru) translate([hd_bx, 0, hd_z0 + u])
        rotate([90, 0, 0]) cylinder(r = 2.8, h = 60, center = true, $fn = 32);
}
module wand() {
    cuff_z = w_top + w_cone;
    difference() {
        rotate_extrude() polygon([
            [w_mouth_r + 1.5, 0], [w_mouth_r + 5, 0], [w_mouth_r + 5, 8],
            [Ro + head_band, 8 + Ro + head_band - w_mouth_r - 5],
            [Ro + head_band, w_band_z1], [Rb, w_band_z1 + Ro + head_band - Rb],
            [Rb, w_top], [cuff_r0, cuff_z], [cuff_r0 - 0.4, cuff_z], [cuff_r0 - 0.4, cuff_z + 0.4], [cuff_bore, cuff_z + 0.4],
            [R, w_top], [R, 8 + R - w_mouth_r],
            [w_mouth_r, 8], [w_mouth_r, 1.5]]);
        for (i = [0:w_n - 1]) rotate([0, 0, 180 / w_n + i * 360 / w_n])
            translate([R, 0, w_slot_z0]) rotate([0, 0, slot_ang])
                translate([-12, -18 / w_n, 0]) cube([40, 36 / w_n, w_slot_h]);
    }
    cuff(cuff_z);
    hd_rail();
    intersection() {
        cylinder(r = Rb - 0.6, h = w_top);
        union() {
            if (w_basket) {
                for (i = [0:5]) {
                    fin(i * 60,      w_bz, w_orifice / 2 + 2.2);       // long: define the orifice
                    fin(i * 60 + 30, w_bz, 26, root = 15);             // medium
                }
                for (i = [0:11]) fin(i * 30 + 15, w_bz, 48, root = 12); // short
            } else {
                for (i = [0:w_n - 1]) {
                    fin(i * 360 / w_n,             w_l1, 0, rtip = 3.5, sfn = 24);
                    fin(i * 360 / w_n + 180 / w_n, w_l2, 0, rtip = 3.5, sfn = 24);
                }
                hub_plug(w_l1); hub_plug(w_l2);
                if (w_layers == 3) {
                    for (i = [0:11]) fin(i * 30 + 15, w_l3, 0, rtip = 3.5, sfn = 24);
                    hub_plug(w_l3);
                }
            }
        }
    }
}

// handle, PRINT orientation (on its side): X = along the body from hd_z0,
// Y = radial, Z = thickness
hd_top = Rb + hd_h + 12;        // top of the saddle block
hd_bar = hd_top + 42 + 14;      // grip bar centreline
module hd2d() {
    translate([-4, Rb - 4]) square([98.5, hd_top - Rb + 4]);
    stroke([13, hd_top - 6], [16.5, hd_bar], 12);
    stroke([16.5, hd_bar], [178.5, hd_bar], 14);
    stroke([178.5, hd_bar], [84.5, hd_top - 4], 11);
}
module hd_slot2d() polygon([[Rb - 8, -hd_neck - rail_clr], [Rb, -hd_neck - rail_clr],
    [Rb + hd_h + rail_clr, -hd_head - 2 * rail_clr], [Rb + hd_h + rail_clr, hd_head + 2 * rail_clr],
    [Rb, hd_neck + rail_clr], [Rb - 8, hd_neck + rail_clr]]);
module handle_hd(c = 5, st = 0.5) difference() {
    union() {
        n = round(c / st);
        for (i = [0:n - 1]) {
            translate([0, 0, i * st]) linear_extrude(height = st + EPS) offset(delta = -(c - i * st)) hd2d();
            translate([0, 0, hd_T - (i + 1) * st - EPS]) linear_extrude(height = st + EPS) offset(delta = -(c - i * st)) hd2d();
        }
        translate([0, 0, c]) linear_extrude(height = hd_T - 2 * c) hd2d();
    }
    translate([0, 0, hd_T / 2]) {
        translate([-50, 0, 0]) rotate([0, 90, 0]) cylinder(r = Rb + rail_clr, h = 400);
        translate([-50, 0, 0]) rotate([90, 0, 90]) linear_extrude(height = 400) hd_slot2d();
    }
    for (u = concat(hd_bolts_thru, hd_bolts_end)) {
        translate([u, hd_bx, -1]) cylinder(r = 2.7, h = hd_T + 2, $fn = 32);         // M5
        translate([u, hd_bx, -EPS]) cylinder(r = 4.8, h = 4.4, $fn = 6);             // nut trap (bed side)
        translate([u, hd_bx, hd_T - 6]) cylinder(r = 4.7, h = 6.1, $fn = 32);        // head recess
    }
}
module hd_placed() multmatrix([[0, 1, 0, 0], [0, 0, 1, -hd_T / 2], [1, 0, 0, hd_z0], [0, 0, 0, 1]]) handle_hd();
// fit check: rail + wall chunk (incl. slot band) vs placed handle -> must be EMPTY
module fit_hd() intersection() {
    union() {
        hd_rail();
        difference() {
            union() { cylinder(r = Rb, h = w_top); cylinder(r = Ro + head_band, h = w_band_z1);
                      translate([0, 0, w_band_z1]) cylinder(h = Ro + head_band - Rb, r1 = Ro + head_band, r2 = Rb); }
            translate([0, 0, -1]) cylinder(r = R, h = w_top + 2);
        }
    }
    hd_placed();
}

// =====================================================================
// HEAD_BASKET - the finger-basket front end as a screw-on head for the
// threaded base (use INSTEAD of funnel + stage, or of "head").
// Same mouth, slots and basket as the one-piece "wand" with w_basket.
// =====================================================================
LHB = 128;
module head_basket() {
    difference() {
        rotate_extrude() polygon([
            [w_mouth_r + 1.5, 0], [w_mouth_r + 5, 0], [w_mouth_r + 5, 8],
            [Ro + head_band, 8 + Ro + head_band - w_mouth_r - 5],
            [Ro + head_band, w_band_z1], [Ro, w_band_z1 + head_band],
            [Ro, LHB], [R, LHB], [R, 8 + R - w_mouth_r],
            [w_mouth_r, 8], [w_mouth_r, 1.5]]);
        for (i = [0:5]) rotate([0, 0, 30 + i * 60])
            translate([R, 0, w_slot_z0]) rotate([0, 0, slot_ang])
                translate([-12, -3, 0]) cube([40, 6, w_slot_h]);
    }
    socket(LHB);
    clip(LHB) {
        for (i = [0:5]) {
            fin(i * 60,      w_bz, w_orifice / 2 + 2.2);
            fin(i * 60 + 30, w_bz, 26, root = 15);
        }
        for (i = [0:11]) fin(i * 30 + 15, w_bz, 48, root = 12);
    }
}

// =====================================================================
// ERGONOMIC HANDLES - three shapes, each for either rail:
//   part = "handle_loop" | "handle_saw" | "handle_hook"
//   eh_rail = "wand" (8 mm dovetail, 4 x M5x35)  |  "base" (4 mm dovetail, 2 x M5x30)
// All print on their side. Edges are rounded with a two-angle bevel
// (45 then ~63 deg) so both faces print without supports.
// =====================================================================
eh_rail = "wand";
eh_hd   = eh_rail == "wand";
eh_T    = eh_hd ? 40 : 36;
eh_h    = eh_hd ? hd_h : rail_h;
eh_head = eh_hd ? hd_head : rail_head;
eh_bx   = eh_hd ? hd_bx : bolt_x;
eh_bolts = eh_hd ? concat(hd_bolts_thru, hd_bolts_end) : [13.5 - 4.54, 83.5 + 2.6];
eh_u0   = eh_hd ? -8 : 0;                // front of the saddle (the threaded base has a collar there)
eh_st   = Rb + eh_h + (eh_hd ? 12 : 10); // top of the saddle block
eh_bev  = eh_hd ? 7 : 5;
function eh_inset(z) = z < eh_bev - 2.5 ? eh_bev - z : 2.5 * (1 - (z - (eh_bev - 2.5)) / 5);
eh_bz = eh_bev + 2.5;                    // height of the bevelled zone on each face

module eh_saddle2d() translate([eh_u0, Rb - 20]) square([94.5 - eh_u0, eh_st - Rb + 20]);
module eh_grooves(p0, dir, nrm, r_bar, starts) {   // finger scallops along a bar
    for (s0 = starts) translate([p0[0] + s0 * dir[0] + (r_bar + 13 - 3.5) * nrm[0],
                                 p0[1] + s0 * dir[1] + (r_bar + 13 - 3.5) * nrm[1]]) circle(r = 13, $fn = 64);
}
// A: closed top loop, finger grooves under the bar
module eh_loop2d() { bv = eh_st + 42 + 16;
    difference() {
        union() {
            eh_saddle2d();
            stroke([13, eh_st - 6], [18, bv], 12);
            stroke([18, bv], [200, bv], 16);
            stroke([200, bv], [84.5, eh_st - 4], 11);
        }
        eh_grooves([46, bv], [1, 0], [0, -1], 16, [0, 24, 48, 72]);
    }
}
// B: saw-style grip, raked 15 deg, with a knuckle guard in front
module eh_saw2d() { g0 = [78, eh_st + 6]; d = [sin(15), cos(15)]; n = [-cos(15), sin(15)]; L = 118;
    g1 = [g0[0] + L * d[0], g0[1] + L * d[1]];
    difference() {
        union() {
            eh_saddle2d();
            stroke(g0, g1, 16);
            stroke(g1, [g1[0] + 6, g1[1] + 4], 19);                 // heel swell so the hand can't slip off
            stroke(g1, [22, g1[1] - 4], 10);                        // top of the guard
            stroke([22, g1[1] - 4], [12, eh_st - 2], 9);            // front of the guard
        }
        eh_grooves(g0, d, n, 16, [20, 45, 70, 95]);
    }
}
// C: open top bar on a braced pylon, hooked tail; no rear strut
module eh_hook2d() { bv = eh_st + 42 + 16;
    difference() {
        union() {
            eh_saddle2d();
            stroke([18, eh_st - 6], [26, bv], 15);
            stroke([74, eh_st - 4], [44, bv], 10);                  // brace
            stroke([26, bv], [188, bv], 16);
            stroke([188, bv], [196, bv - 24], 11);                  // tail hook
        }
        eh_grooves([78, bv], [1, 0], [0, -1], 16, [0, 25, 50, 75]);
    }
}
module eh_2d(d) { if (d == "loop") eh_loop2d(); if (d == "saw") eh_saw2d(); if (d == "hook") eh_hook2d(); }
module eh_slot2d() polygon([[Rb - 8, -6 - rail_clr], [Rb, -6 - rail_clr],
    [Rb + eh_h + rail_clr, -eh_head - 2 * rail_clr], [Rb + eh_h + rail_clr, eh_head + 2 * rail_clr],
    [Rb, 6 + rail_clr], [Rb - 8, 6 + rail_clr]]);
module ergo_handle(d, st = 0.5) difference() {
    union() {
        n = round(eh_bz / st);
        for (i = [0:n - 1]) {
            translate([0, 0, i * st]) linear_extrude(height = st + EPS) offset(delta = -eh_inset(i * st)) eh_2d(d);
            translate([0, 0, eh_T - (i + 1) * st - EPS]) linear_extrude(height = st + EPS) offset(delta = -eh_inset(i * st)) eh_2d(d);
        }
        translate([0, 0, eh_bz]) linear_extrude(height = eh_T - 2 * eh_bz) eh_2d(d);
    }
    translate([0, 0, eh_T / 2]) {
        translate([-50, 0, 0]) rotate([0, 90, 0]) cylinder(r = Rb + rail_clr, h = 400);
        translate([-50, 0, 0]) rotate([90, 0, 90]) linear_extrude(height = 400) eh_slot2d();
    }
    for (u = eh_bolts) {
        translate([u, eh_bx, -1]) cylinder(r = 2.7, h = eh_T + 2, $fn = 32);
        translate([u, eh_bx, -EPS]) cylinder(r = 4.8, h = 4.4, $fn = 6);
        translate([u, eh_bx, eh_T - (eh_hd ? 6 : 5.4)]) cylinder(r = 4.7, h = 6.1, $fn = 32);
    }
}
module eh_placed(d) multmatrix([[0, 1, 0, 0], [0, 0, 1, -eh_T / 2], [1, 0, 0, eh_hd ? hd_z0 : grip_z0], [0, 0, 0, 1]]) ergo_handle(d);
eh_d = "loop";   // for the checks below
module eh_rail_chunk() { if (eh_hd) { hd_rail(); difference() { union() { cylinder(r = Rb, h = w_top); cylinder(r = Ro + head_band, h = w_band_z1);
        translate([0, 0, w_band_z1]) cylinder(h = Ro + head_band - Rb, r1 = Ro + head_band, r2 = Rb); } translate([0, 0, -1]) cylinder(r = R, h = w_top + 2); } }
    else { rail(); difference() { union() { translate([0, 0, zb + Rb - Ro]) cylinder(r = Rb, h = HS); cylinder(r = Rc, h = thr_len); } translate([0, 0, -1]) cylinder(r = R, h = HS + 40); } } }

// =====================================================================
module stage(name) {
    if (name == "stage_fingers") stage_fingers();
    if (name == "stage_grid")    stage_grid();
    if (name == "stage_grid_fine") stage_grid(grid_x_fine);
    if (name == "stage_basket_wide") stage_basket_wide();
    if (name == "stage_bars_45") stage_bars([-25.5, 25.5], 0);
    if (name == "stage_bars_32") stage_bars([-38, 0, 38], 90);
    if (name == "stage_bars_22") stage_bars([-42, -14, 14, 42], 45);
    if (name == "stage_baffle")  stage_baffle();
    if (name == "stage_cyclone") stage_cyclone();
}
function stage_len(name) =
    name == "stage_basket_wide" ? LBW :
    (name == "stage_bars_45" || name == "stage_bars_32" || name == "stage_bars_22") ? LBAR :
    name == "stage_fingers" ? LA : (name == "stage_grid" || name == "stage_grid_fine") ? LB :
    name == "stage_baffle" ? LC : LD;

module show() {
    if (part == "funnel") funnel();
    else if (part == "base") base();
    else if (part == "cuff_test") cuff_test();
    else if (part == "top_handle") top_handle();
    else if (part == "head") head();
    else if (part == "head_basket") head_basket();
    else if (part == "handle_loop") ergo_handle("loop");
    else if (part == "handle_saw") ergo_handle("saw");
    else if (part == "handle_hook") ergo_handle("hook");
    else if (part == "assembly_bars") {
        color("SteelBlue") funnel();
        translate([0, 0, LF]) color("Orange") stage("stage_bars_45");
        translate([0, 0, LF + LBAR]) color("Gold") stage("stage_bars_32");
        translate([0, 0, LF + 2 * LBAR]) color("Orange") stage("stage_bars_22");
        translate([0, 0, LF + 3 * LBAR]) { color("SlateGray") base(); color("DimGray") grip_placed(); }
    }
    else if (part == "assembly_eh") { color("Orange") wand(); color("DimGray") eh_placed(eh_d); }
    else if (part == "fit_eh") intersection() { eh_rail_chunk(); eh_placed(eh_d); }                       // must be EMPTY
    else if (part == "eng_eh") intersection() { eh_rail_chunk(); translate([0, 1, 0]) eh_placed(eh_d); }  // must be NON-empty
    else if (part == "wand") wand();
    else if (part == "handle_hd") handle_hd();
    else if (part == "fit_hd") fit_hd();
    else if (part == "slide_hd") intersection() { wand(); translate([0, sl_dy, sl_dz]) hd_placed(); }   // handle slid sl_dz along the body
    else if (part == "eng_hd") intersection() { hd_rail(); translate([0, 1, 0]) hd_placed(); }
    else if (part == "eng_grip") intersection() { rail(); translate([0, 1, 0]) grip_placed(); }
    else if (part == "assembly_wand") { color("Orange") wand(); color("DimGray") hd_placed(); }
    else if (part == "assembly_head") {
        color("Orange") head();
        translate([0, 0, LH]) { color("SlateGray") base(); color("DimGray") grip_placed(); }
    }
    else if (part == "fit_grip") fit_grip();
    else if (part == "fit_thread") intersection() { translate([0, 0, 30]) male_end(); socket(30); }   // must be EMPTY
    else if (part == "assembly") {
        color("SteelBlue") funnel();
        translate([0, 0, LF]) color("Orange") stage(asm_stage);
        translate([0, 0, LF + stage_len(asm_stage)]) { color("SlateGray") base(); color("DimGray") grip_placed(); }
    }
    else stage(part);
}

if (cut) difference() {
    show();
    translate([-300, -300, -10]) cube([600, 300, 700]);
} else show();
