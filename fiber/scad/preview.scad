// Preview helper: half-section views straight from the exported STLs.
which = "stage_fingers";   // stl name, or "assembly"
asm   = "stage_fingers";
LF = 57;
function slen(n) = n == "stage_fingers" ? 124 : n == "stage_grid" ? 162 :
                   n == "stage_grid_fine" ? 162 : n == "stage_baffle" ? 172 : 142;
module halfcut() difference() {
    children();
    translate([-300, -300, -10]) cube([600, 300, 700]);
}
if (which == "assembly") halfcut() {
    color("SteelBlue") import("../stl/funnel.stl", convexity = 10);
    translate([0, 0, LF]) color("Orange")
        import(str("../stl/", asm, ".stl"), convexity = 10);
    translate([0, 0, LF + slen(asm)]) color("Silver")
        { import("../stl/base.stl", convexity = 10);
          color("DimGray") multmatrix([[0,1,0,0],[0,0,1,-18],[1,0,0,0],[0,0,0,1]]) import("../stl/top_handle.stl", convexity = 10); }
} else if (which == "assembly_head") halfcut() {
    color("Orange") import("../stl/head.stl", convexity = 10);
    translate([0, 0, 134]) color("Silver")
        { import("../stl/base.stl", convexity = 10);
          color("DimGray") multmatrix([[0,1,0,0],[0,0,1,-18],[1,0,0,0],[0,0,0,1]]) import("../stl/top_handle.stl", convexity = 10); }
} else if (which == "assembly_wand") halfcut() {
    color("Orange") import(str("../stl/", asm, ".stl"), convexity = 10);
    color("DimGray") multmatrix([[0,1,0,0],[0,0,1,-20],[1,0,0,84],[0,0,0,1]]) import("../stl/handle_hd.stl", convexity = 10);
} else halfcut() color("Orange") import(str("../stl/", which, ".stl"), convexity = 10);
