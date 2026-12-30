/**
 * bowed-puck.scad — 2.90 inch round, 1 inch tall puck with a 1 inch center
 * hole. The hole wall bows outward, so the hole is widest at mid-height.
 *
 * Coordinate System:
 *   X = Width  (positive = right)
 *   Y = Depth  (positive = back)
 *   Z = Height (positive = up) — puck axis
 *
 * Origin: Center of the bottom face at [0, 0, 0].
 *
 * COMPONENT INDEX
 *
 * | Component  | Final Origin [X,Y,Z] | Final Size                  | Notes                      |
 * |------------|----------------------|-----------------------------|----------------------------|
 * | puck       | [0, 0, 0]            | dia 73.66, height 25.4      | Main body                  |
 * | bowed_hole | [0, 0, 0]            | dia 25.4 ends, 31.75 middle | Circular-arc wall, through |
 */

$fn = 180;

// ===========================================
// FINAL DIMENSIONS (all values in millimeters)
// ===========================================
mm_per_inch = 25.4;

// --- puck body ---
puck_dia_mm    = 2.90 * mm_per_inch;
puck_height_mm = 1.0 * mm_per_inch;

// --- bowed hole ---
hole_end_dia_mm = 1.0 * mm_per_inch;    // at the top and bottom faces
hole_mid_dia_mm = 1.25 * mm_per_inch;   // ASSUMED: widest point, at mid-height
hole_arc_steps  = 64;

// ===========================================
// DERIVED POSITIONS
// ===========================================
half_h_mm     = puck_height_mm / 2;
hole_bow_mm   = (hole_mid_dia_mm - hole_end_dia_mm) / 2;
hole_arc_r_mm = (half_h_mm * half_h_mm + hole_bow_mm * hole_bow_mm) / (2 * hole_bow_mm);
hole_arc_deg  = asin(half_h_mm / hole_arc_r_mm);

// Hole radius at angle a along the arc (0 = mid-height).
function hole_r(a) = hole_mid_dia_mm / 2 - hole_arc_r_mm * (1 - cos(a));

// ===========================================
// GEOMETRY
// ===========================================

// Half section as [radius, Z] points. Connects to: revolved by bowed_puck().
module half_section() {
    polygon(concat(
        [[puck_dia_mm / 2, 0], [puck_dia_mm / 2, puck_height_mm]],
        [for (i = [0 : hole_arc_steps])
            let (a = hole_arc_deg * (1 - 2 * i / hole_arc_steps))
            [hole_r(a), half_h_mm + hole_arc_r_mm * sin(a)]]
    ));
}

// Bounding box: puck_dia_mm x puck_dia_mm x puck_height_mm, centered in X and Y.
module bowed_puck() {
    rotate_extrude() half_section();
}

module debug_axes(length = 50) {
    color("red")   cylinder(h=length, r=1, $fn=16);                   // Z
    color("green") rotate([0,90,0]) cylinder(h=length, r=1, $fn=16);  // X
    color("blue")  rotate([-90,0,0]) cylinder(h=length, r=1, $fn=16); // Y
}

module assembly_colored() {
    color("gray") bowed_puck();
}

module assembly() {
    bowed_puck();
}

assembly();
