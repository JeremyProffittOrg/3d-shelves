// Compute shelf insert, mm. X right, Y toward cables, Z up. Origin at front left.
// Set tiny=true for 3 ThinkCentres instead of 2 GN100s. See design table in .md.
tiny = false;
variant = 0; // [0:Portal,1:Crossbrace,2:Louver,3:Porthole,4:Chevron,5:TwinArch,6:Honeycomb,7:Fin,8:Orbit,9:Diagonal]
assert(variant>=0 && variant<10 && floor(variant)==variant);
$fn=32;
width=270;
foot_depth=220;
foot=4;
deck=5;
tiers=tiny?3:2;
device=tiny?[179,182,34.5]:[150,150,50.5];
brick=tiny?[64,162,40]:[72,162,23];
fit=0.6;
guide=3;
stop=10;
front=4;
wall=6;
inset=tiny?9:10;
air=20;
pitch=device.z+air+deck;
height=foot+deck+tiers*pitch;
fan_plane=tiny?241:217;
plate=5;
depth=fan_plane+plate;
fan_count=[5,4,6,5,4,5,6,4,5,6][variant];
fan_z=[0,1,0,2,1,0,2,0,1,0][variant];
bank=fan_z==0?height-deck-23:fan_z==1?foot+deck+floor((tiers-1)/2)*pitch+(pitch-deck)/2:foot+deck+23;
fan_pitch=44;
fan_bore=35;
screw_pitch=32;
screw_bore=3.4;
left=variant%2==1;
pc=inset+fit;
ps=width-inset-fit-brick.x;
assert(fan_plane-front-device.y>=50.8);
assert(ps-pc-device.x>2*(fit+guide));
assert(width<274 && foot_depth<224 && foot>3);

// Soft-ended slots in the active 2D plane.
module slot(x,y,l,w,a=0) {
    translate([x,y]) rotate(a) hull()
        for (s=[-1,1]) translate([s*(l-w)/2,0]) circle(d=w,$fn=16);
}

// Cutouts leave continuous posts and a load path at each deck.
module vents(h) {
    mid=h/2;
    len=depth-36;
    if(variant==0) slot(depth/2,mid,len,h-18);
    if(variant==1)
        for (x=[depth/2-47,depth/2+47])
            for (a=[0:90:270])
                translate([x,mid]) scale([1, (h-16)/88]) rotate(a)
                    polygon([[0,6],[36,42],[-36,42]]);
    if(variant==2)
        for(i=[-1:1]) slot(depth/2,mid+i*13,len,8);
    if(variant==3)
        for(i=[-2:2]) translate([depth/2+39*i,mid]) circle(d=32);
    if(variant==4)
        for(i=[-1:1],s=[-1,1]) slot(depth/2+60*i+s*13,mid,42,10,-s*56);
    if(variant==5)
        for(s=[-1,1]) slot(depth/2+s*49,mid,86,h-20);
    if(variant==6)
        for(i=[-3:3],s=[-1,1]) translate([depth/2+i*25+s*6.25,mid+s*10])
            circle(r=10,$fn=6);
    if(variant==7)
        for(i=[-6:6]) slot(depth/2+14*i,mid,h-16,8,90);
    if(variant==8)
        for(i=[-3:3]) translate([depth/2+28*i,mid]) circle(d=26-4*abs(i));
    if(variant==9)
        for(i=[-4:4]) slot(depth/2+19*i,mid,h-15,10,63);
}

// Local XY is depth / height. Side panels extend to the rear fan plate.
module side(x) {
    translate([x,0,foot]) multmatrix([[0,0,1,0],[1,0,0,0],[0,1,0,0],[0,0,0,1]])
        linear_extrude(height=wall) difference() {
            square([depth,height-foot]);
            for(i=[0:tiers-1]) translate([0,deck+i*pitch]) vents(pitch-deck);
        }
}

// Hardware drops behind the front stops. Straight 5 mm corner returns leave
// the original 140 and 62 mm clear central openings on the GN100 cases.
module cradle(x,body) {
    end=front+body.y+fit;
    for(s=[0,1]) {
        translate([s?x+body.x+fit:x-fit-guide,0,0])
            cube([guide,end+guide,stop]);
        translate([s?x+body.x-5:x-fit,end,0])
            cube([5+fit,guide,stop]);
        translate([s?x+body.x*0.75:x-fit,0,0])
            cube([body.x/4+fit,guide,stop]);
    }
}

// Free through-deck cable paths, with 3 mm inside corner radii.
module window(x,body,length) {
    w=body.x*0.8;
    translate([x+(body.x-w)/2+3,front+body.y+12.7+3,-1])
        linear_extrude(height=deck+2) offset(r=3,$fn=20) square([w-6,length-6]);
}

// One deck per unit. The bottom plinth sits inside the cabinet recess.
module level(i) {
    translate([0,0,foot+i*pitch]) {
        difference() {
            cube([width,depth,deck]);
            window(pc,device,38.1);
            window(ps,brick,26.1);
        }
        translate([0,0,deck]) {
            cradle(pc,device);
            cradle(ps,brick);
        }
    }
}

// Fans attach outside the rear face. Cut all holes through the joined
// structure, including any deck which lines up with the row.
module fan_holes() {
    for(i=[0:fan_count-1])
        translate([width/2+(i-(fan_count-1)/2)*fan_pitch,depth+1,bank])
            rotate([90,0,0]) {
                cylinder(d=fan_bore,h=plate+2,$fn=48);
                for(x=[-1,1],y=[-1,1])
                    translate([x*screw_pitch/2,y*screw_pitch/2,0])
                        cylinder(d=screw_bore,h=plate+2,$fn=16);
            }
}

// Full-width rear beam, open cable exits, ventilated roof and side skins.
module enclosure() {
    difference() {
        union() {
            cube([width,foot_depth,foot]);
            for(i=[0:tiers-1]) level(i);
            side(0);
            side(width-wall);
            translate([0,fan_plane,bank-22]) cube([width,plate,44]);
            translate([0,0,height-deck]) linear_extrude(height=deck)
                difference() {
                    square([width,depth]);
                    for(x=[width/4,3*width/4])
                        translate([x,0]) rotate(90) translate([0,-50]) vents(100);
                }
        }
        fan_holes();
    }
}
if(left) translate([width,0,0]) mirror([1,0,0]) enclosure();
else enclosure();
