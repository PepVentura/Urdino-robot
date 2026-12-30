// URDINO - Placa de contactos de carga
plate_width=70; plate_length=45; plate_thickness=3; contact_diameter=8; contact_spacing=28; contact_depth=1.8;
screw_d=3.2; screw_distance_x=54; screw_distance_y=30; cable_channel_w=8; cable_channel_d=3; fn=50;
module charging_contacts_plate() {
    difference() {
        hull() for(x=[-1,1]) for(y=[-1,1]) translate([x*(plate_width/2-4),y*(plate_length/2-4),0]) cylinder(h=plate_thickness,r=4,$fn=30);
        for(x=[-contact_spacing/2,contact_spacing/2]) {
            translate([x,0,plate_thickness-contact_depth]) cylinder(h=contact_depth+1,d=contact_diameter,$fn=fn);
            translate([x,0,-1]) cylinder(h=plate_thickness+2,d=3.5,$fn=20);
        }
        for(x=[-screw_distance_x/2,screw_distance_x/2]) for(y=[-screw_distance_y/2,screw_distance_y/2])
            translate([x,y,-1]) cylinder(h=plate_thickness+2,d=screw_d,$fn=20);
        translate([-cable_channel_w/2,plate_length/2-12,plate_thickness-cable_channel_d]) cube([cable_channel_w,15,cable_channel_d+1]);
        translate([-contact_spacing/2,12,plate_thickness-0.6]) { cube([6,1.2,1],center=true); cube([1.2,6,1],center=true); }
        translate([contact_spacing/2,12,plate_thickness-0.6]) cube([6,1.2,1],center=true);
    }
}
charging_contacts_plate();
