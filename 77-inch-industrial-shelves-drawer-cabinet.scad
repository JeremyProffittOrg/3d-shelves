// X right, Y rearward, Z up. Shelf underside is Z=0.
// Components: rail mount Z=-25..10, cabinet above, removable drawers.
use <77-inch-industrial-shelves-280mm-deep-organizer.scad>
width_mm = 280;
depth_mm = 230;
base_mm = 10;
rim_mm = 3;
edge_mm = 1;
// Mounts are [front Y, thickness, drop] for the original 16 mm rail.
mounts = [[160,5,25],[122,22,10]];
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

// Rounded rectangular sections along local Z. An open cutter flares at
// the last millimeter to roll the mouth into the surrounding flat face.
module rounded_box(size, open_top=false) {
    r = edge_mm;
    steps = 8;
    h = size.z;
    // Keep the corner points distinct at the flat ends of the fillet.
    tip = 0.01;
    lower = [for (a=[0:90/steps:90]) [r*(1-cos(a)),max(tip,r*sin(a))]];
    upper = open_top
        ? concat([for (a=[0:90/steps:90]) [h-r+r*sin(a),r*(2-cos(a))]],
                 [[h+epsilon_mm,2*r]])
        : [for (a=[90:-90/steps:0]) [h-r*(1-cos(a)),max(tip,r*sin(a))]];
    rings = concat(lower,upper);
    corners = [[size.x-r,size.y-r],[r,size.y-r],[r,r],[size.x-r,r]];
    points = [for (ring=rings, q=[0:3], i=[0:steps])
        let(a=90*(q+i/steps))
        [corners[q].x+ring.y*cos(a),corners[q].y+ring.y*sin(a),ring.x]];
    count = 4*(steps+1);
    sides = [for (j=[0:len(rings)-2], i=[0:count-1])
        let(k=j*count+i, next=j*count+(i+1)%count)
        each [[k,k+count,next+count],[k,next+count,next]]];
    polyhedron(points,concat(sides,
        [[for(i=[0:count-1]) i], [for(i=[1:count]) len(points)-i]]),convexity=10);
}

// Outer case Z=0..190.9. The tray floor stays at the old roof height.
// Keep the original rail positions and underside zip-tie channels.
module cabinet() {
    roof = base_mm+case_height_mm;
    difference() {
        union() {
            rounded_box([width_mm,depth_mm,roof+rim_mm]);
            for (wall=mounts)
                translate([0,wall.x,-wall.z])
                    rounded_box([width_mm,wall.y,wall.z+2*edge_mm]);
        }
        zip_tie_slots();
        translate([rim_mm,rim_mm,roof])
            rounded_box([width_mm-2*rim_mm,depth_mm-2*rim_mm,rim_mm],true);
        for (col=[0:columns-1], row=[0:rows-1])
            translate([divider_mm+col*(opening_mm+divider_mm),drawer_depth_mm,
                       base_mm+row*(opening_height_mm+divider_mm)])
                rotate([90,0,0])
                    rounded_box([opening_mm,opening_height_mm,drawer_depth_mm],true);
    }
}
cabinet();
