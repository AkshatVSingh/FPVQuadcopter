// Nano225 FPV Quadcopter Parametric Frame
// Units: millimeters
// Open in OpenSCAD. Set PART to one of:
// "bottom", "top", "guard", "payload", "battery_saddle", "camera_mount", "assembly_preview"

PART = "assembly_preview";
$fn = 72;

wheelbase = 125;
arm_center = wheelbase/(2*sqrt(2));
plate_t = 2.0;
top_t = 1.5;
arm_w = 13.6;
motor_pad_r = 12.5;
prop_guard_outer_r = 38;
prop_guard_inner_r = 32.3;

module rounded_square(size=[40,30], r=5){
    hull(){
        translate([ size[0]/2-r,  size[1]/2-r]) circle(r=r);
        translate([-size[0]/2+r,  size[1]/2-r]) circle(r=r);
        translate([ size[0]/2-r, -size[1]/2+r]) circle(r=r);
        translate([-size[0]/2+r, -size[1]/2+r]) circle(r=r);
    }
}

module slot(w=20,h=3.2){ square([w,h], center=true); }

module motor_holes(cx, cy){
    translate([cx,cy]) circle(r=3.2);
    for(dx=[-4.5,4.5]) for(dy=[-4.5,4.5]) translate([cx+dx, cy+dy]) circle(r=1.15);
}

module fc_holes(){
    for(x=[-12.75,12.75]) for(y=[-12.75,12.75]) translate([x,y]) circle(r=1.25);
}

module arm_to(cx,cy){
    hull(){
        translate([0,0]) circle(r=arm_w/2);
        translate([cx,cy]) circle(r=arm_w/2);
    }
}

module bottom_2d(){
    difference(){
        union(){
            rounded_square([46,40],8);
            translate([0,49]) rounded_square([26,18],5);
            translate([0,-49]) rounded_square([24,14],4);
            for(sx=[-1,1]) for(sy=[-1,1]){
                arm_to(sx*arm_center, sy*arm_center);
                translate([sx*arm_center, sy*arm_center]) circle(r=motor_pad_r);
            }
        }
        fc_holes();
        translate([0,-2.4]) slot(20,3.2);
        translate([0,2.4]) slot(20,3.2);
        translate([0,21]) rounded_square([16,10],3);
        translate([0,-21]) rounded_square([16,10],3);
        for(sx=[-1,1]) for(sy=[-1,1]) motor_holes(sx*arm_center, sy*arm_center);
    }
}

module top_2d(){
    difference(){
        rounded_square([54,42],7);
        fc_holes();
        translate([-17,0]) slot(10,6);
        translate([17,0]) slot(10,6);
    }
}

module payload_2d(){
    difference(){
        rounded_square([64,40],7);
        fc_holes();
        translate([-18.5,-5]) slot(11,4);
        translate([ 18.5,-5]) slot(11,4);
        translate([-18.5, 5]) slot(11,4);
        translate([ 18.5, 5]) slot(11,4);
    }
}

module prop_guard_2d(){
    difference(){
        union(){
            for(sx=[-1,1]) for(sy=[-1,1]){
                translate([sx*arm_center, sy*arm_center]) difference(){
                    circle(r=prop_guard_outer_r);
                    circle(r=prop_guard_inner_r);
                }
                hull(){
                    translate([sx*arm_center, sy*arm_center]) circle(r=2.0);
                    translate([0,0]) circle(r=2.0);
                }
            }
            hull(){ translate([ arm_center, arm_center]) circle(r=1.6); translate([-arm_center, arm_center]) circle(r=1.6); }
            hull(){ translate([-arm_center, arm_center]) circle(r=1.6); translate([-arm_center,-arm_center]) circle(r=1.6); }
            hull(){ translate([-arm_center,-arm_center]) circle(r=1.6); translate([ arm_center,-arm_center]) circle(r=1.6); }
            hull(){ translate([ arm_center,-arm_center]) circle(r=1.6); translate([ arm_center, arm_center]) circle(r=1.6); }
        }
        rounded_square([28,28],6);
    }
}

module battery_saddle(){
    translate([0,-19,2.5]) cube([58,5,5], center=true);
    translate([0, 19,2.5]) cube([58,5,5], center=true);
    translate([-29,0,1.5]) cube([6,38,3], center=true);
    translate([ 29,0,1.5]) cube([6,38,3], center=true);
    translate([0,-4,2.5]) cube([16,3,5], center=true);
    translate([0, 4,2.5]) cube([16,3,5], center=true);
}

module camera_mount(){
    cube([28,16,3], center=true);
    translate([0,9.5,11]) rotate([-20,0,0]) cube([28,2.5,18], center=true);
    translate([-15,0,8]) cube([2,18,16], center=true);
    translate([ 15,0,8]) cube([2,18,16], center=true);
}

module payload_tray(){ linear_extrude(height=1.6) payload_2d(); }
module bottom_plate(){ linear_extrude(height=plate_t) bottom_2d(); }
module top_plate(){ linear_extrude(height=top_t) top_2d(); }
module prop_guard(){ linear_extrude(height=6) prop_guard_2d(); }

module assembly_preview(){
    color("black") bottom_plate();
    translate([0,0,8]) color("gray") top_plate();
    translate([0,0,13]) color("green") payload_tray();
    translate([0,-3,-8]) color("blue") battery_saddle();
    translate([0,50,2]) color("red") camera_mount();
    color([0.2,0.2,0.2,0.2]) prop_guard();
    for(sx=[-1,1]) for(sy=[-1,1]) translate([sx*arm_center, sy*arm_center,4]) color("silver") cylinder(h=12, r=7, center=true);
}

if(PART == "bottom") bottom_plate();
if(PART == "top") top_plate();
if(PART == "guard") prop_guard();
if(PART == "payload") payload_tray();
if(PART == "battery_saddle") battery_saddle();
if(PART == "camera_mount") camera_mount();
if(PART == "assembly_preview") assembly_preview();
