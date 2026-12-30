// URDINO - Anillos estructurales 1-6
fn=100;
module structural_ring(outer_d, inner_d, height, screw_r_lower, screw_r_upper, ang_lo=0, ang_up=22.5) {
    wall=(outer_d-inner_d)/2;
    difference() {
        cylinder(h=height, d=outer_d, $fn=fn);
        translate([0,0,-1]) cylinder(h=height+2, d=inner_d, $fn=fn);
        for(i=[0:7]) { angle=i*45+ang_lo; rotate([0,0,angle]) translate([screw_r_lower,0,-1]) cylinder(h=height+2,d=3.2,$fn=20); }
        for(i=[0:7]) { angle=i*45+ang_up; rotate([0,0,angle]) translate([screw_r_upper,0,-1]) cylinder(h=height+2,d=3.2,$fn=20); }
    }
    for(i=[0:3]) rotate([0,0,i*90+45]) translate([inner_d/2-1,-1.5,0]) cube([wall+2,3,height*0.7]);
}
module anillo_1() { structural_ring(226,190,22,104,100); }
module anillo_2() { structural_ring(212,176,24,100,95,22.5,0); }
module anillo_3() { structural_ring(196,160,26,95,90); }
module anillo_4() { structural_ring(178,142,26,90,84,22.5,0); }
module anillo_5() { structural_ring(160,124,26,84,78); }
module anillo_6() { structural_ring(142,106,26,78,72,22.5,0); }
anillo_1();
