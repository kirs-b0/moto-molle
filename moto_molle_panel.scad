// ============================================================================
// MotoMOLLE - Parametric Motorcycle & Vehicle MOLLE/PALS Panel & Insert System
// ============================================================================
// Pure native OpenSCAD (zero external dependencies).
// Compatible with OpenSCAD 2021.01+, MakerWorld Parametric Model Maker,
// and openscad-wasm web customizers.
//
// License: MIT (or CC0 1.0 - adjust before publishing)
// Print Orientation: Flat front face down on build plate (Z = 0),
//                    back stiffening ribs facing up (+Z), no supports needed
//                    for standard/male panels or any slot insert style.
// ============================================================================

/* [0. Output Selection] */
// Select which part(s) to generate (Insert auto-links to all Panel slot & thickness params)
render_mode = "panel"; // [panel:MOLLE Panel Only, insert:MOLLE Slot Insert Only, both_plate:Panel + Insert Side-by-Side]

/* [1. Overall Dimensions] */
// Size calculation mode
size_mode = "grid"; // [grid:By MOLLE Grid Count, fixed:Fit Inside Target mm]
// Number of MOLLE columns (used in "grid" mode, or in "fixed" mode when fixed_lock_grid = true)
cols = 5; // [1:1:12]
// Number of MOLLE rows (used in "grid" mode, or in "fixed" mode when fixed_lock_grid = true)
rows = 4; // [1:1:12]
// Target width in mm (used in "fixed" mode; defines core tile width when joint_sizing_mode = "extend_outer")
target_width = 220; // [60:1:500]
// Target height in mm (used in "fixed" mode; defines core tile height when joint_sizing_mode = "extend_outer")
target_height = 180; // [60:1:500]
// [fixed] Lock MOLLE grid to cols x rows inside target size (prevents slot-count jumps during multi-tile splicing)
fixed_lock_grid = false;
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
// [tie_combo] Inter-row strap / zip-tie slot width (mm, auto-clamped to keep >=4mm bar)
combo_slot_width = 4.0; // [2.0:0.5:10.0]
// [tie_combo] Inter-row strap / zip-tie slot length (mm)
combo_slot_length = 16.0; // [6.0:1.0:38.0]
// [tie_combo] Number of secondary slots per column (1 = centered strap slot, 2 = paired zip-tie slots)
combo_slot_per_col = 1; // [1:1:2]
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
// How lap-joint flanges affect fixed target_width / target_height
joint_sizing_mode = "extend_outer"; // [extend_outer:Extend Outward (Preserve Core & MOLLE Grid), fit_inside:Fit Inside Target Size (Strict Print-Bed Limit)]
// Overlap flange width for male/female tiling edges (mm)
joint_overlap = 14.0; // [10.0:0.5:25.0]
// Same-gender (M+M / F+F) adjacent joint corner handling (mixed M+F corners auto-clear)
joint_corner_style = "relief"; // [relief:Corner Relief Cutout (Universal), bolted:Bolted Overlap Corner (2x2 Center Lock)]
// Bolt clearance hole diameter (mm) - 4.3 for M4, 5.3 for M5
joint_screw_d = 4.3; // [3.2:0.1:6.5]
// Bolt distribution reference along joint edges (pals guarantees 100% alignment across mixed-edge tiles)
joint_bolt_span_ref = "pals"; // [pals:Align to PALS Grid (Guaranteed Multi-Tile Match), core:Align to Core Edge Span]
// Center-to-center spacing of joint bolts along edge (mm)
joint_screw_spacing = 40.0; // [20.0:1.0:80.0]
// Fastener pocket style on lap-joint flanges
joint_nut_style = "cs_and_hex"; // [through:Plain Through-Hole, countersunk:Countersunk Outer Face, hex_trap:Hex Nut Trap Outer Face, cs_and_hex:Male Countersunk + Female Hex Trap]
// Clearance between male and female lap-joint mating surfaces (mm)
joint_tolerance = 0.25; // [0.05:0.05:0.6]

/* [6. Corners & Chamfers] */
// Global default outer corner profile
corner_style = "round"; // [round:Rounded, chamfer:45-deg Chamfered, square:Square]
// Top-Left corner override (auto = follow global, square if touching a joint edge)
corner_tl = "auto"; // [auto:Auto (Follow Global), round:Rounded, chamfer:45-deg Chamfered, square:Square]
// Top-Right corner override
corner_tr = "auto"; // [auto:Auto (Follow Global), round:Rounded, chamfer:45-deg Chamfered, square:Square]
// Bottom-Left corner override
corner_bl = "auto"; // [auto:Auto (Follow Global), round:Rounded, chamfer:45-deg Chamfered, square:Square]
// Bottom-Right corner override
corner_br = "auto"; // [auto:Auto (Follow Global), round:Rounded, chamfer:45-deg Chamfered, square:Square]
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

