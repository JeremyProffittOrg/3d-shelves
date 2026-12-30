/**
 * bottle-neck-clip-label.scad — wine bottle neck clip with flush, two-color
 * wording wrapped around the outside. Optional flush lines sit under and over it.
 *
 * Coordinate System:
 *   X = Width  (positive = right) — across the bottle neck
 *   Y = Depth  (positive = label side) — the clip opens toward -Y
 *   Z = Height (positive = up)    — along the bottle neck, print direction
 *
 * Origin: Center of the bottle neck, on the bottom (print bed) face.
 *
 * COMPONENT INDEX
 *
 * | Component   | Final Origin [X,Y,Z]  | Final Size                      | Notes                     |
 * |-------------|-----------------------|---------------------------------|---------------------------|
 * | clip_body   | [0, 0, 0]             | inner dia 28.5, wall 2.4, H 25  | 242 deg wrap, 4 mm ends  |
 * | label       | outer wall, Z=7.5     | 10 tall, inlaid 1 deep, flush   | Second color, on +Y       |
 * | line under  | outer wall, Z=3.5     | 2 tall, inlaid 1 deep, 180 deg  | If line_under             |
 * | line over   | outer wall, Z=19.5    | 2 tall, inlaid 1 deep, 180 deg  | If line_over              |
 * | grip_bands  | inner wall, Z=3.5/16.5 | 5 tall, 0.2 proud, 236 deg      | TPU, if grip_on           |
 */

$fn = 96;

// --- options (override with -D) ---
label_text = "EVO";    // "EVO" or "BV"
label_style = "bauhaus";  // a name from label_styles
line_under = false;
line_over  = false;
grip_on    = false;    // two TPU grip bands on the inner wall
part       = "all";   // "body", "inlay", "grip" or "all"; export each part for its own filament

// ===========================================
// FINAL DIMENSIONS (all values in millimeters)
// ===========================================

// --- clip (same bore, wall and width as bottle-neck-clip.scad) ---
clip_inner_dia_mm = 28.5;
clip_wall_mm      = 2.4;
clip_width_mm     = 25;
clip_arm_end_deg  = -31;    // below horizontal; the arc wraps 242 deg
tip_length_mm     = 2.25;   // half the length used on bottle-neck-clip
tip_flare_deg     = 32;
tip_style         = "cylinder";   // "cylinder" or "wing"
tip_cylinder_dia_mm = 4;

// --- label ---
label_height_mm = 10;     // capital letter height
inlay_depth_mm  = 1;      // inlay thickness; its face is level with the clip
// Name, font, then [text size, X shift, Y shift] for EVO and for BV. The values
// center the word and fit it inside 35 x 10 mm. Fonts must be installed.
label_styles = [
    ["copperplate", "Copperplate Gothic Bold", [9.869, -16.172, -4.572], [10.802, -12.130, -5.000]],
    ["cooper", "Cooper Black", [10.304, -15.859, -4.812], [10.451, -11.035, -4.823]],
    ["matura", "Matura MT Script Capitals", [7.857, -17.173, -2.043], [7.928, -12.872, -2.108]],
    ["harlow", "Harlow Solid Italic:style=Italic", [6.765, -10.471, -1.353], [6.783, -8.421, -1.343]],
    ["magneto", "Magneto:style=Bold", [10.170, -16.353, -4.890], [10.283, -11.368, -5.000]],
    ["goudy", "Goudy Stout", [7.314, -18.090, -3.591], [9.146, -15.256, -4.454]],
    ["elephant", "Elephant", [9.574, -16.588, -4.840], [9.808, -11.559, -4.945]],
    ["rockwell", "Rockwell Extra Bold", [10.233, -16.523, -4.847], [10.509, -11.966, -4.913]],
    ["bauhaus", "Bauhaus 93", [9.983, -12.372, -4.471], [10.217, -8.398, -4.459]],
    ["britannic", "Britannic Bold", [10.442, -12.633, -4.837], [10.802, -9.176, -5.000]],
    ["forte", "Forte", [10.608, -13.374, -4.913], [9.101, -7.648, -3.519]],
    ["ravie", "Ravie", [7.699, -13.891, -4.133], [8.114, -9.876, -4.625]],
    ["showcard", "Showcard Gothic", [8.960, -11.845, -4.691], [9.157, -8.471, -4.769]],
    ["stencil", "Stencil", [10.392, -13.313, -4.811], [10.802, -9.797, -5.000]],
    ["bernard", "Bernard MT Condensed", [8.889, -8.778, -4.892], [9.035, -6.443, -4.890]],
    ["lucida_fax", "Lucida Fax:style=Demibold", [9.487, -14.280, -4.761], [9.838, -9.527, -4.874]],
    ["segoe_script", "Segoe Script:style=Bold", [9.152, -15.136, -4.571], [9.119, -10.090, -4.369]],
    ["mistral", "Mistral", [9.765, -9.405, -4.860], [9.170, -5.634, -4.260]],
    ["snap", "Snap ITC", [9.550, -15.370, -4.656], [9.550, -10.393, -4.656]],
    ["wide_latin", "Wide Latin", [6.237, -17.560, -2.840], [8.999, -17.586, -4.166]]
];
label_span_deg  = 130;    // wrap window, wider than the longest word

