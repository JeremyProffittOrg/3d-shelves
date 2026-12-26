// X right, Y rearward, Z up. Shelf underside is Z=0.
// Components: inherited rail base Z=-25..10, cabinet above, removable drawers.
use <77-inch-industrial-shelves-280mm-deep-organizer.scad>
width_mm = 280;
depth_mm = 230;
base_mm = 10;
divider_mm = 5;
back_mm = 5;
columns = 3;
rows = 3;
side_clearance_mm = 0.5;
top_clearance_mm = 1;
drawer_wall_mm = 2.5;
inside_height_mm = 50.8;
handle_reach_mm = 19.05;
handle_drop_mm = 4;
handle_thickness_mm = 3.2;
handle_steps = 24;
corner_radius_mm = 4;
nose_round_mm = 1.2;
grip_chamfer_mm = 0.8;
opening_mm = (width_mm - (columns+1)*divider_mm)/columns;
drawer_width_mm = opening_mm - 2*side_clearance_mm;
drawer_depth_mm = depth_mm - back_mm;
drawer_height_mm = inside_height_mm + drawer_wall_mm;
opening_height_mm = drawer_height_mm + top_clearance_mm;
case_height_mm = rows*(opening_height_mm + divider_mm);
epsilon_mm = 0.1;

// Full-width pull at the front rim. Local X projects forward, local Y points down.
module handle() {
    reach = handle_reach_mm;
    function drop(x) = handle_drop_mm*pow(x/reach,2);
    top = [for (i=[0:handle_steps]) let(x=i*(reach-nose_round_mm)/handle_steps)
        [x,drop(x)]];
    // Blend the curved top into the vertical nose with a quadratic arc.
    nose = [for (i=[1:12]) let(t=i/12, x=reach-nose_round_mm*pow(1-t,2))
        [x,drop(x)+nose_round_mm*t*t]];
    bevel_start = reach-grip_chamfer_mm;
    bevel = [reach,drop(bevel_start)+handle_thickness_mm-grip_chamfer_mm];
    underside = [for (i=[handle_steps:-1:0]) let(x=i*bevel_start/handle_steps)
        [x,drop(x)+handle_thickness_mm]];
    intersection() {
        translate([0,0,drawer_height_mm])
            multmatrix([[0,0,1,0],[-1,0,0,0],[0,-1,0,0],[0,0,0,1]])
                linear_extrude(height=drawer_width_mm)
                    polygon(concat(top,nose,[bevel],underside));
        // Round only the two exposed corners. The root stays full width.
        linear_extrude(height=drawer_height_mm+epsilon_mm)
            hull() {
                translate([0,-epsilon_mm]) square([drawer_width_mm,epsilon_mm]);
                for (x=[corner_radius_mm,drawer_width_mm-corner_radius_mm])
                    translate([x,corner_radius_mm-reach])
                        circle(r=corner_radius_mm,$fn=64);
            }
    }
}

// Front-left at origin, flat bottom. Pull extends forward outside the cabinet.
module drawer() {
    difference() {
        cube([drawer_width_mm, drawer_depth_mm, drawer_height_mm]);
        translate([drawer_wall_mm, drawer_wall_mm, drawer_wall_mm])
            cube([drawer_width_mm-2*drawer_wall_mm, drawer_depth_mm-2*drawer_wall_mm,
                  inside_height_mm+epsilon_mm]);
    }
    handle();
}

// Full-width base without the organizer lip so the bottom drawers slide out.
module cabinet() {
    difference() {
        union() {
            shelf_body();
            drop_wall_a();
            drop_wall_b();
            translate([0,0,base_mm-epsilon_mm])
                cube([width_mm,depth_mm,case_height_mm+epsilon_mm]);
        }
        zip_tie_slots();
        for (col=[0:columns-1], row=[0:rows-1])
            translate([divider_mm+col*(opening_mm+divider_mm), -epsilon_mm,
                       base_mm+row*(opening_height_mm+divider_mm)])
                cube([opening_mm,drawer_depth_mm+epsilon_mm,opening_height_mm]);
    }
}
cabinet();