/* [8. MOLLE Slot Insert (Linked to Panel)] */
// Insert mounting / retention mechanism
insert_mount_style = "drop_in"; // [drop_in:Drop-In Backplate (Bolted), clamp_both:Two-Piece Clamp (Front + Back), snap_fit:Snap-Fit Compliant Clips]
// Number of MOLLE columns spanned by the insert (2+ prevents rotation under heavy load)
insert_span_cols = 1; // [1:1:3]
// Per-side fit clearance between insert boss and panel MOLLE opening (mm)
insert_clearance = 0.3; // [0.05:0.05:1.0]
// Thickness of backing / clamping flange plate (mm)
insert_base_thickness = 3.0; // [1.5:0.5:8.0]
// Flange overhang beyond the MOLLE opening on each side (mm, auto-clamped if insert_clamp_to_pitch = true)
insert_flange_margin = 3.5; // [1.5:0.5:12.0]
// Clamp flange width/height inside pitch_x x pitch_y so adjacent inserts never collide
insert_clamp_to_pitch = true;
// Minimum total clearance gap between two adjacent insert flanges (mm)
insert_neighbor_gap = 0.6; // [0.2:0.1:2.0]
// Extra standoff height proud of the panel face (0 = flush/clamping, >0 = raised mount pad, mm)
insert_extra_height = 0.0; // [0.0:0.5:25.0]
// Clamping recess under panel_thickness when extra_height = 0 so bolts pinch the panel tight (mm)
insert_clamp_gap = 0.25; // [0.0:0.05:1.0]
// Linked avoidance when panel back stiffening ribs are enabled
insert_rib_clearance = "auto"; // [auto:Auto Avoid Back Ribs, over_rib:Snap Over Rib Height, off:Off (Flat / Rib-Free Slot)]
// Per-side clearance for backplate rib relief channels (mm)
insert_rib_gap = 0.35; // [0.15:0.05:1.0]
// [snap_fit] Snap-fit clip axis (auto avoids active rib direction)
insert_snap_axis = "auto"; // [auto:Auto (Avoid Rib Axis), x:X-Axis Only (±X Ends), y:Y-Axis Only (±Y Sides), xy:4-Way (±X & ±Y)]
// [snap_fit] Retention barb overhang per side (mm)
insert_snap_hook = 1.1; // [0.6:0.1:2.5]
// [snap_fit] Extra Z clearance above panel thickness before barb flares out (ensures clean latch, mm)
insert_snap_z_clearance = 0.35; // [0.0:0.05:2.0]
// Mounting hole type on the insert
insert_hole_type = "hex_nut"; // [none:Solid Blank (No Holes), through:Through-Hole, countersunk:Countersunk, hex_nut:Hex Nut Trap, heat_set:Heat-Set Insert Bore]
// Which face holds the hex nut / countersink / heat-set pocket (auto = standard orientation)
insert_hole_side = "auto"; // [auto:Auto (Default), boss_side:Boss / Clip Side (+Z), flange_side:Flange Side (Z=0)]
// Bolt clearance hole diameter (mm) - 3.3 for M3, 4.3 for M4, 5.3 for M5
insert_hole_d = 4.3; // [2.2:0.1:10.0]
// [heat_set] Brass heat-set insert bore diameter (mm) - 4.6 for M3, 5.6 for M4, 6.4 for M5
insert_heatset_d = 5.6; // [3.0:0.1:10.0]
// [heat_set] Heat-set bore depth from top face (mm)
insert_heatset_depth = 6.0; // [2.0:0.5:15.0]
// Number of mounting holes along X (1 = centered, 2 = symmetric pair)
insert_hole_count = 1; // [1:1:2]
// Center-to-center spacing when insert_hole_count = 2 (mm)
insert_hole_spacing = 16.0; // [8.0:0.5:80.0]

/* [9. Quality] */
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

// Resolve per-corner style (double-joint corners stay square for joint_corner_style)
function resolve_corner_style(override, edge_a, edge_b) =
    (is_joint(edge_a) && is_joint(edge_b)) ? "square" :
    (override != "auto")                   ? override :
    (is_joint(edge_a) || is_joint(edge_b)) ? "square" :
                                             corner_style;

// Core border from PALS grid outer edge to core board edge (excluding lap-joint flange)
function core_min_border(edge, base_margin) =
    is_hole_edge(edge) ? (max(2.5, edge_hole_pals_gap) + edge_feat_w(edge) + max(2.0, edge_hole_outer_wall)) :
                         base_margin;

// Symmetrically pick k unique indices from [0 .. m-1] (k < 0 means all)
function pick_indices(m, k) =
    (m <= 0 || k == 0) ? [] :
    (k < 0 || k >= m)  ? [for (i = [0 : m - 1]) i] :
    (k == 1)           ? [floor((m - 1) / 2)] :
                         [for (i = [0 : k - 1]) round(i * (m - 1) / (k - 1))];

core_border_top    = core_min_border(edge_top,    min_margin_y);
core_border_bottom = core_min_border(edge_bottom, min_margin_y);
core_border_left   = core_min_border(edge_left,   min_margin_x);
core_border_right  = core_min_border(edge_right,  min_margin_x);

ext_top    = is_joint(edge_top)    ? joint_overlap : 0;
ext_bottom = is_joint(edge_bottom) ? joint_overlap : 0;
ext_left   = is_joint(edge_left)   ? joint_overlap : 0;
ext_right  = is_joint(edge_right)  ? joint_overlap : 0;

min_border_top    = core_border_top    + ext_top;
min_border_bottom = core_border_bottom + ext_bottom;
min_border_left   = core_border_left   + ext_left;
min_border_right  = core_border_right  + ext_right;

// Effective pitch & opening dimensions per MOLLE style
eff_slot_w = slot_width + slot_clearance;
eff_slot_h = (molle_style == "lasercut_slit") ? (slit_height + slot_clearance) : (slot_height + slot_clearance);

pitch_x = slot_width + bar_width_x;
pitch_y = (molle_style == "lasercut_slit") ? slit_pitch_y : (slot_height + bar_width_y);

// Solid bar width between rows/cols (used for rib & combo-slot width clamping)
eff_bar_y = (molle_style == "lasercut_slit") ? (slit_pitch_y - eff_slot_h) : (bar_width_y - slot_clearance);
eff_bar_x = bar_width_x - slot_clearance;

// In lasercut_slit mode, `rows` straps require `rows + 1` rows of slits
function raw_grid_w(c) = c * pitch_x - bar_width_x;
function raw_grid_h(r) = (molle_style == "lasercut_slit")
    ? (r * pitch_y + slit_height)
    : (r * pitch_y - bar_width_y);

// Resolve effective column & row counts
// In "extend_outer" mode, target_width/height define the core tile size so lap-joint flanges extend outward
// without shrinking the MOLLE grid or desynchronizing multi-tile seams.
avail_grid_w = (joint_sizing_mode == "extend_outer")
    ? (target_width  - core_border_left   - core_border_right)
    : (target_width  - min_border_left    - min_border_right);
avail_grid_h = (joint_sizing_mode == "extend_outer")
    ? (target_height - core_border_bottom - core_border_top)
    : (target_height - min_border_bottom  - min_border_top);

calc_cols = (size_mode == "fixed" && !fixed_lock_grid)
    ? max(1, floor((avail_grid_w + bar_width_x + eps) / pitch_x))
    : max(1, floor(cols));

