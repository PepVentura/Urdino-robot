// ===================================================
// URDINO ROBOT - Base inferior
// Versión 1.1
// ===================================================

base_diameter       = 230;
base_thickness      = 4;
wall_height         = 18;
wall_thickness      = 3;

wheel_distance      = 170;
wheel_cutout_width  = 28;
wheel_cutout_depth  = 55;

caster_offset_y     = 78;
caster_hole_d       = 8.5;

screw_d             = 3.2;
fn                  = 80;

module base_inferior() {
    difference() {
        union() {
            cylinder(h = base_thickness, d = base_diameter, $fn = fn);
            
            translate([0, 0, base_thickness])
            difference() {
                cylinder(h = wall_height, d = base_diameter, $fn = fn);
                cylinder(h = wall_height + 1, d = base_diameter - 2*wall_thickness, $fn = fn);
            }
        }
        
        // Huecos laterales para las ruedas
        for (side = [-1, 1]) {
            translate([side * (wheel_distance/2), 0, -1])
            cube([wheel_cutout_width, wheel_cutout_depth, base_thickness + wall_height + 2], center = true);
        }
        
        // Agujero rueda loca
        translate([0, caster_offset_y, -1])
        cylinder(h = base_thickness + 2, d = caster_hole_d, $fn = 40);
        
        // Agujeros de fijación superior
        for (a = [0 : 45 : 315]) {
            rotate([0, 0, a])
            translate([base_diameter/2 - 11, 0, -1])
            cylinder(h = base_thickness + 2, d = screw_d, $fn = 20);
        }
        
        // Agujeros para soportes de motores
        for (side = [-1, 1]) {
            translate([side * (wheel_distance/2 - 6), -18, -1])
            cylinder(h = base_thickness + 2, d = screw_d, $fn = 20);
            
            translate([side * (wheel_distance/2 - 6), 12, -1])
            cylinder(h = base_thickness + 2, d = screw_d, $fn = 20);
        }
    }
}

base_inferior();
