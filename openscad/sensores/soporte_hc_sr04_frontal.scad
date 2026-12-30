// ===================================================
// URDINO ROBOT - Soporte sensor ultrasónico frontal
// Versión 1.0
// ===================================================

sensor_width        = 45.5;
sensor_height       = 20.5;
sensor_hole_dist    = 42;
sensor_hole_d       = 2.2;
wall                = 2;
base_thickness      = 3;
tilt_angle          = 5;
mount_screw_d       = 3.2;
mount_distance      = 28;

fn = 40;

module hc_sr04_support() {
    difference() {
        union() {
            translate([-mount_distance/2 - 6, -12, 0])
            cube([mount_distance + 12, 24, base_thickness]);
            
            translate([0, 0, base_thickness])
            rotate([-tilt_angle, 0, 0])
            difference() {
                translate([-sensor_width/2 - wall, -8, 0])
                cube([sensor_width + wall*2, 18, sensor_height + 4]);
                
                translate([-sensor_width/2, -6, 2])
                cube([sensor_width, 16, sensor_height + 3]);
            }
        }
        
        for (x = [-mount_distance/2, mount_distance/2]) {
            translate([x, 0, -1])
            cylinder(h = base_thickness + 2, d = mount_screw_d, $fn = 20);
        }
        
        translate([0, 0, base_thickness])
        rotate([-tilt_angle, 0, 0])
        for (x = [-sensor_hole_dist/2, sensor_hole_dist/2]) {
            translate([x, 2, 6])
            rotate([90, 0, 0])
            cylinder(h = 20, d = sensor_hole_d, $fn = 16);
        }
        
        translate([0, 0, base_thickness])
        rotate([-tilt_angle, 0, 0]) {
            translate([-13, -9, 10])
            rotate([90, 0, 0])
            cylinder(h = 12, d = 16, $fn = 30);
            
            translate([13, -9, 10])
            rotate([90, 0, 0])
            cylinder(h = 12, d = 16, $fn = 30);
        }
    }
}

hc_sr04_support();