calc_rows = (size_mode == "fixed" && !fixed_lock_grid)
    ? max(1, (molle_style == "lasercut_slit")
        ? floor((avail_grid_h - slit_height + eps) / pitch_y)
        : floor((avail_grid_h + bar_width_y + eps) / pitch_y))
    : max(1, floor(rows));

grid_w = raw_grid_w(calc_cols);
grid_h = raw_grid_h(calc_rows);

min_core_w  = grid_w + core_border_left  + core_border_right;
min_core_h  = grid_h + core_border_bottom + core_border_top;
min_outer_w = min_core_w + ext_left   + ext_right;
min_outer_h = min_core_h + ext_bottom + ext_top;

outer_w = (size_mode == "fixed")
    ? ((joint_sizing_mode == "extend_outer")
        ? (max(target_width,  min_core_w) + ext_left + ext_right)
        : max(target_width,   min_outer_w))
    : min_outer_w;
outer_h = (size_mode == "fixed")
    ? ((joint_sizing_mode == "extend_outer")
        ? (max(target_height, min_core_h) + ext_bottom + ext_top)
        : max(target_height,  min_outer_h))
    : min_outer_h;

// Core area (everything inside lap-joint flanges):
// Keep symmetrically centered at [0, 0] whenever slack absorbs asymmetric edge borders (e.g. tie_slot vs joint).
eff_core_w = outer_w - ext_left - ext_right;
eff_core_h = outer_h - ext_bottom - ext_top;

core_x_min = (eff_core_w / 2 >= grid_w / 2 + max(core_border_left, core_border_right))
    ? (-eff_core_w / 2)
    : ((grid_w / 2 + core_border_left > eff_core_w / 2)
        ? (-grid_w / 2 - core_border_left)
        : ( grid_w / 2 + core_border_right - eff_core_w));
core_x_max = core_x_min + eff_core_w;

core_y_min = (eff_core_h / 2 >= grid_h / 2 + max(core_border_bottom, core_border_top))
    ? (-eff_core_h / 2)
    : ((grid_h / 2 + core_border_bottom > eff_core_h / 2)
        ? (-grid_h / 2 - core_border_bottom)
        : ( grid_h / 2 + core_border_top - eff_core_h));
core_y_max = core_y_min + eff_core_h;

// Full panel bounding box (MOLLE grid stays centered at [0, 0])
x_min = core_x_min - ext_left;
x_max = core_x_max + ext_right;
y_min = core_y_min - ext_bottom;
y_max = core_y_max + ext_top;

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
function joint_bolt_positions(span, center_pos, end_pad = joint_screw_d * 3) =
    let(
        usable = max(0, span - end_pad),
        n      = max(2, floor(usable / joint_screw_spacing) + 1),
        step   = (n > 1) ? min(joint_screw_spacing, usable / (n - 1)) : 0
    )
    [for (i = [0 : n - 1]) center_pos + (i - (n - 1) / 2) * step];

// Single source of truth for X/Y lap-joint bolt coordinates (shared by cutouts & rib clearances)
function joint_bolt_xs() =
    (joint_bolt_span_ref == "pals")
        ? joint_bolt_positions(grid_w, 0, joint_screw_d * 2)
        : joint_bolt_positions(core_w, core_cx, joint_screw_d * 3);

function joint_bolt_ys() =
    (joint_bolt_span_ref == "pals")
        ? joint_bolt_positions(grid_h, 0, joint_screw_d * 2)
        : joint_bolt_positions(core_h, core_cy, joint_screw_d * 3);

// Linked MOLLE Slot Insert derived dimensions
ins_cols     = max(1, floor(insert_span_cols));
ins_boss_w   = max(4.0, eff_slot_w - 2 * insert_clearance);
ins_boss_h   = max(3.0, eff_slot_h - 2 * insert_clearance);
ins_boss_r   = max(0.4, slot_corner_r - insert_clearance);
ins_eff_margin_x = insert_clamp_to_pitch
    ? min(insert_flange_margin, max(1.0, (eff_bar_x - insert_neighbor_gap) / 2))
    : insert_flange_margin;
ins_eff_margin_y = insert_clamp_to_pitch
    ? min(insert_flange_margin, max(1.0, (eff_bar_y - insert_neighbor_gap) / 2))
    : insert_flange_margin;
ins_flange_w = (ins_cols - 1) * pitch_x + eff_slot_w + 2 * ins_eff_margin_x;
ins_flange_h = eff_slot_h + 2 * ins_eff_margin_y;
ins_flange_r = min(max(1.5, slot_corner_r + min(ins_eff_margin_x, ins_eff_margin_y) * 0.5), min(ins_flange_w, ins_flange_h) / 2 - eps);

// Linked back-rib avoidance calculations for inserts
ins_ribs_active = enable_back_ribs && (rib_height > eps) && (rib_width > eps) && (insert_rib_clearance != "off");
ins_has_x_rib   = ins_ribs_active && (rib_direction == "x" || rib_direction == "xy" || perimeter_rib_mode == "full_frame");
ins_has_y_rib   = ins_ribs_active && (rib_direction == "y" || rib_direction == "xy" || perimeter_rib_mode == "full_frame");
ins_w_x_bar     = min(rib_width, max(2.0, eff_bar_y - 2 * eff_top_ch - 0.4));
ins_w_y_bar     = min(rib_width, max(2.0, eff_bar_x - 2 * eff_top_ch - 0.4));
ins_back_base_h = (ins_ribs_active && insert_rib_clearance == "auto")
    ? max(insert_base_thickness, rib_height + insert_rib_gap + 1.6)
    : insert_base_thickness;

ins_eff_snap_axis = (insert_snap_axis != "auto")
    ? insert_snap_axis
    : ((ins_ribs_active && insert_rib_clearance == "auto" && rib_direction == "y") ? "y" : "x");
ins_shoulder_x  = max(0, (eff_bar_x - ins_w_y_bar) / 2 - 0.25);
ins_shoulder_y  = max(0, (eff_bar_y - ins_w_x_bar) / 2 - 0.25);
ins_snap_z_span = (ins_ribs_active && insert_rib_clearance == "over_rib")
    ? (panel_thickness + rib_height)
    : panel_thickness;
