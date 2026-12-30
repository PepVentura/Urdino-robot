// ===================================================
// URDINO ROBOT - Tapa inferior de la base
// Versión 1.1 (ajustada a imanes 6x2 mm)
// ===================================================

base_diameter       = 230;
cover_diameter      = 224;
cover_thickness     = 3;
rim_height          = 5;
rim_thickness       = 2.2;

// Imanes 6x2 mm N45
magnet_d            = 6.3;
magnet_depth        = 2.2;
num_magnets         = 6;
magnet_radius       = 100;

cable_slot_width    = 20;
cable_slot_depth    = 10;

fn = 90;

module bottom_cover() {
    difference() {
        union() {
            cylinder(h = cover_thickness, d = cover_diameter, $fn = fn);
            
            difference() {
                cylinder(h = cover_thickness + rim_height, d = cover_diameter, $fn = fn);
                translate([0, 0, -1])
                cylinder(h = cover_thickness + rim_height + 2, 
                         d = cover_diameter - rim_thickness*2, $fn = fn);
            }
        }
        
        // Huecos para imanes
        for (i = [0 : num_magnets-1]) {
            angle = i * (360 / num_magnets);
            rotate([0, 0, angle])
            translate([magnet_radius, 0, cover_thickness - magnet_depth])
            cylinder(h = magnet_depth + 1, d = magnet_d, $fn = 30);
        }
        
        // Ranura trasera (cables + posible micrófono)
        translate([-cable_slot_width/2, -cover_diameter/2 + 4, -1])
        cube([cable_slot_width, cable_slot_depth + 6, cover_thickness + 2]);
        
        // Ventilación
        for (r = [45, 65, 85]) {
            for (a = [0 : 30 : 359]) {
                rotate([0, 0, a])
                translate([r, 0, -1])
                cylinder(h = cover_thickness + 2, d = 3.5, $fn = 16);
            }
        }
        
        // Acceso central
        translate([0, 0, -1])
        cylinder(h = cover_thickness + 2, d = 28, $fn = 40);
    }
}

bottom_cover();
