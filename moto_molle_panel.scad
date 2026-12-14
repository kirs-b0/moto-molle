// ============================================================================
// MotoMOLLE - Parametric Motorcycle & Vehicle MOLLE/PALS Panel Generator
// ============================================================================
// Pure native OpenSCAD (zero external dependencies).
// Compatible with OpenSCAD 2021.01+, MakerWorld Parametric Model Maker,
// and openscad-wasm web customizers.
//
// License: MIT (see LICENSE)
// Author: kirs-b0  |  Version: 1.0.0
// Print Orientation: Flat front face down on build plate (Z = 0),
//                    back stiffening ribs facing up (+Z), no supports needed
//                    for standard/male panels.
// ============================================================================

/* [1. Overall Dimensions] */
// Size calculation mode
size_mode = "grid"; // [grid:By MOLLE Grid Count, fixed:Fit Inside Target mm]
// Number of MOLLE columns (used in "grid" mode)
cols = 5; // [1:1:12]
// Number of MOLLE rows (used in "grid" mode)
rows = 4; // [1:1:12]
// Target total width in mm (used in "fixed" mode)
target_width = 220; // [60:1:500]
// Target total height in mm (used in "fixed" mode)
target_height = 180; // [60:1:500]
// Plate thickness in mm (4.5-6.0 recommended for motorcycle vibration)
panel_thickness = 5.0; // [2.5:0.5:12.0]
// Minimum solid border on flat/joint left & right edges (mm)
min_margin_x = 10.0; // [4.0:0.5:40.0]
// Minimum solid border on flat/joint top & bottom edges (mm)
min_margin_y = 10.0; // [4.0:0.5:40.0]

/* [2. MOLLE Grid & Variants] */
// MOLLE cutout pattern variant
molle_style = "standard_pals"; // [standard_pals:Standard Rigid PALS, lasercut_slit:Laser-Cut Slits, hex_hybrid:Tactical Hex Hybrid, tie_combo:PALS + Zip-Tie Slots]
// Main MOLLE opening width (mm) - 30.0 for PALS 1.5" pitch, 38.1 for truck rigid panels
slot_width = 30.0; // [20.0:0.1:45.0]
// Main MOLLE opening height (mm) - 25.4 for standard 1" strap
slot_height = 25.4; // [12.0:0.1:35.0]
// Solid vertical bar width between columns (mm) - 8.1 gives 38.1mm PALS pitch
bar_width_x = 8.1; // [4.0:0.1:20.0]
// Solid horizontal bar height between rows (mm) - 12.7 gives 38.1mm rigid pitch
bar_width_y = 12.7; // [6.0:0.1:30.0]
// Slit height for "lasercut_slit" mode (mm)
slit_height = 6.0; // [3.5:0.5:10.0]
// Vertical pitch between slits in "lasercut_slit" mode (mm) - 25.4 is standard 1"
slit_pitch_y = 25.4; // [18.0:0.1:38.1]
// Internal cutout corner radius to reduce stress concentration (mm)
slot_corner_r = 2.5; // [0.0:0.5:6.0]
// Extra opening clearance for FDM horizontal hole shrinkage (mm)
slot_clearance = 0.4; // [0.0:0.1:1.5]

/* [3. Four-Edge Configuration (Independent)] */
// Top edge (+Y) style
edge_top = "flat"; // [flat:Flat Edge, paracord:Paracord Holes, tie_slot:Strap / Zip-Tie Slots, joint_male:Lap Joint Male (Bolted), joint_female:Lap Joint Female (Bolted)]
// Bottom edge (-Y) style
edge_bottom = "flat"; // [flat:Flat Edge, paracord:Paracord Holes, tie_slot:Strap / Zip-Tie Slots, joint_male:Lap Joint Male (Bolted), joint_female:Lap Joint Female (Bolted)]
// Left edge (-X) style
edge_left = "tie_slot"; // [flat:Flat Edge, paracord:Paracord Holes, tie_slot:Strap / Zip-Tie Slots, joint_male:Lap Joint Male (Bolted), joint_female:Lap Joint Female (Bolted)]
// Right edge (+X) style
edge_right = "tie_slot"; // [flat:Flat Edge, paracord:Paracord Holes, tie_slot:Strap / Zip-Tie Slots, joint_male:Lap Joint Male (Bolted), joint_female:Lap Joint Female (Bolted)]

/* [4. Edge Feature Details (2-Axis Positioning)] */
// [Axis 1: Outer Wall] Solid wall from outer board edge to paracord/tie cutout edge (mm)
edge_hole_outer_wall = 4.5; // [2.0:0.5:25.0]
// [Axis 1: PALS Gap] Solid wall from PALS grid edge to paracord/tie cutout edge (mm)
edge_hole_pals_gap = 6.0; // [2.5:0.5:30.0]
// [Axis 2: Along-Edge] Span reference for distributing holes along the edge
edge_hole_span_ref = "pals"; // [pals:Align to PALS Grid Span, board:Align to Full Board Span]
// [Axis 2: Along-Edge] End margin from both ends of the chosen span (mm)
edge_hole_end_margin = 4.0; // [0.0:0.5:30.0]
// [Axis 2: Along-Edge] Fine shift of the whole edge hole row along the edge (mm)
edge_hole_shift = 0.0; // [-20.0:0.5:20.0]
// Paracord / bungee hole diameter (mm)
paracord_hole_d = 5.5; // [3.0:0.5:12.0]
// Paracord hole center-to-center spacing along edge (mm)
paracord_spacing = 20.0; // [10.0:1.0:50.0]
// Strap / zip-tie slot width (mm)
tie_slot_w = 5.0; // [3.0:0.5:12.0]
// Strap / zip-tie slot length (mm)
tie_slot_l = 22.0; // [10.0:1.0:45.0]
// Strap / zip-tie slot center-to-center spacing along edge (mm)
tie_slot_spacing = 38.1; // [20.0:0.1:60.0]

