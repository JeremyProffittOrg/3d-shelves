/**
 * bottle-neck-clip.scad — snap-on clip for the neck of a standard 750 ml wine
 * bottle.
 *
 * Coordinate System:
 *   X = Width  (positive = right) — across the bottle neck
 *   Y = Height (positive = up)    — opening at the bottom
 *   Z = Clip width                — along the bottle neck, print direction
 *
 * Origin: Center of the bottle neck, on the back (print bed) face.
 *
 * COMPONENT INDEX
 *
 * | Component   | Final Origin [X,Y,Z] | Final Size                | Notes                        |
 * |-------------|----------------------|---------------------------|------------------------------|
 * | clip_arc    | [0, 0, 0]            | inner dia 28.5, wall 2.4  | Wraps 220 deg around neck    |
 * | flared_tips | ends of clip_arc     | 4.5 long, 32 deg flare    | Guide the neck into the clip |
 */

$fn = 128;

// ===========================================
// FINAL DIMENSIONS (all values in millimeters)
// ===========================================

// --- clip ---
clip_inner_dia_mm = 28.5;   // slightly under a typical 29 mm neck, for grip
clip_wall_mm      = 2.4;    // three 0.8 mm lines or six 0.4 mm lines
clip_width_mm     = 25;     // length along the bottle neck
clip_arm_end_deg  = -20;    // arc ends this far below horizontal

// --- flared tips ---
tip_length_mm = 4.5;
tip_flare_deg = 32;         // outward from vertical

// ===========================================
// DERIVED POSITIONS
// ===========================================
arc_mid_r_mm = (clip_inner_dia_mm + clip_wall_mm) / 2;
arc_steps    = 96;
arm_end      = arc_mid_r_mm * [cos(clip_arm_end_deg), sin(clip_arm_end_deg)];
tip_end      = arm_end + tip_length_mm * [sin(tip_flare_deg), -cos(tip_flare_deg)];

// ===========================================
// GEOMETRY
// ===========================================

function arc_pts(r) = [for (i = [0 : arc_steps])
    let (a = clip_arm_end_deg + (180 - 2 * clip_arm_end_deg) * i / arc_steps)
    r * [cos(a), sin(a)]];

// 2D arc, centered on the neck. Connects to: flared_tips.
module clip_arc() {
    outer = arc_pts(arc_mid_r_mm + clip_wall_mm / 2);
    inner = arc_pts(arc_mid_r_mm - clip_wall_mm / 2);
    polygon(concat(outer, [for (i = [arc_steps : -1 : 0]) inner[i]]));
}

// 2D rounded tips at both arc ends. Connects to: clip_arc.
module flared_tips() {
    for (side = [0, 1]) mirror([side, 0]) hull() {
        translate(arm_end) circle(d = clip_wall_mm);
        translate(tip_end) circle(d = clip_wall_mm);
    }
}

// Bounding box: Z=0..clip_width_mm, centered in X. Single solid part.
module bottle_neck_clip() {
    linear_extrude(height = clip_width_mm) union() {
        clip_arc();
        flared_tips();
    }
}

module debug_axes(length = 50) {
    color("red")   cylinder(h=length, r=1, $fn=16);                   // Z
    color("green") rotate([0,90,0]) cylinder(h=length, r=1, $fn=16);  // X
    color("blue")  rotate([-90,0,0]) cylinder(h=length, r=1, $fn=16); // Y
}

module assembly_colored() {
    color("plum") bottle_neck_clip();
}

module assembly() {
    bottle_neck_clip();
}

assembly();
