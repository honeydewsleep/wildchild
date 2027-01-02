#!/usr/bin/env bash
# Render all printable STLs + preview PNGs with OpenSCAD.
# Usage: ./render.sh [stl|png|check|all]   (default: all)
set -euo pipefail
cd "$(dirname "$0")"
mode="${1:-all}"
mkdir -p stl preview

stl() {  # stl <outname> <scadfile> <var> <value>
    echo "== stl/$1.stl"
    openscad -o "stl/$1.stl" -D "$3=\"$4\"" "scad/$2" 2>&1 \
        | grep -Ev '^(Geometries|Geometry|Compiling|Parsing|Saving|Total|Top|Simple|Vertices|Halfedges|Edges|Halffacets|Facets|Volumes|Rendering|WARNING: Can.t open lib|ECHO)' || true
}

png() {  # png <outname> <scadfile> <var> <value> <camera>
    echo "== preview/$1.png"
    # xvfb-run: OpenSCAD needs a (virtual) display for PNG export
    xvfb-run -a openscad -o "preview/$1.png" -D "$3=\"$4\"" --imgsize=1280,960 \
        --camera="$5" --colorscheme=Tomorrow --projection=perspective \
        "scad/$2" >/dev/null 2>&1
}

pngv() {  # pngv <outname> <scadfile> <var> <value> <rot_x,rot_y,rot_z> [projection]
    echo "== preview/$1.png"
    xvfb-run -a openscad -o "preview/$1.png" -D "$3=\"$4\"" --imgsize=1280,960 \
        --camera="0,0,0,$5,0" --viewall --autocenter \
        --colorscheme=Tomorrow --projection="${6:-perspective}" \
        "scad/$2" >/dev/null 2>&1
}

if [[ "$mode" == "stl" || "$mode" == "all" ]]; then
    stl base                 base.scad        part base
    stl base_wallhole        base.scad        part base_wallhole
    stl thread_test_collar   base.scad        part test_collar
    stl bottom_plate         bottom_plate.scad part plate_notched
    stl bottom_plate_plain   bottom_plate.scad part plate_plain
    stl battery_tub_4aa_cube battery_tub.scad part tub_4aa_cube
    stl battery_tub_4aa_flat battery_tub.scad part tub_4aa_flat
    stl battery_tub_8aa_flat battery_tub.scad part tub_8aa_flat
    stl battery_door_cube    battery_tub.scad part door_cube
    stl battery_door_flat    battery_tub.scad part door_flat
    stl ring_half            ring.scad        part ring_half     # print x2
    stl ring_diffuser        ring.scad        part diffuser      # print x2
    # matched series (original Energy Ring dimensions)
    stl shell                matched/shell.scad   part shell
    stl shell_threaded       matched/shell.scad   part shell_threaded
    stl shell_free           matched/shell.scad   part shell_free
    stl stem_locknut         matched/stem_locknut.scad part locknut
    stl chassis              matched/chassis.scad part chassis
    stl chassis_bat_cube     matched/chassis.scad part chassis_bat_cube
    stl chassis_bat_flat4    matched/chassis.scad part chassis_bat_flat4
    stl chassis_bat_flat8    matched/chassis.scad part chassis_bat_flat8
    stl ring_double_sided    matched/ring_ds.scad part ring_ds
    stl ring_ds_diffuser     matched/ring_ds.scad part diffuser_ds   # print x2
    # pocket clamshell case (standalone — see TICTAC_CASE.md)
    stl tictac_case          tictac_case.scad part case
    stl tictac_case_snap     tictac_case.scad closure snap    # no hardware
    stl tictac_sealed        tictac_sealed.scad closure magnet  # gasketed (see SEALED_CASE.md)
    stl tictac_sealed_snap   tictac_sealed.scad closure snap
    stl lozenge_case         lozenge_case.scad part case      # 8 x 12 mm tablets
    stl lozenge_case_flush   lozenge_case.scad loz_hinge flush  # hinge hidden in the spine