/* [5. Motorcycle Bolted Lap-Joint (Tiling)] */
// Overlap flange width for male/female tiling edges (mm)
joint_overlap = 14.0; // [10.0:0.5:25.0]
// Corner handling when two adjacent edges are both lap joints (e.g. 2x2 or L-shape tiling)
joint_corner_style = "relief"; // [relief:Corner Relief Cutout (Universal), bolted:Bolted Overlap Corner (2x2 Center Lock)]
// Bolt clearance hole diameter (mm) - 4.3 for M4, 5.3 for M5
joint_screw_d = 4.3; // [3.2:0.1:6.5]
// Center-to-center spacing of joint bolts along edge (mm)
joint_screw_spacing = 40.0; // [20.0:1.0:80.0]
// Fastener pocket style on lap-joint flanges
joint_nut_style = "cs_and_hex"; // [through:Plain Through-Hole, countersunk:Countersunk Outer Face, hex_trap:Hex Nut Trap Outer Face, cs_and_hex:Male Countersunk + Female Hex Trap]
// Clearance between male and female lap-joint mating surfaces (mm)
joint_tolerance = 0.25; // [0.05:0.05:0.6]

/* [6. Corners & Chamfers] */
// Outer corner profile (joint-adjacent corners stay square automatically)
corner_style = "round"; // [round:Rounded, chamfer:45-deg Chamfered, square:Square]
// Outer corner radius or chamfer leg size (mm)
corner_radius = 8.0; // [0.0:0.5:25.0]
// Top face (+Z) edge & cutout safety chamfer (mm)
top_chamfer = 0.8; // [0.0:0.1:2.0]
// Bottom bed face (Z=0) elephant-foot & strap-safe chamfer (mm)
bottom_chamfer = 0.5; // [0.0:0.1:2.0]
// Number of stepped slices for chamfer approximation (3-5 recommended)
chamfer_steps = 4; // [2:1:8]

/* [7. Top (+Z) Stiffening Ribs] */
// Master toggle for +Z face stiffening ribs
enable_back_ribs = false;
// Perimeter rib strategy (none = internal only, follow_dir = parallel edges only, full_frame = continuous rounded loop)
perimeter_rib_mode = "none"; // [none:None (Internal Ribs Only), follow_dir:Follow Rib Direction (Parallel Edges), full_frame:Continuous Rounded Frame]
// Auto-extend ribs along their axis onto joint_female lap-joint flanges to reinforce the seam
rib_extend_to_joint = true;
// Internal rib orientation (snaps automatically to solid MOLLE bars)
rib_direction = "xy"; // [x:X-Axis (Horizontal), y:Y-Axis (Vertical), xy:XY Grid]
// Number of internal X-axis ribs (-1 = all available bars, 0 = none)
rib_count_x = -1; // [-1:1:12]
// Number of internal Y-axis ribs (-1 = all available bars, 0 = none)
rib_count_y = -1; // [-1:1:12]
// Rib height above panel_thickness (mm)
rib_height = 3.5; // [1.0:0.5:12.0]
// Rib base width on plate surface (mm, auto-clamped to solid bar width)
rib_width = 5.0; // [2.0:0.5:14.0]
// Rib cross-section profile
rib_profile = "trapezoid"; // [trapezoid:Trapezoid, triangle:Triangle, chamfer_rect:Chamfered Rectangle]
// Top-to-base width ratio for "trapezoid" profile
rib_top_ratio = 0.55; // [0.2:0.05:0.95]
// Top corner chamfer size for "chamfer_rect" profile (mm)
rib_top_chamfer = 1.0; // [0.2:0.1:3.0]
// Add sloped ramp chamfer at free ends of each rib
rib_end_chamfer = true;
// Horizontal slope length at each free rib end (mm)
rib_end_taper = 4.0; // [1.0:0.5:20.0]

/* [8. Quality] */
// Curve resolution
$fn = 32; // [16:4:64]

// ============================================================================
// Hidden Constants & Layout Calculations
// ============================================================================
/* [Hidden] */
eps = 0.01;

function is_joint(edge) = (edge == "joint_male" || edge == "joint_female");
function is_hole_edge(edge) = (edge == "paracord" || edge == "tie_slot");
function edge_feat_w(edge) =
    (edge == "paracord") ? paracord_hole_d :
    (edge == "tie_slot") ? tie_slot_w : 0;

// Total minimum border from PALS grid outer edge to panel outer edge on a given side
function edge_min_border(edge, base_margin) =
    is_hole_edge(edge) ? (max(2.5, edge_hole_pals_gap) + edge_feat_w(edge) + max(2.0, edge_hole_outer_wall)) :
    is_joint(edge)     ? (base_margin + joint_overlap) :
                         base_margin;

// Symmetrically pick k unique indices from [0 .. m-1] (k < 0 means all)
function pick_indices(m, k) =
    (m <= 0 || k == 0) ? [] :
    (k < 0 || k >= m)  ? [for (i = [0 : m - 1]) i] :
    (k == 1)           ? [floor((m - 1) / 2)] :
                         [for (i = [0 : k - 1]) round(i * (m - 1) / (k - 1))];

min_border_top    = edge_min_border(edge_top,    min_margin_y);
min_border_bottom = edge_min_border(edge_bottom, min_margin_y);
min_border_left   = edge_min_border(edge_left,   min_margin_x);
min_border_right  = edge_min_border(edge_right,  min_margin_x);

ext_top    = is_joint(edge_top)    ? joint_overlap : 0;
ext_bottom = is_joint(edge_bottom) ? joint_overlap : 0;
ext_left   = is_joint(edge_left)   ? joint_overlap : 0;
ext_right  = is_joint(edge_right)  ? joint_overlap : 0;

// Effective pitch & opening dimensions per MOLLE style
eff_slot_w = slot_width + slot_clearance;
eff_slot_h = (molle_style == "lasercut_slit") ? (slit_height + slot_clearance) : (slot_height + slot_clearance);

