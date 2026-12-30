// URDINO - Soporte INMP441 delantero
mic_width=14; mic_height=18; wall=1.6; base_thickness=2.5; frame_depth=5; screw_d=2.7; screw_distance=20; acoustic_hole_d=3.5; fn=40;
module inmp441_support() {
    difference() {
        union() {
            translate([-screw_distance/2-5,-10,0]) cube([screw_distance+10,20,base_thickness]);
            translate([-mic_width/2-wall,-mic_height/2-wall,base_thickness]) cube([mic_width+wall*2,mic_height+wall*2,frame_depth]);
        }
        translate([-mic_width/2-0.2,-mic_height/2-0.2,base_thickness+0.8]) cube([mic_width+0.4,mic_height+0.4,frame_depth]);
        translate([0,-mic_height/2-wall-1,base_thickness+2.5]) rotate([90,0,0]) cylinder(h=6,d=acoustic_hole_d,$fn=30);
        translate([-5,mic_height/2-2,base_thickness+1]) cube([10,wall+6,5]);
        for(x=[-screw_distance/2,screw_distance/2]) translate([x,0,-1]) cylinder(h=base_thickness+2,d=screw_d,$fn=20);
    }
    translate([-mic_width/2+1,-mic_height/2+1,base_thickness+frame_depth-1.2]) cube([3,2,1.2]);
    translate([mic_width/2-4,-mic_height/2+1,base_thickness+frame_depth-1.2]) cube([3,2,1.2]);
}
inmp441_support();