fi

if [[ "$mode" == "check" || "$mode" == "all" ]]; then
    echo "== fit check: clearance (must be EMPTY)"
    openscad -o /tmp/fit_clearance.stl -D 'mode="clearance"' scad/fit_check.scad 2>&1 \
        | grep -iE 'empty|warning|error' || true
    echo "== fit check: engagement (must be NON-empty)"
    openscad -o /tmp/fit_engagement.stl -D 'mode="engagement"' scad/fit_check.scad 2>&1 \
        | grep -iE 'empty|warning|error' || true
    echo "== fit check: matched shell/chassis clearance (must be EMPTY)"
    openscad -o /tmp/fit_m_clearance.stl -D 'mode="m_clearance"' scad/fit_check.scad 2>&1 \
        | grep -iE 'empty|warning|error' || true
    echo "== fit check: matched engagement (must be NON-empty)"
    openscad -o /tmp/fit_m_engagement.stl -D 'mode="m_engagement"' scad/fit_check.scad 2>&1 \
        | grep -iE 'empty|warning|error' || true
    echo "== fit check: stem thread clearance (must be EMPTY)"
    openscad -o /tmp/fit_s_clearance.stl -D 'mode="s_clearance"' scad/fit_check.scad 2>&1 \
        | grep -iE 'empty|warning|error' || true
    echo "== fit check: stem thread engagement (must be NON-empty)"
    openscad -o /tmp/fit_s_engagement.stl -D 'mode="s_engagement"' scad/fit_check.scad 2>&1 \
        | grep -iE 'empty|warning|error' || true
    ls -la /tmp/fit_*.stl 2>/dev/null || true
    echo "== fit check: tictac case halves apart on the bed (must be EMPTY)"
    openscad -o /tmp/fit_tt_collide.stl -D 'part="collide"' scad/tictac_case.scad 2>&1 \
        | grep -iE 'empty|warning|error' || true
    echo "== fit check: tictac case shut, hinge side (must be EMPTY)"
    openscad -o /tmp/fit_tt_shut.stl -D 'part="shut"' scad/tictac_case.scad 2>&1 \
        | grep -iE 'empty|warning|error' || true
    echo "== fit check: tictac hinge pin runs through the barrel (must be NON-empty)"
    openscad -o /tmp/fit_tt_engage.stl -D 'part="engage"' scad/tictac_case.scad 2>&1 \
        | grep -iE 'empty|warning|error' || true
    for m in collide shut; do
        echo "== fit check: tictac SNAP $m (must be EMPTY)"
        openscad -o "/tmp/fit_tts_$m.stl" -D 'closure="snap"' -D "part=\"$m\"" \
            scad/tictac_case.scad 2>&1 | grep -iE 'empty|warning|error' || true
    done
    echo "== fit check: tictac SNAP bead has something to snap over (must be NON-empty)"
    openscad -o /tmp/fit_tts_snapfit.stl -D 'closure="snap"' -D 'part="snapfit"' \
        scad/tictac_case.scad 2>&1 | grep -iE 'empty|warning|error' || true
    for c in magnet snap; do
        for m in collide shut sealopen sealfloor sealouter sealinner sealrib; do
            echo "== fit check: sealed tictac ($c) $m (must be EMPTY)"
            openscad -o "/tmp/fit_seal_${c}_$m.stl" -D "closure=\"$c\"" -D "part=\"$m\"" \
                scad/tictac_sealed.scad 2>&1 | grep -iE 'empty|warning|error' || true
        done
        for m in engage sealfit; do
            echo "== fit check: sealed tictac ($c) $m (must be NON-empty)"
            openscad -o "/tmp/fit_seal_${c}_$m.stl" -D "closure=\"$c\"" -D "part=\"$m\"" \
                scad/tictac_sealed.scad 2>&1 | grep -iE 'empty|warning|error' || true
        done
    done
    echo "== fit check: sealed tictac (snap) snapfit (must be NON-empty)"
    openscad -o /tmp/fit_seal_snap_snapfit.stl -D 'closure="snap"' -D 'part="snapfit"' \
        scad/tictac_sealed.scad 2>&1 | grep -iE 'empty|warning|error' || true
    for m in collide shut; do
        echo "== fit check: lozenge $m (must be EMPTY)"
        openscad -o "/tmp/fit_loz_$m.stl" -D "part=\"$m\"" scad/lozenge_case.scad 2>&1 \
            | grep -iE 'empty|warning|error' || true
    done
    for m in engage snapfit tabhold; do
        echo "== fit check: lozenge $m (must be NON-empty)"
        openscad -o "/tmp/fit_loz_$m.stl" -D "part=\"$m\"" scad/lozenge_case.scad 2>&1 \
            | grep -iE 'empty|warning|error' || true
    done
    for m in collide shut tabsweep; do
        echo "== fit check: lozenge FLUSH $m (must be EMPTY)"
        openscad -o "/tmp/fit_lozf_$m.stl" -D 'loz_hinge="flush"' -D "part=\"$m\"" \
            scad/lozenge_case.scad 2>&1 | grep -iE 'empty|warning|error' || true
    done
    for m in engage snapfit tabhold; do
        echo "== fit check: lozenge FLUSH $m (must be NON-empty)"
        openscad -o "/tmp/fit_lozf_$m.stl" -D 'loz_hinge="flush"' -D "part=\"$m\"" \
            scad/lozenge_case.scad 2>&1 | grep -iE 'empty|warning|error' || true
    done
    echo "== fit check: lozenge tablets touch nothing but their springs (must be EMPTY)"
    openscad -o /tmp/fit_loz_tabclear.stl -D 'part="tabclear"' -D 'loz_strips=false' \
        scad/lozenge_case.scad 2>&1 | grep -iE 'empty|warning|error' || true
