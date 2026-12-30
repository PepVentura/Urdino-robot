// ===================================================
// URDINO ROBOT - Tapa superior + Cuerna (cámara modular)
// Versión 1.0
// ===================================================

top_outer_d         = 140;
top_inner_d         = 50;
top_thickness       = 4;
edge_height         = 6;
screw_radius        = 72;
screw_d             = 3.2;
num_screws          = 8;
horn_base_d         = 48;
horn_base_height    = 12;

fn = 90;

module top_cover() {
    difference() {
        union() {
            cylinder(h = top_thickness, d = top_outer_d, $fn = fn);
            
            difference() {
                cylinder(h = top_thickness + edge_height, d = top_outer_d, $fn = fn);
                translate([0, 0, -1])
                cylinder(h = top_thickness + edge_height + 2, d = top_outer_d - 5, $fn = fn);
            }
            
            translate([0, 0, top_thickness])
            cylinder(h = horn_base_height, d = horn_base_d, $fn = fn);
        }
        
        translate([0, 0, -1])
        cylinder(h = top_thickness + horn_base_height + 2, d = top_inner_d, $fn = 60);
        
        for (i = [0 : num_screws-1]) {
            angle = i * (360 / num_screws);
            rotate([0, 0, angle])
            translate([screw_radius, 0, -1])
            cylinder(h = top_thickness + 2, d = screw_d, $fn = 20);
        }
        
        for (i = [0 : 3]) {
            angle = i * 90;
            rotate([0, 0, angle])
            translate([18, 0, top_thickness + 2])
            cylinder(h = horn_base_height, d = 2.7, $fn = 20);
        }
    }
}

// Cuerna modular
horn_height         = 55;
horn_base_d2        = 46;
horn_top_d          = 28;
wall                = 2.2;
camera_width        = 16;
camera_height       = 12;
camera_depth        = 10;
camera_tilt         = 12;

module horn() {
    difference() {
        cylinder(h = horn_height, d1 = horn_base_d2, d2 = horn_top_d, $fn = fn);
        
        translate([0, 0, -1])
        cylinder(h = horn_height + 2, d1 = horn_base_d2 - wall*2, d2 = horn_top_d - wall*2, $fn = fn);
        
        translate([0, 0, horn_height - 18])
        rotate([camera_tilt, 0, 0])
        translate([-camera_width/2, -camera_depth/2 - 5, 0])
        cube([camera_width, camera_depth + 10, camera_height]);
        
        translate([0, -horn_top_d/2 + 2, horn_height - 14])
        rotate([camera_tilt, 0, 0])
        cube([camera_width + 2, 10, camera_height - 2], center = true);
        
        for (i = [0 : 3]) {
            angle = i * 90;
            rotate([0, 0, angle])
            translate([16, 0, -1])
            cylinder(h = 12, d = 2.7, $fn = 20);
        }
    }
}

top_cover();
translate([0, 0, 30]) horn();
