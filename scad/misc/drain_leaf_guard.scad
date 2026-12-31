// Over-the-grate leaf guard for a 4" round yard drain (NDS-style green grate,
// about 114 mm / 4.5" across, 6 mm slots). Self-contained one-off.
//
// A slotted cone that stands OVER the existing grate, which stays in place.
// Leaves pile up against the lower wall; water keeps entering higher up.
// Hold it down with a brick on the flat top, or with two zip ties looped
// through a bottom slot and the green grate.
//
// Exported upside down (flat top on the bed): no supports, every overhang
// is 40 degrees from vertical, every bridge is one slot (5 mm) wide.

/* [Fit] */
// Outer diameter at the ground (mm). Inner opening is about 5 mm smaller.
base_d = 156;
// Flat top diameter (mm)
top_d = 64;
// Total height (mm)
height = 55;

/* [Strainer] */
// Slot width (mm). Keep below the slot width of the grate underneath.
slot = 5;
// Wall thickness measured horizontally (mm); about 2 mm of real wall
wall = 2.6;
// Flat top thickness (mm)
roof = 2;
// Solid band at the ground (mm)
band = 2.5;
// Solid band between the two rows of slots (mm)
mid_band = 4;
// Slots in the lower and upper row
n_low = 40;
n_high = 26;

/* [Export] */
// Flip for printing (flat top on the bed)
print_orientation = true;

/* [Hidden] */
$fn = 120;
EPS = 0.01;

r_base = base_d / 2;
r_top = top_d / 2;
z_split = band + (height - roof - band - mid_band) * 0.52;   // top of the lower row

module shell() {
    rotate_extrude() polygon([
        [r_base, 0], [r_top, height], [0, height], [0, height - roof],
        [r_top - wall, height - roof], [r_base - wall, 0]]);
}

module slot_row(n, z0, z1, phase = 0) {
    for (i = [0 : n - 1]) rotate([0, 0, phase + i * 360 / n])
        translate([r_top - wall - 8, -slot / 2, z0]) cube([r_base, slot, z1 - z0]);
}

module roof_holes() {
    for (ring = [[0, 1], [11, 6], [22, 12]])
        for (i = [0 : ring[1] - 1]) rotate([0, 0, i * 360 / ring[1]])
            translate([ring[0], 0, height - roof - 1]) cylinder(d = slot, h = roof + 2, $fn = 24);
}

module guard() {
    difference() {
        shell();
        slot_row(n_low, band, z_split);
        slot_row(n_high, z_split + mid_band, height - roof - 1.5, 180 / n_high);
        roof_holes();
    }
}

if (print_orientation) translate([0, 0, height]) rotate([180, 0, 0]) guard();
else guard();
