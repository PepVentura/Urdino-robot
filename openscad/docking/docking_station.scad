// URDINO - Docking Station
dock_width=160; dock_length=140; dock_height=18; contact_spacing=28; contact_diameter=9; contact_height=6;
guide_width=12; guide_height=10; fn=60;
module docking_station() {
    difference() {
        union() {
            translate([-dock_width/2,-dock_length/2,0]) cube([dock_width,dock_length,dock_height]);
            hull() {
                translate([-dock_width/2,dock_length/2-2,0]) cube([dock_width,2,dock_height]);
                translate([-dock_width/2-15,dock_length/2+35,0]) cube([dock_width+30,2,1]);
            }
            for(x=[-1,1]) translate([x*(dock_width/2-8),-20,dock_height]) cube([guide_width,70,guide_height]);
            for(x=[-contact_spacing/2,contact_spacing/2]) translate([x,10,dock_height]) cylinder(h=contact_height,d=contact_diameter+4,$fn=fn);
        }
        for(x=[-contact_spacing/2,contact_spacing/2]) {
            translate([x,10,dock_height-1]) cylinder(h=contact_height+3,d=contact_diameter,$fn=fn);
            translate([x,10,-1]) cylinder(h=dock_height+2,d=4,$fn=20);
        }
        translate([-6,-dock_length/2+10,-1]) cube([12,80,6]);
        for(x=[-50,0,50]) for(y=[-40,20]) translate([x,y,-1]) cylinder(h=dock_height+2,d=8,$fn=20);
        translate([-dock_width/2-5,dock_length/2+10,0]) rotate([20,0,0]) cube([dock_width+10,50,20]);
    }
}
docking_station();
