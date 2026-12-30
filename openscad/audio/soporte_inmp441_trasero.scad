// URDINO - Soporte INMP441 trasero
mic_width=14; mic_height=18; wall=1.6; base_thickness=2.8; frame_depth=5.5; screw_d=2.7; screw_distance=22; acoustic_hole_d=3.8; fn=40;
module inmp441_rear_support() {
    difference() {
        union() {
            translate([-screw_distance/2-6,-11,0]) cube([screw_distance+12,22,base_thickness]);
            translate([-mic_width/2-wall,-mic_height/2-wall,base_thickness]) cube([mic_width+wall*2,mic_height+wall*2,frame_depth]);
            translate([-mic_width/2-wall-1,mic_height/2+wall-1,base_thickness]) cube([mic_width+wall*2+2,3,frame_depth+1]);
        }
        translate([-mic_width/2-0.25,-mic_height/2-0.25,base_thickness+0.9]) cube([mic_width+0.5,mic_height+0.5,frame_depth]);
        translate([0,mic_height/2+wall-1,base_thickness+2.8]) rotate([-90,0,0]) cylinder(h=8,d=acoustic_hole_d,$fn=30);
        translate([-5,-mic_height/2-wall-2,base_thickness+1]) cube([10,6,5]);
        for(x=[-screw_distance/2,screw_distance/2]) translate([x,0,-1]) cylinder(h=base_thickness+2,d=screw_d,$fn=20);
    }
    translate([-mic_width/2+1.5,mic_height/2-3,base_thickness+frame_depth-1.3]) cube([2.5,2.5,1.3]);
    translate([mic_width/2-4,mic_height/2-3,base_thickness+frame_depth-1.3]) cube([2.5,2.5,1.3]);
}
inmp441_rear_support();
