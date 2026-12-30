// ===================================================
// URDINO ROBOT - Plataforma interna de electrónica
// Versión 1.0
// ===================================================

platform_diameter   = 165;
platform_thickness  = 3.5;
edge_height         = 8;

mount_radius        = 72;
mount_screw_d       = 3.2;
num_mounts          = 4;

pi_hole_spacing_x   = 58;
pi_hole_spacing_y   = 49;
pi_screw_d          = 2.7;
pi_offset_x         = -25;
pi_offset_y         = 15;

fn = 80;

module electronics_platform() {
    difference() {
        union() {
            cylinder(h = platform_thickness, d = platform_diameter, $fn = fn);
            
            difference() {
                cylinder(h = platform_thickness + edge_height, d = platform_diameter, $fn = fn);
                translate([0, 0, -1])
                cylinder(h = platform_thickness + edge_height + 2, d = platform_diameter - 6, $fn = fn);
            }
        }
        
        for (i = [0 : num_mounts-1]) {
            angle = i * (360 / num_mounts);
            rotate([0, 0, angle])
            translate([mount_radius, 0, -1])
            cylinder(h = platform_thickness + edge_height + 2, d = mount_screw_d, $fn = 20);
        }
        
        // Agujeros Raspberry Pi 5
        translate([pi_offset_x, pi_offset_y, 0]) {
            for (x = [-pi_hole_spacing_x/2, pi_hole_spacing_x/2]) {
                for (y = [-pi_hole_spacing_y/2, pi_hole_spacing_y/2]) {
                    translate([x, y, -1])
                    cylinder(h = platform_thickness + 2, d = pi_screw_d, $fn = 20);
                }
            }
        }
        
        // Paso de cables
        translate([0, 0, -1])
        cylinder(h = platform_thickness + 2, d = 25, $fn = 40);
    }
    
    // Separadores para la Pi
    translate([pi_offset_x, pi_offset_y, platform_thickness]) {
        for (x = [-pi_hole_spacing_x/2, pi_hole_spacing_x/2]) {
            for (y = [-pi_hole_spacing_y/2, pi_hole_spacing_y/2]) {
                translate([x, y, 0])
                difference() {
                    cylinder(h = 5, d = 6, $fn = 20);
                    translate([0, 0, -1])
                    cylinder(h = 7, d = pi_screw_d, $fn = 20);
                }
            }
        }
    }
}

electronics_platform();
