// ===================================================
// URDINO ROBOT - Soporte motor de vibración (coin)
// Versión 1.0
// ===================================================

motor_diameter      = 12;
motor_thickness     = 3.5;
motor_clearance     = 0.4;
wall                = 1.8;
base_thickness      = 2.5;
holder_height       = 6;
screw_d             = 2.7;
screw_distance      = 18;

fn = 50;

module vibration_motor_support() {
    difference() {
        union() {
            translate([-screw_distance/2 - 5, -8, 0])
            cube([screw_distance + 10, 16, base_thickness]);
            
            translate([0, 0, base_thickness])
            cylinder(h = holder_height, d = motor_diameter + wall*2 + motor_clearance, $fn = fn);
        }
        
        translate([0, 0, base_thickness + 0.8])
        cylinder(h = holder_height + 1, d = motor_diameter + motor_clearance, $fn = fn);
        
        translate([0, -motor_diameter/2 - wall - 1, base_thickness + 1])
        cube([6, wall + 4, 5], center = true);
        
        for (x = [-screw_distance/2, screw_distance/2]) {
            translate([x, 0, -1])
            cylinder(h = base_thickness + 2, d = screw_d, $fn = 20);
        }
        
        translate([0, 0, base_thickness - 0.5])
        cylinder(h = 2, d = motor_diameter - 1.5, $fn = fn);
    }
    
    for (a = [40, 140, 220, 320]) {
        rotate([0, 0, a])
        translate([motor_diameter/2 + motor_clearance/2 - 0.3, 0, base_thickness + holder_height - 1.4])
        cube([1.2, 2, 1.2], center = true);
    }
}

vibration_motor_support();