pitch_x = slot_width + bar_width_x;
pitch_y = (molle_style == "lasercut_slit") ? slit_pitch_y : (slot_height + bar_width_y);

// Solid bar width between rows/cols (used for rib width clamping)
eff_bar_y = (molle_style == "lasercut_slit") ? (slit_pitch_y - eff_slot_h) : (bar_width_y - slot_clearance);
eff_bar_x = bar_width_x - slot_clearance;

// In lasercut_slit mode, `rows` straps require `rows + 1` rows of slits
function raw_grid_w(c) = c * pitch_x - bar_width_x;
function raw_grid_h(r) = (molle_style == "lasercut_slit")
    ? (r * pitch_y + slit_height)
    : (r * pitch_y - bar_width_y);

// Resolve effective column & row counts
avail_grid_w = target_width  - min_border_left   - min_border_right;
avail_grid_h = target_height - min_border_bottom - min_border_top;

calc_cols = (size_mode == "fixed")
    ? max(1, floor((avail_grid_w + bar_width_x + eps) / pitch_x))
    : max(1, floor(cols));

calc_rows = (size_mode == "fixed")
    ? max(1, (molle_style == "lasercut_slit")
        ? floor((avail_grid_h - slit_height + eps) / pitch_y)
        : floor((avail_grid_h + bar_width_y + eps) / pitch_y))
    : max(1, floor(rows));

grid_w = raw_grid_w(calc_cols);
grid_h = raw_grid_h(calc_rows);

min_outer_w = grid_w + min_border_left   + min_border_right;
min_outer_h = grid_h + min_border_bottom + min_border_top;

outer_w = (size_mode == "fixed") ? max(target_width,  min_outer_w) : min_outer_w;
outer_h = (size_mode == "fixed") ? max(target_height, min_outer_h) : min_outer_h;

// Extra slack in fixed mode distributed evenly around the centered MOLLE grid
slack_x = (outer_w - min_outer_w) / 2;
slack_y = (outer_h - min_outer_h) / 2;

// Full panel bounding box (MOLLE grid stays centered at [0, 0])
x_min = -grid_w / 2 - min_border_left   - slack_x;
x_max =  grid_w / 2 + min_border_right  + slack_x;
y_min = -grid_h / 2 - min_border_bottom - slack_y;
y_max =  grid_h / 2 + min_border_top    + slack_y;

// Core area (everything inside lap-joint flanges)
core_x_min = x_min + ext_left;
core_x_max = x_max - ext_right;
core_y_min = y_min + ext_bottom;
core_y_max = y_max - ext_top;

core_w  = core_x_max - core_x_min;
core_h  = core_y_max - core_y_min;
core_cx = (core_x_min + core_x_max) / 2;
core_cy = (core_y_min + core_y_max) / 2;

// Safe chamfer clamping
eff_bot_ch = min(max(0, bottom_chamfer), panel_thickness * 0.4);
eff_top_ch = min(max(0, top_chamfer),    panel_thickness * 0.4);

// Joint fastener geometry (shared between 3D cutouts and rib clearance)
joint_nut_af      = joint_screw_d * 1.65 + 0.3;
joint_nut_r_cir   = (joint_nut_af / 2) / cos(30);
joint_cs_head_d   = joint_screw_d * 1.9;
joint_rib_clear_d = max(joint_nut_r_cir * 2, joint_cs_head_d) + 2.0;

// Helper to compute bolt positions centered at `center_pos` along a joint edge of span `span`
function joint_bolt_positions(span, center_pos) =
    let(
        usable = max(0, span - joint_screw_d * 3),
        n      = max(2, floor(usable / joint_screw_spacing) + 1),
        step   = (n > 1) ? min(joint_screw_spacing, usable / (n - 1)) : 0
    )
    [for (i = [0 : n - 1]) center_pos + (i - (n - 1) / 2) * step];

// Diagnostic info in OpenSCAD console
echo(str("MotoMOLLE | Mode: ", size_mode, " | Style: ", molle_style));
echo(str("MotoMOLLE | Grid: ", calc_cols, " cols x ", calc_rows, " rows"));
echo(str("MotoMOLLE | Final Size: ", outer_w, " x ", outer_h, " x ", panel_thickness, " mm"));
if (size_mode == "fixed" && (target_width < min_outer_w - eps || target_height < min_outer_h - eps)) {
    echo(str("WARNING: target_width/height too small for 1x1 grid + borders. Expanded to ", outer_w, " x ", outer_h, " mm."));
}

// ============================================================================
// 2D Helper Primitives
// ============================================================================

// Rounded rectangle centered at [0, 0]
module rounded_rect_2d(w, h, r) {
    rr = min(max(0, r), min(w, h) / 2 - eps);
    if (rr <= 0.05) {
        square([w, h], center = true);
    } else {
        offset(r = rr)
            square([w - 2 * rr, h - 2 * rr], center = true);
    }
}

// Tactical chamfered/hex-profiled MOLLE slot centered at [0, 0]
module hex_slot_2d(w, h, r) {
    ch = min(w * 0.14, h * 0.28);
    rr = min(max(0, r * 0.6), ch * 0.45);
    pts = [
        [-w/2 + ch, -h/2],
        [ w/2 - ch, -h/2],
        [ w/2,      -h/2 + ch],
        [ w/2,       h/2 - ch],
        [ w/2 - ch,  h/2],
        [-w/2 + ch,  h/2],
        [-w/2,       h/2 - ch],
        [-w/2,      -h/2 + ch]
    ];
    if (rr > 0.05) {
        offset(r = rr) offset(delta = -rr) polygon(pts);
    } else {
        polygon(pts);
    }
}

// Stadium / oblong tie slot centered at [0, 0] (length along X, width along Y)
module tie_slot_2d(l, w) {
    span = max(0, l - w);
    if (span <= eps) {
        circle(d = w);
    } else {
        hull() {
            translate([-span / 2, 0]) circle(d = w);
            translate([ span / 2, 0]) circle(d = w);
        }
    }
}

