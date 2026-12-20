// ===================================================
// URDINO ROBOT - Base inferior
// Versión 1.0 - Paramétrica
// ===================================================

// --- Parámetros principales ---
base_diameter     = 230;    // Diámetro exterior de la base
base_thickness    = 4;      // Grosor de la placa
wall_height       = 18;     // Altura de los bordes
wall_thickness    = 3;      // Grosor de los bordes

// Ruedas motrices
wheel_distance    = 170;    // Distancia entre centros de ruedas
motor_mount_width = 22;     // Ancho del soporte del motor
motor_mount_depth = 35;     // Profundidad del soporte

// Rueda loca (caster)
caster_offset     = 75;     // Distancia desde el centro hacia adelante
caster_hole_d     = 8;      // Diámetro del agujero para el eje de la rueda loca

// Agujeros generales
screw_d           = 3.2;    // Agujeros para tornillos M3
fn                = 80;     // Resolución de círculos

// ===================================================
// Módulo principal
// ===================================================

module base() {
    difference() {
        // Cuerpo principal
        union() {
            // Placa base
            cylinder(h = base_thickness, d = base_diameter, $fn = fn);
            
            // Paredes laterales
            translate([0, 0, base_thickness])
            difference() {
                cylinder(h = wall_height, d = base_diameter, $fn = fn);
                cylinder(h = wall_height + 1, d = base_diameter - 2*wall_thickness, $fn = fn);
            }
        }
        
        // --- Recortes ---
        
        // Huecos para las ruedas motrices (laterales)
        for (side = [-1, 1]) {
            translate([side * wheel_distance/2, 0, -1])
            cube([30, 50, base_thickness + wall_height + 2], center = true);
        }
        
        // Agujero para la rueda loca
        translate([0, caster_offset, -1])
        cylinder(h = base_thickness + 2, d = caster_hole_d, $fn = 40);
        
        // Agujeros de fijación de motores (ejemplo)
        for (side = [-1, 1]) {
            translate([side * wheel_distance/2, -15, base_thickness/2])
            rotate([0, 90, 0])
            cylinder(h = 40, d = screw_d, center = true, $fn = 20);
        }
        
        // Agujeros para fijar la estructura superior
        for (a = [0 : 60 : 300]) {
            rotate([0, 0, a])
            translate([base_diameter/2 - 12, 0, -1])
            cylinder(h = base_thickness + 2, d = screw_d, $fn = 20);
        }
    }
    
    // Soportes de motores (básicos)
    for (side = [-1, 1]) {
        translate([side * (wheel_distance/2 - 8), -5, base_thickness])
        motor_mount(side);
    }
}

// Soporte simple de motor
module motor_mount(side = 1) {
    difference() {
        cube([12, motor_mount_depth, 16], center = false);
        
        // Hueco para el cuerpo del motor
        translate([-1, 5, 3])
        cube([14, 22, 12]);
    }
}

// --- Renderizado ---
base();