fi

if [[ "$mode" == "png" || "$mode" == "all" ]]; then
    png assembly_usb       preview_assembly.scad view usb      "0,0,90,70,0,25,700"
    png assembly_battery   preview_assembly.scad view battery  "0,0,80,70,0,25,780"
    png assembly_cutaway   preview_assembly.scad view cutaway  "0,0,90,90,0,90,650"
    png thread_section     preview_assembly.scad view threads  "0,0,4,90,0,90,280"
    png base               base.scad        part base           "0,0,15,55,0,140,330"
    png bottom_plate       bottom_plate.scad part plate_notched "0,0,8,55,0,140,300"
    png battery_tub_cube   battery_tub.scad part tub_4aa_cube   "0,0,25,55,0,140,340"
    png ring_half          ring.scad        part ring_half      "0,0,10,45,0,30,480"
    pngv tictac_flat       tictac_case.scad part case    "58,0,22"
    pngv tictac_closed     tictac_case.scad part closed  "62,0,205"
    pngv tictac_section    tictac_case.scad part section "90,0,0"  ortho
    pngv tictac_snap       tictac_case.scad closure snap "58,0,22"
    pngv lozenge_flat      lozenge_case.scad part case   "58,0,22"
    pngv lozenge_loaded    lozenge_case.scad part loaded "58,0,22"
    pngv lozenge_closed    lozenge_case.scad part closed "62,0,205"
    for v in "flush_closed:closed:62,0,205" "flush_flat:case:58,0,22" "flush_loaded:loaded:58,0,22"; do
        IFS=: read -r n p c <<<"$v"; echo "== preview/lozenge_$n.png"
        xvfb-run -a openscad -o "preview/lozenge_$n.png" -D 'loz_hinge="flush"' -D "part=\"$p\"" \
            --imgsize=1280,960 --camera="0,0,0,$c,0" --viewall --autocenter \
            --colorscheme=Tomorrow --projection=perspective scad/lozenge_case.scad >/dev/null 2>&1
    done
fi
echo "done."