ins_eff_hook_x  = (ins_ribs_active && insert_rib_clearance == "auto" && ins_has_y_rib && ins_shoulder_x >= 0.5)
    ? min(insert_snap_hook, ins_shoulder_x)
    : insert_snap_hook;
ins_eff_hook_y  = (ins_ribs_active && insert_rib_clearance == "auto" && ins_has_x_rib && ins_shoulder_y >= 0.5)
    ? min(insert_snap_hook, ins_shoulder_y)
    : insert_snap_hook;

// Diagnostic info in OpenSCAD console
echo(str("MotoMOLLE | Render: ", render_mode, " | Mode: ", size_mode, " | Style: ", molle_style));
echo(str("MotoMOLLE | Grid: ", calc_cols, " cols x ", calc_rows, " rows | Core: ", core_w, " x ", core_h, " mm | Outer (w/ joints): ", outer_w, " x ", outer_h, " x ", panel_thickness, " mm"));
if (render_mode != "panel") {
    echo(str("MotoMOLLE | Insert: ", insert_mount_style, " (", ins_cols, " col, rib_clear=", insert_rib_clearance,
             (insert_mount_style == "snap_fit" ? str(", snap_axis=", ins_eff_snap_axis) : ""),
             ") | Boss: ", ins_boss_w, " x ", ins_boss_h, " mm | Flange: ", ins_flange_w, " x ", ins_flange_h, " mm (margins ", ins_eff_margin_x, "/", ins_eff_margin_y, " mm)"));
    if (ins_flange_w > ins_cols * pitch_x - eps || ins_flange_h > pitch_y - eps) {
        echo("WARNING: Insert flange exceeds pitch_x/pitch_y! Enable insert_clamp_to_pitch or reduce insert_flange_margin to avoid neighbor collision.");
    }
    if (insert_mount_style == "snap_fit" && ins_ribs_active && insert_rib_clearance == "auto") {
        if ((ins_eff_snap_axis == "x" || ins_eff_snap_axis == "xy") && ins_has_y_rib && ins_shoulder_x < 0.5) {
            echo("WARNING: Y-rib leaves <0.5mm flat shoulder for ±X snap clips. Switch insert_snap_axis to 'y' or insert_rib_clearance to 'over_rib'.");
        }
        if ((ins_eff_snap_axis == "y" || ins_eff_snap_axis == "xy") && ins_has_x_rib && ins_shoulder_y < 0.5) {
            echo("WARNING: X-rib leaves <0.5mm flat shoulder for ±Y snap clips. Switch insert_snap_axis to 'x' or insert_rib_clearance to 'over_rib'.");
        }
    }
}
if (size_mode == "fixed" && (
    (joint_sizing_mode == "extend_outer" && (target_width < min_core_w - eps || target_height < min_core_h - eps)) ||
    (joint_sizing_mode == "fit_inside"   && (target_width < min_outer_w - eps || target_height < min_outer_h - eps))
)) {
    echo(str("WARNING: target_width/height too small for 1x1 grid + borders. Expanded to Core ", core_w, " x ", core_h, " mm (Outer ", outer_w, " x ", outer_h, " mm)."));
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
// Core 2D Geometry Modules (Panel)
// ============================================================================

// Outer panel silhouette with independent 4-corner overrides
module outer_profile_2d() {
    cr = min(max(0, corner_radius), min(outer_w, outer_h) / 2 - 1);

    st_bl = resolve_corner_style(corner_bl, edge_bottom, edge_left);
    st_br = resolve_corner_style(corner_br, edge_bottom, edge_right);
    st_tr = resolve_corner_style(corner_tr, edge_top,    edge_right);
    st_tl = resolve_corner_style(corner_tl, edge_top,    edge_left);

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

        // Parametric secondary strap / zip-tie slots in horizontal bars (tie_combo)
        if (molle_style == "tie_combo" && calc_rows >= 2 && eff_bar_y >= 6.0) {
            zt_w = min(max(1.5, combo_slot_width), eff_bar_y - 4.0);
            for (c = [0 : calc_cols - 1]) {
                cx = (c - (calc_cols - 1) / 2) * pitch_x;
                for (r = [0 : calc_rows - 2]) {
                    hy = (r - (calc_rows - 2) / 2) * pitch_y;
                    if (combo_slot_per_col == 2) {
                        bridge = max(4.0, eff_slot_w * 0.22);
                        max_l  = max(zt_w, (eff_slot_w - bridge) / 2);
                        zt_l   = min(max(zt_w, combo_slot_length), max_l);
                        dx     = (bridge + zt_l) / 2;
                        translate([cx - dx, hy]) tie_slot_2d(zt_l, zt_w);
                        translate([cx + dx, hy]) tie_slot_2d(zt_l, zt_w);
                    } else {
                        zt_l = min(max(zt_w, combo_slot_length), eff_slot_w);
                        translate([cx, hy]) tie_slot_2d(zt_l, zt_w);
                    }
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
        for (py = joint_bolt_ys())
            translate([core_x_max + ext_right / 2, py]) circle(d = joint_rib_clear_d);
    }
    if (edge_left == "joint_female") {
        for (py = joint_bolt_ys())
            translate([core_x_min - ext_left / 2, py]) circle(d = joint_rib_clear_d);
    }
    if (edge_top == "joint_female") {
        for (px = joint_bolt_xs())
            translate([px, core_y_max + ext_top / 2]) circle(d = joint_rib_clear_d);
    }
    if (edge_bottom == "joint_female") {
        for (px = joint_bolt_xs())
            translate([px, core_y_min - ext_bottom / 2]) circle(d = joint_rib_clear_d);
    }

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
// 3D Geometry Modules (Panel)
// ============================================================================

// Fast chamfered plate extrusion using stepped offset() slices (NO minkowski)
module extrude_chamfered_plate(total_h = panel_thickness, bot_ch = eff_bot_ch, top_ch = eff_top_ch) {
    bc = min(max(0, bot_ch), total_h * 0.4);
    tc = min(max(0, top_ch), total_h * 0.4);
    mid_h = total_h - bc - tc;

    union() {
        if (bc > eps) {
            sh = bc / chamfer_steps;
            for (i = [0 : chamfer_steps - 1]) {
                d = -bc * (1 - (i + 0.5) / chamfer_steps);
                translate([0, 0, i * sh])
                    linear_extrude(height = sh + eps)
                        offset(delta = d)
                            children();
            }
        }

        translate([0, 0, bc])
            linear_extrude(height = mid_h + (tc > eps ? eps : 0))
                children();

        if (tc > eps) {
            sh = tc / chamfer_steps;
            for (i = [0 : chamfer_steps - 1]) {
                d = -tc * ((i + 0.5) / chamfer_steps);
                z0 = (total_h - tc) + i * sh;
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
        for (py = joint_bolt_ys())
            joint_bolt_cutout_3d(core_x_max + ext_right / 2, py, is_m);
    }

    if (is_joint(edge_left)) {
        is_m = (edge_left == "joint_male");
        z_cut_start = is_m ? (half_t - joint_tolerance / 2) : -eps;
        z_cut_h     = is_m ? (panel_thickness - z_cut_start + eps) : (half_t + joint_tolerance / 2 + eps);
        translate([x_min - eps, y_min - eps, z_cut_start])
            cube([ext_left + joint_tolerance + 2 * eps, outer_h + 2 * eps, z_cut_h]);
        for (py = joint_bolt_ys())
            joint_bolt_cutout_3d(core_x_min - ext_left / 2, py, is_m);
    }

    if (is_joint(edge_top)) {
        is_m = (edge_top == "joint_male");
        z_cut_start = is_m ? (half_t - joint_tolerance / 2) : -eps;
        z_cut_h     = is_m ? (panel_thickness - z_cut_start + eps) : (half_t + joint_tolerance / 2 + eps);
        translate([x_min - eps, core_y_max - joint_tolerance, z_cut_start])
            cube([outer_w + 2 * eps, ext_top + joint_tolerance + 2 * eps, z_cut_h]);
        for (px = joint_bolt_xs())
            joint_bolt_cutout_3d(px, core_y_max + ext_top / 2, is_m);
    }

    if (is_joint(edge_bottom)) {
        is_m = (edge_bottom == "joint_male");
        z_cut_start = is_m ? (half_t - joint_tolerance / 2) : -eps;
        z_cut_h     = is_m ? (panel_thickness - z_cut_start + eps) : (half_t + joint_tolerance / 2 + eps);
        translate([x_min - eps, y_min - eps, z_cut_start])
            cube([outer_w + 2 * eps, ext_bottom + joint_tolerance + 2 * eps, z_cut_h]);
        for (px = joint_bolt_xs())
            joint_bolt_cutout_3d(px, core_y_min - ext_bottom / 2, is_m);
    }

    // Adjacent joint-corner handling
    if (joint_corner_style == "relief") {
        translate([0, 0, -eps])
            linear_extrude(height = panel_thickness + 2 * eps)
                joint_corner_relief_2d();
    } else if (joint_corner_style == "bolted") {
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

module back_ribs_3d() {
    if (enable_back_ribs && rib_height > eps && rib_width > eps) {
        inset = eff_top_ch + 0.4;

        avail_perim_x = min(core_x_max - grid_w / 2, -grid_w / 2 - core_x_min);
        avail_perim_y = min(core_y_max - grid_h / 2, -grid_h / 2 - core_y_min);
        w_perim = min(rib_width, max(2.0, min(avail_perim_x, avail_perim_y) - eff_top_ch - 1.2));
        w_x_bar = min(rib_width, max(2.0, eff_bar_y - 2 * eff_top_ch - 0.4));
        w_y_bar = min(rib_width, max(2.0, eff_bar_x - 2 * eff_top_ch - 0.4));

        grid_clear_x  = grid_w / 2 + slot_clearance / 2 + eff_top_ch + 0.5;
        grid_clear_y  = grid_h / 2 + slot_clearance / 2 + eff_top_ch + 0.5;
        frame_outer_w = min(2 * min(core_x_max, -core_x_min) - 2 * inset, 2 * (grid_clear_x + w_perim));
        frame_outer_h = min(2 * min(core_y_max, -core_y_min) - 2 * inset, 2 * (grid_clear_y + w_perim));
        frame_r       = min(max(2.0, slot_corner_r + w_perim * 0.6), w_perim * 1.5);

        use_closed_frame = (perimeter_rib_mode == "full_frame") ||
                           (perimeter_rib_mode == "follow_dir" && rib_direction == "xy");

        ext_rib_left   = rib_extend_to_joint && (edge_left   == "joint_female");
        ext_rib_right  = rib_extend_to_joint && (edge_right  == "joint_female");
        ext_rib_bottom = rib_extend_to_joint && (edge_bottom == "joint_female");
        ext_rib_top    = rib_extend_to_joint && (edge_top    == "joint_female");

        rx_min = ext_rib_left  ? (x_min + inset) : (use_closed_frame ? (-frame_outer_w / 2 + w_perim * 0.5) : (core_x_min + inset));
        rx_max = ext_rib_right ? (x_max - inset) : (use_closed_frame ? ( frame_outer_w / 2 - w_perim * 0.5) : (core_x_max - inset));
        rx_mid = (rx_min + rx_max) / 2;
        rx_len = max(0, rx_max - rx_min);

        ry_min = ext_rib_bottom ? (y_min + inset) : (use_closed_frame ? (-frame_outer_h / 2 + w_perim * 0.5) : (core_y_min + inset));
        ry_max = ext_rib_top    ? (y_max - inset) : (use_closed_frame ? ( frame_outer_h / 2 - w_perim * 0.5) : (core_y_max - inset));
        ry_mid = (ry_min + ry_max) / 2;
        ry_len = max(0, ry_max - ry_min);

        taper_x_neg = rib_end_chamfer && (!use_closed_frame || ext_rib_left);
        taper_x_pos = rib_end_chamfer && (!use_closed_frame || ext_rib_right);
        taper_y_neg = rib_end_chamfer && (!use_closed_frame || ext_rib_bottom);
        taper_y_pos = rib_end_chamfer && (!use_closed_frame || ext_rib_top);

        clip_x_min = ext_rib_left   ? (x_min + 0.25) : (core_x_min + 0.25);
        clip_x_max = ext_rib_right  ? (x_max - 0.25) : (core_x_max - 0.25);
        clip_y_min = ext_rib_bottom ? (y_min + 0.25) : (core_y_min + 0.25);
        clip_y_max = ext_rib_top    ? (y_max - 0.25) : (core_y_max - 0.25);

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
// Linked Parametric MOLLE Slot Insert Modules
// ============================================================================

// Single MOLLE boss 2D footprint matching current molle_style & slot dimensions
module insert_single_boss_2d() {
    if (molle_style == "hex_hybrid") {
        hex_slot_2d(ins_boss_w, ins_boss_h, ins_boss_r);
    } else {
        rounded_rect_2d(ins_boss_w, ins_boss_h, min(ins_boss_r, ins_boss_h / 2));
    }
}

// Array of bosses for insert_span_cols columns
module insert_bosses_2d() {
    for (c = [0 : ins_cols - 1]) {
        bx = (c - (ins_cols - 1) / 2) * pitch_x;
        translate([bx, 0]) insert_single_boss_2d();
    }
}

// Backing / clamping flange 2D silhouette
module insert_flange_2d() {
    rounded_rect_2d(ins_flange_w, ins_flange_h, ins_flange_r);
}

// Mounting hole X coordinates (single centered or symmetric pair)
function insert_hole_xs() =
    (insert_hole_count <= 1)
        ? [0]
        : let(
            max_sp = max(insert_hole_d + 2.0, ins_flange_w - insert_hole_d - 6.0),
            eff_sp = min(insert_hole_spacing, max_sp)
          )
          [-eff_sp / 2, eff_sp / 2];

// Parameterized mounting holes for an insert body of height `part_h`
// `role`: "single" (drop_in), "snap_fit", "clamp_back", or "clamp_front"
module insert_holes_3d(part_h, role = "single") {
    if (insert_hole_type != "none") {
        nut_af    = insert_hole_d * 1.65 + 0.3;
        nut_r_cir = (nut_af / 2) / cos(30);
        nut_depth = min(part_h * 0.55, insert_hole_d * 0.72);
        cs_head_d = insert_hole_d * 1.9;
        cs_depth  = min(part_h * 0.55, (cs_head_d - insert_hole_d) / 2);
        hs_depth  = min(part_h - 0.8, insert_heatset_depth);

        // Resolve pocket side: "boss_side" (+Z top) vs "flange_side" (Z=0 bottom)
        eff_nut_side = (insert_hole_side != "auto")
            ? insert_hole_side
            : ((role == "snap_fit") ? "flange_side" : "boss_side");
        eff_cs_side  = (insert_hole_side != "auto")
            ? insert_hole_side
            : ((role == "snap_fit") ? "flange_side" : "boss_side");
        eff_hs_side  = (insert_hole_side != "auto")
            ? insert_hole_side
            : ((role == "snap_fit") ? "flange_side" : "boss_side");

        for (hx = insert_hole_xs()) {
            translate([hx, 0, 0]) {
                if (insert_hole_type == "through") {
                    translate([0, 0, -eps])
                        cylinder(d = insert_hole_d, h = part_h + 2 * eps);

                } else if (insert_hole_type == "countersunk") {
                    translate([0, 0, -eps])
                        cylinder(d = insert_hole_d, h = part_h + 2 * eps);
                    if (role != "clamp_back") {
                        if (eff_cs_side == "flange_side") {
                            translate([0, 0, -eps])
                                cylinder(d1 = cs_head_d, d2 = insert_hole_d, h = cs_depth + eps);
                        } else {
                            translate([0, 0, part_h - cs_depth])
                                cylinder(d1 = insert_hole_d, d2 = cs_head_d, h = cs_depth + eps);
                        }
                    }

                } else if (insert_hole_type == "hex_nut") {
                    translate([0, 0, -eps])
                        cylinder(d = insert_hole_d, h = part_h + 2 * eps);
                    if (role == "clamp_front") {
                        // Front clamp plate gets matching countersink on outer face
                        translate([0, 0, part_h - cs_depth])
                            cylinder(d1 = insert_hole_d, d2 = cs_head_d, h = cs_depth + eps);
                    } else if (role == "clamp_back") {
                        // Back clamp plate holds hex nut on outer face (Z=0) unless overridden
                        if (insert_hole_side == "boss_side") {
                            translate([0, 0, part_h - nut_depth])
                                cylinder(r = nut_r_cir, h = nut_depth + eps, $fn = 6);
                        } else {
                            translate([0, 0, -eps])
                                cylinder(r = nut_r_cir, h = nut_depth + eps, $fn = 6);
                        }
                    } else {
                        if (eff_nut_side == "flange_side") {
                            translate([0, 0, -eps])
                                cylinder(r = nut_r_cir, h = nut_depth + eps, $fn = 6);
                        } else {
                            translate([0, 0, part_h - nut_depth])
                                cylinder(r = nut_r_cir, h = nut_depth + eps, $fn = 6);
                        }
                    }

                } else if (insert_hole_type == "heat_set") {
                    if (role == "clamp_back") {
                        translate([0, 0, -eps])
                            cylinder(d = insert_hole_d, h = part_h + 2 * eps);
                    } else if (eff_hs_side == "flange_side") {
                        translate([0, 0, -eps])
                            cylinder(d = insert_heatset_d, h = hs_depth + eps);
                        translate([0, 0, -eps])
                            cylinder(d1 = insert_heatset_d + 0.8, d2 = insert_heatset_d, h = 0.6 + eps);
                    } else {
                        translate([0, 0, part_h - hs_depth])
                            cylinder(d = insert_heatset_d, h = hs_depth + eps);
                        translate([0, 0, part_h - 0.6])
                            cylinder(d1 = insert_heatset_d, d2 = insert_heatset_d + 0.8, h = 0.6 + eps);
                    }
                }
            }
        }
    }
}

// Inverted rib-mating relief groove along X carved downward from z_top (support-free on +Z face)
module insert_rib_groove_x_3d(len_x, rib_base_w, z_top) {
    g_h    = rib_height + insert_rib_gap;
    w_open = rib_base_w + 2 * insert_rib_gap;
    w_bot  = (rib_profile == "triangle")
        ? max(0.8, 2 * insert_rib_gap)
        : (rib_profile == "trapezoid")
            ? max(0.8, rib_base_w * min(max(0.1, rib_top_ratio), 0.98) + 2 * insert_rib_gap)
            : w_open;
    pts = [
        [-w_bot  / 2, z_top - g_h],
        [ w_bot  / 2, z_top - g_h],
        [ w_open / 2, z_top + eps],
        [-w_open / 2, z_top + eps]
    ];
    rotate([90, 0, 90])
        linear_extrude(height = len_x, center = true)
            polygon(pts);
}

// All backplate rib relief channels matching active panel rib_direction / pitch
module insert_rib_relief_channels_3d(z_top) {
    if (ins_ribs_active && insert_rib_clearance == "auto") {
        // Horizontal X-ribs sit along y = ±pitch_y / 2 (between MOLLE rows)
        if (ins_has_x_rib) {
            for (sy = [-1, 1]) {
                translate([0, sy * (pitch_y / 2), 0])
                    insert_rib_groove_x_3d(ins_flange_w + 4.0, ins_w_x_bar, z_top);
            }
        }
        // Vertical Y-ribs sit along inter-column bars and outer left/right bars
        if (ins_has_y_rib) {
            if (ins_cols >= 2) {
                for (c = [0 : ins_cols - 2]) {
                    vx = (c + 0.5 - (ins_cols - 1) / 2) * pitch_x;
                    translate([vx, 0, 0])
                        rotate([0, 0, 90])
                            insert_rib_groove_x_3d(ins_flange_h + 4.0, ins_w_y_bar, z_top);
                }
            }
            outer_vx = ((ins_cols - 1) / 2 + 0.5) * pitch_x;
            for (sx = [-1, 1]) {
                translate([sx * outer_vx, 0, 0])
                    rotate([0, 0, 90])
                        insert_rib_groove_x_3d(ins_flange_h + 4.0, ins_w_y_bar, z_top);
            }
        }
    }
}

// Single compliant snap-fit arm:
// - Straight outer shank reaches past panel_thickness (+ insert_snap_z_clearance) BEFORE barb flares out
// - Recessed root (z_root < z_base) increases beam length L to cut bending strain
// - Tapered thickness (arm_t_root -> arm_t_tip) + outer root chamfer eliminate 90-deg stress concentration
module snap_clip_arm_3d(x_outer, z_base, z_snap, arm_y_w, hook_len = insert_snap_hook, arm_t_root = 1.9, z_root = 1.2) {
    hook       = min(max(0.5, hook_len), 2.5);
    arm_t_tip  = max(1.1, arm_t_root * 0.7);
    z_ledge    = z_snap + max(0, insert_snap_z_clearance);
    bevel_h    = hook * 0.85;  // ~49-deg printable overhang
    tip_flat_h = 0.35;
    lead_h     = hook * 1.6;   // smooth ~32-deg insertion ramp
    z_top      = z_ledge + bevel_h + tip_flat_h + lead_h;
    outer_fil  = min(0.55, max(0.3, eff_bot_ch));

    // 2D profile in XZ plane (X = outward, Y = Z height)
    pts = [
        [x_outer - arm_t_root, z_root - eps],
        [x_outer,              z_root - eps],
        [x_outer,              z_base - eps],
        [x_outer + outer_fil,  z_base - eps],
        [x_outer,              z_base + outer_fil],
        [x_outer,              z_ledge],
        [x_outer + hook,       z_ledge + bevel_h],
        [x_outer + hook,       z_ledge + bevel_h + tip_flat_h],
        [x_outer - 0.15,       z_top],
        [x_outer - arm_t_tip,  z_top]
    ];
    rotate([90, 0, 0])
        linear_extrude(height = arm_y_w, center = true)
            polygon(pts);
}

// Rounded U-bottom relief slot along Y (for ±X snap arms) to eliminate 90-deg root notch
module snap_relief_slot_y_3d(cx, width_x, span_y, z_root, z_top) {
    r_bot = width_x / 2;
    z_cyl = z_root + r_bot;
    translate([cx, 0, 0]) {
        translate([-width_x / 2, -span_y / 2, z_cyl])
            cube([width_x, span_y, max(0.5, z_top - z_cyl)]);
        translate([0, 0, z_cyl])
            rotate([90, 0, 0])
                cylinder(r = r_bot, h = span_y, center = true);
    }
}

// Complete parametric MOLLE Slot Insert generator
module molle_slot_insert() {
    base_h      = insert_base_thickness;
    back_base_h = ins_back_base_h;
    fl_ch       = min(0.4, base_h * 0.25);
    back_fl_ch  = min(0.4, back_base_h * 0.25);

    if (insert_mount_style == "drop_in") {
        boss_h_z = (insert_extra_height > eps)
            ? (panel_thickness + insert_extra_height)
            : max(1.0, panel_thickness - insert_clamp_gap);
        total_h  = back_base_h + boss_h_z;

        difference() {
            union() {
                // Backing flange on build plate with automatic rib relief channels on mating (+Z) face
                difference() {
                    extrude_chamfered_plate(back_base_h, back_fl_ch, back_fl_ch)
                        insert_flange_2d();
                    insert_rib_relief_channels_3d(back_base_h);
                }

                // Slot-matching boss(es)
                translate([0, 0, back_base_h - eps])
                    extrude_chamfered_plate(boss_h_z + eps, 0, 0.4)
                        insert_bosses_2d();

                // Continuous flat mounting pad above panel face when extra_height > 0 & multi-col
                if (insert_extra_height > eps && ins_cols >= 2) {
                    pad_w = (ins_cols - 1) * pitch_x + ins_boss_w;
                    translate([0, 0, back_base_h + panel_thickness - eps])
                        extrude_chamfered_plate(insert_extra_height + eps, 0, 0.4)
                            rounded_rect_2d(pad_w, ins_boss_h, ins_boss_r);
                }
            }
            insert_holes_3d(total_h, "single");
        }

    } else if (insert_mount_style == "clamp_both") {
        // Piece 1: Backplate + clamping boss (recessed slightly under panel_thickness, rib-relieved)
        boss_h_z = max(1.0, panel_thickness - insert_clamp_gap);
        back_h   = back_base_h + boss_h_z;

        difference() {
            union() {
                difference() {
                    extrude_chamfered_plate(back_base_h, back_fl_ch, back_fl_ch)
                        insert_flange_2d();
                    insert_rib_relief_channels_3d(back_base_h);
                }
                translate([0, 0, back_base_h - eps])
                    extrude_chamfered_plate(boss_h_z + eps, 0, 0.4)
                        insert_bosses_2d();
            }
            insert_holes_3d(back_h, "clamp_back");
        }

        // Piece 2: Front clamp plate (placed side-by-side along +Y, carries extra_height standoff)
        front_h = base_h + insert_extra_height;
        translate([0, ins_flange_h + 8.0, 0])
            difference() {
                extrude_chamfered_plate(front_h, fl_ch, fl_ch)
                    insert_flange_2d();
                insert_holes_3d(front_h, "clamp_front");
            }

    } else { // "snap_fit"
        // Base sits on front face (carries extra_height standoff); clips push through to back
        front_base_h = base_h + insert_extra_height;
        z_snap       = front_base_h + ins_snap_z_span;
        // Recess clip root into flange (keeping >=1.2mm solid bottom wall) to lengthen beam & cut strain
        z_root       = max(1.2, front_base_h - min(2.0, max(0, front_base_h - 1.2)));
        use_snap_x   = (ins_eff_snap_axis == "x" || ins_eff_snap_axis == "xy");
        use_snap_y   = (ins_eff_snap_axis == "y" || ins_eff_snap_axis == "xy");

        arm_t_x      = 1.9;
        flex_gap_x   = 1.8;
        arm_y_w      = min(ins_boss_h * (use_snap_y ? 0.52 : 0.65), 14.0);
        cut_y_span   = use_snap_y ? (arm_y_w + 1.6) : (ins_boss_h + 2.0);
        outer_bx     = ((ins_cols - 1) / 2) * pitch_x + ins_boss_w / 2;

        arm_t_y      = min(1.9, max(1.2, ins_boss_h * 0.24));
        flex_gap_y   = min(1.8, max(1.1, (ins_boss_h - 2 * arm_t_y) * 0.5));
        arm_x_w      = min(ins_boss_w * (use_snap_x ? 0.45 : 0.6), 16.0);
        cut_x_span   = use_snap_x ? (arm_x_w + 1.6) : (ins_boss_w + 2.0);
        outer_by     = ins_boss_h / 2;
        cut_z_top    = z_snap + 4.0;

        difference() {
            union() {
                // Front face plate + alignment boss(es) with recessed U-bottom relief grooves
                difference() {
                    union() {
                        extrude_chamfered_plate(front_base_h, fl_ch, fl_ch)
                            insert_flange_2d();
                        translate([0, 0, front_base_h - eps])
                            linear_extrude(height = panel_thickness + eps)
                                insert_bosses_2d();
                    }

                    if (use_snap_x) {
                        for (sx = [-1, 1]) {
                            // U-bottom flex relief slot recessed into flange (zero 90-deg root notch)
                            slot_cx = sx * (outer_bx - arm_t_x - flex_gap_x / 2);
                            snap_relief_slot_y_3d(slot_cx, flex_gap_x, cut_y_span, z_root, cut_z_top);
                            // Clear boss end above flange so only tapered snap_clip_arm_3d occupies arm zone
                            end_cx = sx * (outer_bx - arm_t_x / 2);
                            translate([end_cx - (arm_t_x + 0.4) / 2, -cut_y_span / 2, front_base_h - eps])
                                cube([arm_t_x + 0.4, cut_y_span, panel_thickness + 2.0]);
                        }
                    }

                    if (use_snap_y) {
                        for (c = [0 : ins_cols - 1]) {
                            bx = (c - (ins_cols - 1) / 2) * pitch_x;
                            translate([bx, 0, 0])
                                rotate([0, 0, 90])
                                    for (sy = [-1, 1]) {
                                        slot_cy = sy * (outer_by - arm_t_y - flex_gap_y / 2);
                                        snap_relief_slot_y_3d(slot_cy, flex_gap_y, cut_x_span, z_root, cut_z_top);
                                        end_cy = sy * (outer_by - arm_t_y / 2);
                                        translate([end_cy - (arm_t_y + 0.4) / 2, -cut_x_span / 2, front_base_h - eps])
                                            cube([arm_t_y + 0.4, cut_x_span, panel_thickness + 2.0]);
                                    }
                        }
                    }
                }

                // Compliant snap-fit arms along ±X outer ends
                if (use_snap_x) {
                    snap_clip_arm_3d(outer_bx, front_base_h, z_snap, arm_y_w, ins_eff_hook_x, arm_t_x, z_root);
                    mirror([1, 0, 0])
                        snap_clip_arm_3d(outer_bx, front_base_h, z_snap, arm_y_w, ins_eff_hook_x, arm_t_x, z_root);
                }

                // Compliant snap-fit arms along ±Y sides (per spanned column)
                if (use_snap_y) {
                    for (c = [0 : ins_cols - 1]) {
                        bx = (c - (ins_cols - 1) / 2) * pitch_x;
                        translate([bx, 0, 0]) {
                            rotate([0, 0, 90])
                                snap_clip_arm_3d(outer_by, front_base_h, z_snap, arm_x_w, ins_eff_hook_y, arm_t_y, z_root);
                            rotate([0, 0, -90])
                                snap_clip_arm_3d(outer_by, front_base_h, z_snap, arm_x_w, ins_eff_hook_y, arm_t_y, z_root);
                        }
                    }
                }
            }

            insert_holes_3d(front_base_h + panel_thickness, "snap_fit");
        }
    }
}

// ============================================================================
// Main Assembly & Output Router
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

if (render_mode == "panel") {
    moto_molle_panel();
} else if (render_mode == "insert") {
    molle_slot_insert();
} else { // "both_plate"
    moto_molle_panel();
    translate([x_max + ins_flange_w / 2 + 12.0, 0, 0])
        molle_slot_insert();
}