// --- lines ---
line_height_mm = 2;
line_gap_mm    = 2;       // between a line and the wording
line_span_deg  = 180;     // half way around the clip

// --- TPU grip bands ---
grip_height_mm   = 5;      // height at the inner wall
grip_proud_mm    = 0.2;    // sticks out from the inner wall
grip_recess_mm   = 0.6;    // depth set into the wall
grip_undercut_mm = 0.24;   // pocket is wider at the back, to hold the band
grip_edge_mm     = 3.5;    // from the clip edge to each band
grip_end_deg     = clip_arm_end_deg + 3;   // stops just before the cylinders

// ===========================================
// DERIVED POSITIONS
// ===========================================
outer_r_mm   = clip_inner_dia_mm / 2 + clip_wall_mm;
arc_mid_r_mm = (clip_inner_dia_mm + clip_wall_mm) / 2;
cut_past_mm  = 1;         // cutter reach past the inlay on both sides
label_row    = label_styles[search([label_style], label_styles)[0]];
label_fit    = label_text == "BV" ? label_row[3] : label_row[2];
strip_deg    = 2;
arc_step_deg = 1;         // same whole-degree steps for clip and inlay, so faces match
strip_mm     = outer_r_mm * strip_deg * PI / 180;
overlap_mm   = 0.08;      // hides seams between wrap strips
label_z_mm   = (clip_width_mm - label_height_mm) / 2;
line_under_z_mm = label_z_mm - line_gap_mm - line_height_mm;
line_over_z_mm  = label_z_mm + label_height_mm + line_gap_mm;
arm_end = arc_mid_r_mm * [cos(clip_arm_end_deg), sin(clip_arm_end_deg)];
tip_end = arm_end + tip_length_mm * [sin(tip_flare_deg), -cos(tip_flare_deg)];
// Each cylinder touches the inner wall circle, just inside the arm end.
tip_cyl_r_mm = (clip_inner_dia_mm + tip_cylinder_dia_mm) / 2;
tip_cyl_deg  = clip_arm_end_deg + 0.5;
tip_cyl      = tip_cyl_r_mm * [cos(tip_cyl_deg), sin(tip_cyl_deg)];

// ===========================================
// GEOMETRY
// ===========================================

function arc_pts(r, a0, a1, n) = [for (i = [0 : n]) let (a = a0 + (a1 - a0) * i / n) r * [cos(a), sin(a)]];

// 2D ring sector between two radii and two angles.
module ring_sector(r0, r1, a0, a1) {
    n = ceil((a1 - a0) / arc_step_deg);
    inner = arc_pts(r0, a0, a1, n);
    polygon(concat(arc_pts(r1, a0, a1, n), [for (i = [n : -1 : 0]) inner[i]]));
}