// Single corner primitive for hull()-based outer silhouette
module corner_piece_2d(cx, cy, sx, sy, style, r) {
    if (style == "square" || r <= 0.05) {
        translate([cx - (sx > 0 ? 0.1 : 0), cy - (sy > 0 ? 0.1 : 0)])
            square([0.1, 0.1]);
    } else if (style == "round") {
        translate([cx - sx * r, cy - sy * r])
            circle(r = r);
    } else { // "chamfer"
        polygon([
            [cx - sx * r, cy],
            [cx,          cy - sy * r],
            [cx - sx * r, cy - sy * r]
        ]);
    }
}

// ============================================================================
// Core 2D Geometry Modules
// ============================================================================

// Outer panel silhouette (joint-adjacent corners stay square for seamless tiling)
module outer_profile_2d() {
    cr = min(max(0, corner_radius), min(outer_w, outer_h) / 2 - 1);

    st_bl = (is_joint(edge_bottom) || is_joint(edge_left))  ? "square" : corner_style;
    st_br = (is_joint(edge_bottom) || is_joint(edge_right)) ? "square" : corner_style;
    st_tr = (is_joint(edge_top)    || is_joint(edge_right)) ? "square" : corner_style;
    st_tl = (is_joint(edge_top)    || is_joint(edge_left))  ? "square" : corner_style;

    hull() {
        corner_piece_2d(x_min, y_min, -1, -1, st_bl, cr);
        corner_piece_2d(x_max, y_min,  1, -1, st_br, cr);
        corner_piece_2d(x_max, y_max,  1,  1, st_tr, cr);
        corner_piece_2d(x_min, y_max, -1,  1, st_tl, cr);
    }
}

// MOLLE grid cutouts centered at [0, 0]
module molle_cutouts_2d() {
    if (molle_style == "lasercut_slit") {
        slit_rows = calc_rows + 1;
        for (c = [0 : calc_cols - 1]) {
            cx = (c - (calc_cols - 1) / 2) * pitch_x;
            for (r = [0 : slit_rows - 1]) {
                cy = (r - (slit_rows - 1) / 2) * pitch_y;
                translate([cx, cy])
                    rounded_rect_2d(eff_slot_w, eff_slot_h, min(slot_corner_r, eff_slot_h / 2));
            }
        }
    } else {
        for (c = [0 : calc_cols - 1]) {
            cx = (c - (calc_cols - 1) / 2) * pitch_x;
            for (r = [0 : calc_rows - 1]) {
                cy = (r - (calc_rows - 1) / 2) * pitch_y;
                translate([cx, cy]) {
                    if (molle_style == "hex_hybrid") {
                        hex_slot_2d(eff_slot_w, eff_slot_h, slot_corner_r);
                    } else {
                        rounded_rect_2d(eff_slot_w, eff_slot_h, slot_corner_r);
                    }
                }
            }
        }

        // Secondary lightening hex holes at internal bar intersections (hex_hybrid)
        if (molle_style == "hex_hybrid" && calc_cols >= 2 && calc_rows >= 2) {
            hex_d = min(bar_width_x, bar_width_y) * 0.62;
            if (hex_d >= 4.0) {
                for (c = [0 : calc_cols - 2]) {
                    hx = (c - (calc_cols - 2) / 2) * pitch_x;
                    for (r = [0 : calc_rows - 2]) {
                        hy = (r - (calc_rows - 2) / 2) * pitch_y;
                        translate([hx, hy])
                            circle(d = hex_d, $fn = 6);
                    }
                }
            }
        }

        // Secondary zip-tie slots in horizontal bars between rows (tie_combo)
        if (molle_style == "tie_combo" && calc_rows >= 2 && bar_width_y >= 9.0) {
            zt_w = min(4.2, bar_width_y - 4.8);
            zt_l = min(14.0, slot_width * 0.55);
            for (c = [0 : calc_cols - 1]) {
                cx = (c - (calc_cols - 1) / 2) * pitch_x;
                for (r = [0 : calc_rows - 2]) {
                    hy = (r - (calc_rows - 2) / 2) * pitch_y;
                    translate([cx, hy])
                        tie_slot_2d(zt_l, zt_w);
                }
            }
        }
    }
}

// Axis 2 (along edge): evenly spaced 2D features with span reference, end margin & shift
module edge_band_cutouts_2d(edge_type, core_span, core_center, grid_span, band_center_offset, is_horizontal) {
    ref_span   = (edge_hole_span_ref == "pals") ? grid_span : core_span;
    ref_center = (edge_hole_span_ref == "pals") ? 0 : core_center;
    safe_cap   = max(0, core_span - 4.0);

    if (edge_type == "paracord") {
        feat_l = paracord_hole_d;
        usable = max(0, min(ref_span, safe_cap) - feat_l - 2 * edge_hole_end_margin);
        n      = max(1, floor(usable / paracord_spacing + eps) + 1);
        half_a = ((n - 1) / 2) * paracord_spacing;
        lo_lim = (core_center - core_span / 2) + feat_l / 2 + 2.0 + half_a;
        hi_lim = (core_center + core_span / 2) - feat_l / 2 - 2.0 - half_a;
        c_pos  = min(max(ref_center + edge_hole_shift, lo_lim), hi_lim);

        for (i = [0 : n - 1]) {
            p = c_pos + (i - (n - 1) / 2) * paracord_spacing;
            if (is_horizontal) {
                translate([p, band_center_offset]) circle(d = paracord_hole_d);
            } else {
                translate([band_center_offset, p]) circle(d = paracord_hole_d);
            }
        }
    } else if (edge_type == "tie_slot") {
        feat_l = tie_slot_l;
        usable = max(0, min(ref_span, safe_cap) - feat_l - 2 * edge_hole_end_margin);
        n      = max(1, floor(usable / tie_slot_spacing + eps) + 1);
        half_a = ((n - 1) / 2) * tie_slot_spacing;
        lo_lim = (core_center - core_span / 2) + feat_l / 2 + 2.0 + half_a;
        hi_lim = (core_center + core_span / 2) - feat_l / 2 - 2.0 - half_a;
        c_pos  = min(max(ref_center + edge_hole_shift, lo_lim), hi_lim);

        for (i = [0 : n - 1]) {
            p = c_pos + (i - (n - 1) / 2) * tie_slot_spacing;
            if (is_horizontal) {
                translate([p, band_center_offset]) tie_slot_2d(tie_slot_l, tie_slot_w);
            } else {
                translate([band_center_offset, p]) rotate([0, 0, 90]) tie_slot_2d(tie_slot_l, tie_slot_w);
            }
        }
    }
}

