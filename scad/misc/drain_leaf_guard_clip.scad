// Clip-in leaf guard for a 4" round yard drain (NDS-style green grate,
// about 114 mm across, bars about 5 mm, slots about 6 mm). Self-contained.
//
// A low slotted cone that covers the grate. Two pairs of springy blades hang
// from the roof, drop into two neighbouring slots and straddle one bar of the
// grate; small barbs snap under that bar. Smaller and quicker to print than
// drain_leaf_guard.scad.
//
// Exported upside down (flat top on the bed): no supports.

/* [Dome] */
base_d = 132;     // outer diameter at the ground
top_d = 72;       // flat top diameter
height = 30;
slot = 5;         // strainer slot width
wall = 2.4;       // measured horizontally (about 1.7 mm of real wall)
roof = 1.2;
band = 2;         // solid band at the ground
n_slots = 30;

/* [Clip] */
bar_gap = 7.5;    // clear gap between a pair of blades (bar width + play)
blade_t = 2.6;    // blade thickness
blade_w = 12;     // blade width along the bar
reach = 14;       // how far the blades hang below the ground plane
barb = 2;         // barb height: snaps under bars wider than bar_gap - 2*barb
pair_y = 16;      // the two pairs sit at +/- this distance along the bar

/* [Export] */
print_orientation = true;

/* [Hidden] */
$fn = 120;
r_base = base_d / 2;
r_top = top_d / 2;

module shell() {
    rotate_extrude() polygon([
        [r_base, 0], [r_top, height], [0, height], [0, height - roof],
        [r_top - wall, height - roof], [r_base - wall, 0]]);
}

module slots() {
    for (i = [0 : n_slots - 1]) rotate([0, 0, i * 360 / n_slots])
        translate([r_top - wall - 6, -slot / 2, band]) cube([r_base, slot, height - roof - 1.5 - band]);
}

module roof_holes() {
    for (ring = [[13, 6], [25, 12]])
        for (i = [0 : ring[1] - 1]) rotate([0, 0, 15 + i * 360 / ring[1]])
            translate([ring[0], 0, height - roof - 1]) cylinder(d = slot, h = roof + 2, $fn = 24);
}

// One blade in the XZ plane (inner face at x = bar_gap/2), with its barb
module blade() {
    xi = bar_gap / 2;
    rotate([90, 0, 0]) linear_extrude(blade_w, center = true) polygon([
        [xi, height - roof + 0.2], [xi + blade_t + 2, height - roof + 0.2],   // root, widened
        [xi + blade_t, height - roof - 4],
        [xi + blade_t, -reach + 1], [xi + blade_t - 1, -reach],              // tip
        [xi, -reach],
        [xi - barb, -reach + 3.5],                                           // lead-in ramp
        [xi - barb, -reach + 4],
        [xi, -reach + 4 + barb]]);                                           // 45 degree catch
}

module clips() {
    for (y = [-pair_y, pair_y]) translate([0, y, 0])
        for (m = [0, 1]) mirror([m, 0, 0]) blade();
}

module guard() {
    difference() {
        shell();
        slots();
        roof_holes();
    }
    clips();
}

if (print_orientation) translate([0, 0, height]) rotate([180, 0, 0]) guard();
else guard();
