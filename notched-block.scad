/**
 * notched-block.scad — 2 x 4 x 1/2 inch block with one 90 degree V notch on
 * each 1/2 x 2 inch end face. Both notches run the full 2 inch width (along X).
 *
 * Coordinate System:
 *   X = Width  (positive = right) — 2 inch axis, both notches run along it
 *   Y = Depth  (positive = back)  — 4 inch axis
 *   Z = Height (positive = up)    — 1/2 inch axis
 *
 * Origin: Front-left-bottom corner of the block at [0, 0, 0].
 *
 * COMPONENT INDEX
 *
 * | Component    | Final Origin [X,Y,Z] | Final Size [W,D,H]  | Notes                                 |
 * |--------------|----------------------|---------------------|---------------------------------------|
 * | block        | [0, 0, 0]            | [50.8, 101.6, 12.7] | Main body                             |
 * | center_notch | [0, 0, 0]            | [50.8, 6.35, 12.7]  | 45/45 deg V, fills the Y=0 end        |
 * | offset_notch | [0, 97.83, 0]        | [50.8, 3.77, 8.7]   | 60 deg top / 30 deg bottom, Y=max end |
 */

// ===========================================
// FINAL DIMENSIONS (all values in millimeters)
// ===========================================
mm_per_inch = 25.4;

// --- block body ---
block_w_mm = 2.0 * mm_per_inch;   // X
block_d_mm = 4.0 * mm_per_inch;   // Y
block_h_mm = 0.5 * mm_per_inch;   // Z

// Notch angles are measured between each notch wall and the end face.

// --- center notch (front end, Y=0) ---
center_notch_angle_deg  = 45;            // both walls
center_notch_opening_mm = block_h_mm;    // fills the whole end

// --- offset notch (back end, Y=block_d_mm) ---
offset_notch_top_angle_deg    = 60;
offset_notch_bottom_angle_deg = 30;
offset_notch_drop_mm          = 4;       // solid lip above the notch

// ===========================================
// DERIVED POSITIONS
// ===========================================
mid_z_mm              = block_h_mm / 2;
center_notch_half_mm  = center_notch_opening_mm / 2;
center_notch_depth_mm = center_notch_half_mm * tan(center_notch_angle_deg);

// The offset notch runs from below the lip to the bottom edge.
offset_notch_opening_mm = block_h_mm - offset_notch_drop_mm;
offset_notch_depth_mm   = offset_notch_opening_mm
    / (1 / tan(offset_notch_top_angle_deg) + 1 / tan(offset_notch_bottom_angle_deg));
offset_notch_apex_z_mm  = offset_notch_depth_mm / tan(offset_notch_bottom_angle_deg);

// ===========================================
// GEOMETRY
// ===========================================

// Position: Y=0..block_d_mm, Z=0..block_h_mm. Connects to: extruded by notched_block().
// Side profile, drawn as [Y, Z] points, counter-clockwise from the bottom front.
module side_profile() {
    polygon([
        [0, mid_z_mm - center_notch_half_mm],
        [block_d_mm, 0],
        [block_d_mm - offset_notch_depth_mm, offset_notch_apex_z_mm],
        [block_d_mm, offset_notch_opening_mm],
        [block_d_mm, block_h_mm],
        [0, mid_z_mm + center_notch_half_mm],
        [center_notch_depth_mm, mid_z_mm]
    ]);
}

// Bounding box: [0,0,0] to [block_w_mm, block_d_mm, block_h_mm]. Single solid part.
// Maps profile [Y, Z] and the extrusion axis onto world Y, Z and X.
module notched_block() {
    multmatrix([[0, 0, 1, 0],
                [1, 0, 0, 0],
                [0, 1, 0, 0],
                [0, 0, 0, 1]])
        linear_extrude(height = block_w_mm) side_profile();
}

module debug_axes(length = 50) {
    color("red")   cylinder(h=length, r=1, $fn=16);                   // Z
    color("green") rotate([0,90,0]) cylinder(h=length, r=1, $fn=16);  // X
    color("blue")  rotate([-90,0,0]) cylinder(h=length, r=1, $fn=16); // Y
}

module assembly_colored() {
    color("gray") notched_block();
}

module assembly() {
    notched_block();
}

assembly();