// Non-joint edge features: both edge_hole_outer_wall & edge_hole_pals_gap are always live
module edge_features_2d() {
    ow = max(2.0, edge_hole_outer_wall);
    if (is_hole_edge(edge_top)) {
        cy = y_max - ow - edge_feat_w(edge_top) / 2;
        edge_band_cutouts_2d(edge_top, core_w, core_cx, grid_w, cy, true);
    }
    if (is_hole_edge(edge_bottom)) {
        cy = y_min + ow + edge_feat_w(edge_bottom) / 2;
        edge_band_cutouts_2d(edge_bottom, core_w, core_cx, grid_w, cy, true);
    }
    if (is_hole_edge(edge_left)) {
        cx = x_min + ow + edge_feat_w(edge_left) / 2;
        edge_band_cutouts_2d(edge_left, core_h, core_cy, grid_h, cx, false);
    }
    if (is_hole_edge(edge_right)) {
        cx = x_max - ow - edge_feat_w(edge_right) / 2;
        edge_band_cutouts_2d(edge_right, core_h, core_cy, grid_h, cx, false);
    }
}

// Complete 2D plate profile with all through-cutouts (except lap-joint bolts handled in 3D)
module plate_2d() {
    difference() {
        outer_profile_2d();
        molle_cutouts_2d();
        edge_features_2d();
    }
}

// 2D clearance around female lap-joint bolts (edges + bolted corners) for extended ribs
module female_joint_bolt_clearance_2d() {
    if (edge_right == "joint_female") {
        for (py = joint_bolt_positions(core_h, core_cy))
            translate([core_x_max + ext_right / 2, py]) circle(d = joint_rib_clear_d);
    }
    if (edge_left == "joint_female") {
        for (py = joint_bolt_positions(core_h, core_cy))
            translate([core_x_min - ext_left / 2, py]) circle(d = joint_rib_clear_d);
    }
    if (edge_top == "joint_female") {
        for (px = joint_bolt_positions(core_w, core_cx))
            translate([px, core_y_max + ext_top / 2]) circle(d = joint_rib_clear_d);
    }
    if (edge_bottom == "joint_female") {
        for (px = joint_bolt_positions(core_w, core_cx))
            translate([px, core_y_min - ext_bottom / 2]) circle(d = joint_rib_clear_d);
    }

    // Center bolt clearance on (female, female) corners in "bolted" mode
    if (joint_corner_style == "bolted") {
        if (edge_top == "joint_female" && edge_right == "joint_female")
            translate([core_x_max + ext_right / 2, core_y_max + ext_top / 2]) circle(d = joint_rib_clear_d);
        if (edge_top == "joint_female" && edge_left == "joint_female")
            translate([core_x_min - ext_left / 2, core_y_max + ext_top / 2]) circle(d = joint_rib_clear_d);
        if (edge_bottom == "joint_female" && edge_right == "joint_female")
            translate([core_x_max + ext_right / 2, core_y_min - ext_bottom / 2]) circle(d = joint_rib_clear_d);
        if (edge_bottom == "joint_female" && edge_left == "joint_female")
            translate([core_x_min - ext_left / 2, core_y_min - ext_bottom / 2]) circle(d = joint_rib_clear_d);
    }
}

// 2D corner relief mask when joint_corner_style == "relief" (used to clip ribs too)
module joint_corner_relief_2d() {
    if (joint_corner_style == "relief") {
        tol = joint_tolerance;
        if (is_joint(edge_top) && is_joint(edge_right))
            translate([core_x_max - tol, core_y_max - tol])
                square([ext_right + tol + eps, ext_top + tol + eps]);
        if (is_joint(edge_top) && is_joint(edge_left))
            translate([x_min - eps, core_y_max - tol])
                square([ext_left + tol + eps, ext_top + tol + eps]);
        if (is_joint(edge_bottom) && is_joint(edge_right))
            translate([core_x_max - tol, y_min - eps])
                square([ext_right + tol + eps, ext_bottom + tol + eps]);
        if (is_joint(edge_bottom) && is_joint(edge_left))
            translate([x_min - eps, y_min - eps])
                square([ext_left + tol + eps, ext_bottom + tol + eps]);
    }
}

// ============================================================================
// 3D Geometry Modules
// ============================================================================

// Fast chamfered plate extrusion using stepped offset() slices (NO minkowski)
module extrude_chamfered_plate() {
    mid_h = panel_thickness - eff_bot_ch - eff_top_ch;

    union() {
        if (eff_bot_ch > eps) {
            sh = eff_bot_ch / chamfer_steps;
            for (i = [0 : chamfer_steps - 1]) {
                d = -eff_bot_ch * (1 - (i + 0.5) / chamfer_steps);
                translate([0, 0, i * sh])
                    linear_extrude(height = sh + eps)
                        offset(delta = d)
                            children();
            }
        }

        translate([0, 0, eff_bot_ch])
            linear_extrude(height = mid_h + (eff_top_ch > eps ? eps : 0))
                children();

        if (eff_top_ch > eps) {
            sh = eff_top_ch / chamfer_steps;
            for (i = [0 : chamfer_steps - 1]) {
                d = -eff_top_ch * ((i + 0.5) / chamfer_steps);
                z0 = (panel_thickness - eff_top_ch) + i * sh;
                h_slice = sh + (i < chamfer_steps - 1 ? eps : 0);
                translate([0, 0, z0])
                    linear_extrude(height = h_slice)
                        offset(delta = d)
                            children();
            }
        }
    }
}

