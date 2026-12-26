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
handle_width_mm = 19.05;
handle_reach_mm = 18;
handle_drop_mm = 4;
handle_thickness_mm = 3.2;
handle_steps = 24;
opening_mm = (width_mm - (columns+1)*divider_mm)/columns;
drawer_width_mm = opening_mm - 2*side_clearance_mm;
drawer_depth_mm = depth_mm - back_mm;
drawer_height_mm = inside_height_mm + drawer_wall_mm;
opening_height_mm = drawer_height_mm + top_clearance_mm;
case_height_mm = rows*(opening_height_mm + divider_mm);
epsilon_mm = 0.1;

// Centered pull at the front rim. Local X projects forward, local Y points down.
module handle() {
    top = [for (i=[0:handle_steps]) let(t=i/handle_steps)
        [t*handle_reach_mm,handle_drop_mm*t*t]];
    underside = [for (i=[handle_steps:-1:0]) let(t=i/handle_steps)
        [t*handle_reach_mm,handle_drop_mm*t*t+handle_thickness_mm]];
    translate([(drawer_width_mm-handle_width_mm)/2,0,drawer_height_mm])
        multmatrix([[0,0,1,0],[-1,0,0,0],[0,-1,0,0],[0,0,0,1]])
            linear_extrude(height=handle_width_mm)
                polygon(concat(top,underside));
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