// Solid clip, Z=0..clip_width_mm. Connects to: label, wrap_line.
module clip_body() {
    linear_extrude(height = clip_width_mm) union() {
        ring_sector(clip_inner_dia_mm / 2, outer_r_mm, clip_arm_end_deg, 180 - clip_arm_end_deg);
        for (side = [0, 1]) mirror([side, 0]) {
            if (tip_style == "cylinder") translate(tip_cyl) circle(d = tip_cylinder_dia_mm);
            else hull() {
                translate(arm_end) circle(d = clip_wall_mm);
                translate(tip_end) circle(d = clip_wall_mm);
            }
        }
    }
}

// Flat wording, centered in X, Y=0..label_height_mm.
module label_2d() {
    translate([label_fit[1], label_height_mm / 2 + label_fit[2]])
        text(label_text, size = label_fit[0], font = label_row[1], $fn = 24);
}

// Wording cutter, wrapped through the outer wall, centered on +Y.
module label_cutter() {
    half = floor(label_span_deg / strip_deg / 2);
    for (i = [-half : half])
        rotate([0, 0, i * strip_deg])
            translate([0, outer_r_mm - inlay_depth_mm - cut_past_mm, label_z_mm])
                rotate([90, 0, 180])
                    linear_extrude(height = inlay_depth_mm + 2 * cut_past_mm)
                        intersection() {
                            translate([-i * strip_mm, 0]) label_2d();
                            translate([-(strip_mm + overlap_mm) / 2, -label_height_mm])
                                square([strip_mm + overlap_mm, 3 * label_height_mm]);
                        }
}

// Line inlay from Z=z, centered on +Y, flush with the outer wall.
module wrap_line(z) {
    translate([0, 0, z]) linear_extrude(height = line_height_mm)
        ring_sector(outer_r_mm - inlay_depth_mm, outer_r_mm,
                    90 - line_span_deg / 2, 90 + line_span_deg / 2);
}

// Second-color part: wording and lines. Its outer face is level with the clip.
module inlay() {
    intersection() {
        label_cutter();
        linear_extrude(height = clip_width_mm)
            ring_sector(outer_r_mm - inlay_depth_mm, outer_r_mm, 0, 180);
    }
    if (line_under) wrap_line(line_under_z_mm);
    if (line_over)  wrap_line(line_over_z_mm);
}

// One TPU band with its bottom at Z=z. Wider at the back than at the face.
module grip_band(z) {
    face_r = clip_inner_dia_mm / 2;
    rotate([0, 0, grip_end_deg]) rotate_extrude(angle = 180 - 2 * grip_end_deg)
        polygon([
            [face_r - grip_proud_mm,  z],
            [face_r,                  z],
            [face_r + grip_recess_mm, z - grip_undercut_mm],
            [face_r + grip_recess_mm, z + grip_height_mm + grip_undercut_mm],
            [face_r,                  z + grip_height_mm],
            [face_r - grip_proud_mm,  z + grip_height_mm]
        ]);
}

// TPU part: two bands on the inner wall. Connects to: pockets in body.
module grip() {
    if (grip_on) {
        grip_band(grip_edge_mm);
        grip_band(clip_width_mm - grip_edge_mm - grip_height_mm);
    }
}

// First-color part: the clip with pockets for the inlay and the grip bands.
module body() {
    difference() { clip_body(); inlay(); grip(); }
}

module debug_axes(length = 50) {
    color("red")   cylinder(h=length, r=1, $fn=16);                   // Z
    color("green") rotate([0,90,0]) cylinder(h=length, r=1, $fn=16);  // X
    color("blue")  rotate([-90,0,0]) cylinder(h=length, r=1, $fn=16); // Y
}

module assembly_colored() {
    color([0.13, 0.13, 0.14]) body();
    color([0.69, 0.69, 0.68]) inlay();
    color("orangered") grip();
}

module assembly() {
    if (part == "body")  body();
    if (part == "inlay") inlay();
    if (part == "grip")  grip();
    if (part == "all")   { body(); inlay(); grip(); }
}

assembly();