// Single lap-joint bolt hole + optional countersink or hex nut pocket
module joint_bolt_cutout_3d(x, y, is_male) {
    nut_depth = min(panel_thickness * 0.35, joint_screw_d * 0.55);
    cs_depth  = min(panel_thickness * 0.38, (joint_cs_head_d - joint_screw_d) / 2);

    pocket =
        (joint_nut_style == "through")     ? "none" :
        (joint_nut_style == "countersunk") ? "cs"   :
        (joint_nut_style == "hex_trap")    ? "hex"  :
        (joint_nut_style == "cs_and_hex")  ? (is_male ? "cs" : "hex") : "none";

    translate([x, y, 0]) {
        translate([0, 0, -eps])
            cylinder(d = joint_screw_d, h = panel_thickness + 2 * eps);

        if (pocket == "cs") {
            if (is_male) {
                translate([0, 0, -eps])
                    cylinder(d1 = joint_cs_head_d, d2 = joint_screw_d, h = cs_depth + eps);
            } else {
                translate([0, 0, panel_thickness - cs_depth])
                    cylinder(d1 = joint_screw_d, d2 = joint_cs_head_d, h = cs_depth + eps);
            }
        } else if (pocket == "hex") {
            if (is_male) {
                translate([0, 0, -eps])
                    cylinder(r = joint_nut_r_cir, h = nut_depth + eps, $fn = 6);
            } else {
                translate([0, 0, panel_thickness - nut_depth])
                    cylinder(r = joint_nut_r_cir, h = nut_depth + eps, $fn = 6);
            }
        }
    }
}

// Subtract half-thickness lap-joint steps, bolt holes & corner relief/lock bolts
module lap_joint_cutouts_3d() {
    half_t = panel_thickness / 2;

    if (is_joint(edge_right)) {
        is_m = (edge_right == "joint_male");
        z_cut_start = is_m ? (half_t - joint_tolerance / 2) : -eps;
        z_cut_h     = is_m ? (panel_thickness - z_cut_start + eps) : (half_t + joint_tolerance / 2 + eps);
        translate([core_x_max - joint_tolerance, y_min - eps, z_cut_start])
            cube([ext_right + joint_tolerance + 2 * eps, outer_h + 2 * eps, z_cut_h]);
        for (py = joint_bolt_positions(core_h, core_cy))
            joint_bolt_cutout_3d(core_x_max + ext_right / 2, py, is_m);
    }

    if (is_joint(edge_left)) {
        is_m = (edge_left == "joint_male");
        z_cut_start = is_m ? (half_t - joint_tolerance / 2) : -eps;
        z_cut_h     = is_m ? (panel_thickness - z_cut_start + eps) : (half_t + joint_tolerance / 2 + eps);
        translate([x_min - eps, y_min - eps, z_cut_start])
            cube([ext_left + joint_tolerance + 2 * eps, outer_h + 2 * eps, z_cut_h]);
        for (py = joint_bolt_positions(core_h, core_cy))
            joint_bolt_cutout_3d(core_x_min - ext_left / 2, py, is_m);
    }

    if (is_joint(edge_top)) {
        is_m = (edge_top == "joint_male");
        z_cut_start = is_m ? (half_t - joint_tolerance / 2) : -eps;
        z_cut_h     = is_m ? (panel_thickness - z_cut_start + eps) : (half_t + joint_tolerance / 2 + eps);
        translate([x_min - eps, core_y_max - joint_tolerance, z_cut_start])
            cube([outer_w + 2 * eps, ext_top + joint_tolerance + 2 * eps, z_cut_h]);
        for (px = joint_bolt_positions(core_w, core_cx))
            joint_bolt_cutout_3d(px, core_y_max + ext_top / 2, is_m);
    }

    if (is_joint(edge_bottom)) {
        is_m = (edge_bottom == "joint_male");
        z_cut_start = is_m ? (half_t - joint_tolerance / 2) : -eps;
        z_cut_h     = is_m ? (panel_thickness - z_cut_start + eps) : (half_t + joint_tolerance / 2 + eps);
        translate([x_min - eps, y_min - eps, z_cut_start])
            cube([outer_w + 2 * eps, ext_bottom + joint_tolerance + 2 * eps, z_cut_h]);
        for (px = joint_bolt_positions(core_w, core_cx))
            joint_bolt_cutout_3d(px, core_y_min - ext_bottom / 2, is_m);
    }

    // Adjacent joint-corner handling
    if (joint_corner_style == "relief") {
        translate([0, 0, -eps])
            linear_extrude(height = panel_thickness + 2 * eps)
                joint_corner_relief_2d();
    } else if (joint_corner_style == "bolted") {
        // Add shared center lock bolt on same-gender (M+M or F+F) overlap corners
        if (is_joint(edge_top) && edge_top == edge_right)
            joint_bolt_cutout_3d(core_x_max + ext_right / 2, core_y_max + ext_top / 2, edge_top == "joint_male");
        if (is_joint(edge_top) && edge_top == edge_left)
            joint_bolt_cutout_3d(core_x_min - ext_left / 2, core_y_max + ext_top / 2, edge_top == "joint_male");
        if (is_joint(edge_bottom) && edge_bottom == edge_right)
            joint_bolt_cutout_3d(core_x_max + ext_right / 2, core_y_min - ext_bottom / 2, edge_bottom == "joint_male");
        if (is_joint(edge_bottom) && edge_bottom == edge_left)
            joint_bolt_cutout_3d(core_x_min - ext_left / 2, core_y_min - ext_bottom / 2, edge_bottom == "joint_male");
    }
}

// ============================================================================
// Parametric Top (+Z) Stiffening Ribs
// ============================================================================

