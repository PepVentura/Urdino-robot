// URDINO - Soporte rueda loca (ball caster) v1.0
base_width=32; base_length=40; base_thickness=4; wall_height=12;
screw_distance_x=22; screw_distance_y=28; screw_d=3.2;
ball_diameter=16; ball_hole_d=ball_diameter+0.8; ball_retention=1.8; fn=60;

module caster_mount() {
    difference() {
        union() {
            translate([-base_width/2,-base_length/2,0]) cube([base_width,base_length,base_thickness]);
            translate([-base_width/2,-base_length/2,base_thickness]) cube([3,base_length,wall_height]);
            translate([base_width/2-3,-base_length/2,base_thickness]) cube([3,base_length,wall_height]);
            translate([-base_width/2,-base_length/2,base_thickness]) cube([base_width,3,wall_height]);
            translate([-base_width/2,base_length/2-3,base_thickness]) cube([base_width,3,wall_height]);
        }
        for(x=[-screw_distance_x/2,screw_distance_x/2]) for(y=[-screw_distance_y/2,screw_distance_y/2])
            translate([x,y,-1]) cylinder(h=base_thickness+2, d=screw_d, $fn=20);
        translate([0,0,base_thickness+wall_height-ball_retention]) sphere(d=ball_hole_d, $fn=fn);
        translate([0,0,-1]) cylinder(h=base_thickness+wall_height+2, d=ball_diameter-1.5, $fn=fn);
    }
}
caster_mount();
