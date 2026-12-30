// ===================================================
// URDINO ROBOT - Soporte sensor ultrasónico lateral/trasero
// Versión 1.0
// ===================================================

sensor_width        = 45.5;
sensor_height       = 20.5;
sensor_hole_dist    = 42;
sensor_hole_d       = 2.2;
wall                = 2.2;
base_thickness      = 3.5;
side_angle          = 25;
mount_screw_d       = 3.2;
mount_distance      = 26;

fn = 40;

module side_hc_sr04_support() {
    difference() {
        union() {
            translate([-mount_distance/2 - 7, -10, 0])
            cube([mount_distance + 14, 20, base_thickness]);
            
            translate([0, 0, base_thickness])
            rotate([0, 0, side_angle])
            translate([-sensor_width/2 - wall, 0, 0])
            cube([sensor_width + wall*2, 16, sensor_height + 5]);
        }
        
        for (x = [-mount_distance/2, mount_distance/2]) {
            translate([x, 0, -1])
            cylinder(h = base_thickness + 2, d = mount_screw_d, $fn = 20);
        }
        
        translate([0, 0, base_thickness])
        rotate([0, 0, side_angle]) {
            translate([-sensor_width/2, 2, 2])
            cube([sensor_width, 16, sensor_height + 4]);
            
            for (x = [-sensor_hole_dist/2, sensor_hole_dist/2]) {
                translate([x, 8, 8])
                rotate([90, 0, 0])
                cylinder(h = 20, d = sensor_hole_d, $fn = 16);
            }
            
            translate([-13, -1, 10])
            rotate([90, 0, 0])
            cylinder(h = 12, d = 16, $fn = 30);
            
            translate([13, -1, 10])
            rotate([90, 0, 0])
            cylinder(h = 12, d = 16, $fn = 30);
        }
    }
}

side_hc_sr04_support();