// 2D cross-section of a single straight rib (X = width, Y = height starting at -eps)
module rib_section_2d(w, h) {
    if (rib_profile == "triangle") {
        polygon([
            [-w / 2, -eps],
            [ w / 2, -eps],
            [ 0,      h]
        ]);
    } else if (rib_profile == "chamfer_rect") {
        ch = min(max(0.1, rib_top_chamfer), w * 0.45, h * 0.85);
        polygon([
            [-w / 2,      -eps],
            [ w / 2,      -eps],
            [ w / 2,       h - ch],
            [ w / 2 - ch,  h],
            [-w / 2 + ch,  h],
            [-w / 2,       h - ch]
        ]);
    } else { // "trapezoid"
        tw = max(0.4, w * min(max(0.1, rib_top_ratio), 0.98));
        polygon([
            [-w / 2,  -eps],
            [ w / 2,  -eps],
            [ tw / 2,  h],
            [-tw / 2,  h]
        ]);
    }
}

// Single 3D profiled rib along X-axis with independent left/right end-taper control
module profiled_rib_x_3d(len, w, h, taper_neg, taper_pos) {
    if (len > 1.0 && w > 0.5 && h > eps) {
        t_neg = (taper_neg && rib_end_taper > eps) ? min(rib_end_taper, len * 0.45) : 0;
        t_pos = (taper_pos && rib_end_taper > eps) ? min(rib_end_taper, len * 0.45) : 0;

        if (t_neg > eps || t_pos > eps) {
            intersection() {
                rotate([90, 0, 90])
                    linear_extrude(height = len, center = true)
                        rib_section_2d(w, h);
                rotate([90, 0, 0])
                    linear_extrude(height = w + 2.0, center = true)
                        polygon([
                            [-len / 2,         -2 * eps],
                            [ len / 2,         -2 * eps],
                            [ len / 2 - t_pos,  h + 2 * eps],
                            [-len / 2 + t_neg,  h + 2 * eps]
                        ]);
            }
        } else {
            rotate([90, 0, 90])
                linear_extrude(height = len, center = true)
                    rib_section_2d(w, h);
        }
    }
}

// Continuous closed-loop rounded frame rib (zero corner stress-concentration notches)
module continuous_frame_rib_3d(outer_fw, outer_fh, w, h, fr) {
    if (outer_fw > 2 * w + 2 && outer_fh > 2 * w + 2 && w > 0.5 && h > eps) {
        inner_r = max(1.0, fr - w);
        if (rib_profile == "chamfer_rect") {
            ch = min(max(0.1, rib_top_chamfer), w * 0.45, h * 0.85);
            body_h = h - ch;
            steps = max(3, chamfer_steps);
            sh = ch / steps;
            union() {
                translate([0, 0, -eps])
                    linear_extrude(height = body_h + 2 * eps)
                        difference() {
                            rounded_rect_2d(outer_fw, outer_fh, fr);
                            rounded_rect_2d(outer_fw - 2 * w, outer_fh - 2 * w, inner_r);
                        }
                for (i = [0 : steps - 1]) {
                    d = -ch * ((i + 0.5) / steps);
                    translate([0, 0, body_h + i * sh])
                        linear_extrude(height = sh + (i < steps - 1 ? eps : 0))
                            offset(delta = d)
                                difference() {
                                    rounded_rect_2d(outer_fw, outer_fh, fr);
                                    rounded_rect_2d(outer_fw - 2 * w, outer_fh - 2 * w, inner_r);
                                }
                }
            }
        } else {
            max_inset = (rib_profile == "triangle")
                ? (w * 0.48)
                : ((w - max(0.4, w * min(max(0.1, rib_top_ratio), 0.98))) / 2);
            steps = max(6, round(h / 0.4));
            sh = h / steps;
            union() {
                for (i = [0 : steps - 1]) {
                    d = -max_inset * ((i + 0.5) / steps);
                    z0 = (i == 0) ? -eps : i * sh;
                    hz = sh + (i == 0 ? 2 * eps : (i < steps - 1 ? eps : 0));
                    translate([0, 0, z0])
                        linear_extrude(height = hz)
                            offset(delta = d)
                                difference() {
                                    rounded_rect_2d(outer_fw, outer_fh, fr);
                                    rounded_rect_2d(outer_fw - 2 * w, outer_fh - 2 * w, inner_r);
                                }
                }
            }
        }
    }
}

// Full +Z stiffening rib assembly, safely clipped to solid plate & female joint bolt clearance
module back_ribs_3d() {
    if (enable_back_ribs && rib_height > eps && rib_width > eps) {
        inset = eff_top_ch + 0.4;

        // Safe clamped base widths
        avail_perim_x = min(core_x_max - grid_w / 2, -grid_w / 2 - core_x_min);
        avail_perim_y = min(core_y_max - grid_h / 2, -grid_h / 2 - core_y_min);
        w_perim = min(rib_width, max(2.0, min(avail_perim_x, avail_perim_y) - eff_top_ch - 1.2));
        w_x_bar = min(rib_width, max(2.0, eff_bar_y - 2 * eff_top_ch - 0.4));
        w_y_bar = min(rib_width, max(2.0, eff_bar_x - 2 * eff_top_ch - 0.4));

        // Perimeter frame anchored cleanly around the MOLLE grid (clear of tie_slot bands)
        grid_clear_x  = grid_w / 2 + slot_clearance / 2 + eff_top_ch + 0.5;
        grid_clear_y  = grid_h / 2 + slot_clearance / 2 + eff_top_ch + 0.5;
        frame_outer_w = min(2 * min(core_x_max, -core_x_min) - 2 * inset, 2 * (grid_clear_x + w_perim));
        frame_outer_h = min(2 * min(core_y_max, -core_y_min) - 2 * inset, 2 * (grid_clear_y + w_perim));
        frame_r       = min(max(2.0, slot_corner_r + w_perim * 0.6), w_perim * 1.5);

        use_closed_frame = (perimeter_rib_mode == "full_frame") ||
                           (perimeter_rib_mode == "follow_dir" && rib_direction == "xy");

        // Extension flags onto joint_female lap-joint flanges (flush with +Z back face)
        ext_rib_left   = rib_extend_to_joint && (edge_left   == "joint_female");
        ext_rib_right  = rib_extend_to_joint && (edge_right  == "joint_female");
        ext_rib_bottom = rib_extend_to_joint && (edge_bottom == "joint_female");
        ext_rib_top    = rib_extend_to_joint && (edge_top    == "joint_female");

        // X-axis rib endpoints (left to right)
        rx_min = ext_rib_left  ? (x_min + inset) : (use_closed_frame ? (-frame_outer_w / 2 + w_perim * 0.5) : (core_x_min + inset));
        rx_max = ext_rib_right ? (x_max - inset) : (use_closed_frame ? ( frame_outer_w / 2 - w_perim * 0.5) : (core_x_max - inset));
        rx_mid = (rx_min + rx_max) / 2;
        rx_len = max(0, rx_max - rx_min);

        // Y-axis rib endpoints (bottom to top)
        ry_min = ext_rib_bottom ? (y_min + inset) : (use_closed_frame ? (-frame_outer_h / 2 + w_perim * 0.5) : (core_y_min + inset));
        ry_max = ext_rib_top    ? (y_max - inset) : (use_closed_frame ? ( frame_outer_h / 2 - w_perim * 0.5) : (core_y_max - inset));
        ry_mid = (ry_min + ry_max) / 2;
        ry_len = max(0, ry_max - ry_min);

        // Free-end taper flags (omit taper where rib fuses into closed frame)
        taper_x_neg = rib_end_chamfer && (!use_closed_frame || ext_rib_left);
        taper_x_pos = rib_end_chamfer && (!use_closed_frame || ext_rib_right);
        taper_y_neg = rib_end_chamfer && (!use_closed_frame || ext_rib_bottom);
        taper_y_pos = rib_end_chamfer && (!use_closed_frame || ext_rib_top);

        // Allowed 2D clipping box (expands onto female joint flanges when enabled, stays clear of male flanges)
        clip_x_min = ext_rib_left   ? (x_min + 0.25) : (core_x_min + 0.25);
        clip_x_max = ext_rib_right  ? (x_max - 0.25) : (core_x_max - 0.25);
        clip_y_min = ext_rib_bottom ? (y_min + 0.25) : (core_y_min + 0.25);
        clip_y_max = ext_rib_top    ? (y_max - 0.25) : (core_y_max - 0.25);

        // Available internal bar positions
        x_bar_ys = (molle_style == "lasercut_slit")
            ? [for (r = [0 : calc_rows - 1]) (r - (calc_rows - 1) / 2) * pitch_y]
            : (calc_rows >= 2
                ? [for (r = [0 : calc_rows - 2]) (r - (calc_rows - 2) / 2) * pitch_y]
                : []);

        y_bar_xs = (calc_cols >= 2)
            ? [for (c = [0 : calc_cols - 2]) (c - (calc_cols - 2) / 2) * pitch_x]
            : [];

        sel_x_idx = (rib_direction == "x" || rib_direction == "xy")
            ? pick_indices(len(x_bar_ys), rib_count_x) : [];
        sel_y_idx = (rib_direction == "y" || rib_direction == "xy")
            ? pick_indices(len(y_bar_xs), rib_count_y) : [];

        translate([0, 0, panel_thickness])
            intersection() {
                translate([0, 0, -2 * eps])
                    linear_extrude(height = rib_height + 4 * eps)
                        difference() {
                            intersection() {
                                offset(delta = -(eff_top_ch + 0.15)) plate_2d();
                                translate([clip_x_min, clip_y_min])
                                    square([clip_x_max - clip_x_min, clip_y_max - clip_y_min]);
                            }
                            female_joint_bolt_clearance_2d();
                            joint_corner_relief_2d();
                        }

                union() {
                    if (use_closed_frame) {
                        continuous_frame_rib_3d(frame_outer_w, frame_outer_h, w_perim, rib_height, frame_r);
                    } else if (perimeter_rib_mode == "follow_dir") {
                        if (rib_direction == "x") {
                            py_off = frame_outer_h / 2 - w_perim / 2;
                            translate([rx_mid,  py_off, 0]) profiled_rib_x_3d(rx_len, w_perim, rib_height, rib_end_chamfer, rib_end_chamfer);
                            translate([rx_mid, -py_off, 0]) profiled_rib_x_3d(rx_len, w_perim, rib_height, rib_end_chamfer, rib_end_chamfer);
                        } else if (rib_direction == "y") {
                            px_off = frame_outer_w / 2 - w_perim / 2;
                            translate([ px_off, ry_mid, 0]) rotate([0, 0, 90]) profiled_rib_x_3d(ry_len, w_perim, rib_height, rib_end_chamfer, rib_end_chamfer);
                            translate([-px_off, ry_mid, 0]) rotate([0, 0, 90]) profiled_rib_x_3d(ry_len, w_perim, rib_height, rib_end_chamfer, rib_end_chamfer);
                        }
                    }

                    for (idx = sel_x_idx) {
                        translate([rx_mid, x_bar_ys[idx], 0])
                            profiled_rib_x_3d(rx_len, w_x_bar, rib_height, taper_x_neg, taper_x_pos);
                    }

                    for (idx = sel_y_idx) {
                        translate([y_bar_xs[idx], ry_mid, 0])
                            rotate([0, 0, 90])
                                profiled_rib_x_3d(ry_len, w_y_bar, rib_height, taper_y_neg, taper_y_pos);
                    }
                }
            }
    }
}

// ============================================================================
// Main Assembly
// ============================================================================
module moto_molle_panel() {
    union() {
        difference() {
            extrude_chamfered_plate() plate_2d();
            lap_joint_cutouts_3d();
        }
        back_ribs_3d();
    }
}

moto_molle_panel();
