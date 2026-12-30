// ===================================================
// URDINO ROBOT - Anillos estructurales (1 a 6)
// Versión 1.0
// ===================================================

fn = 100;

module structural_ring(outer_d, inner_d, height, screw_r_lower, screw_r_upper, angle_offset_lower = 0, angle_offset_upper = 22.5) {
    wall = (outer_d - inner_d)/2;
    
    difference() {
        cylinder(h = height, d = outer_d, $fn = fn);
        translate([0, 0, -1])
        cylinder(h = height + 2, d = inner_d, $fn = fn);
        
        // Agujeros inferiores
        for (i = [0 : 7]) {
            angle = i * 45 + angle_offset_lower;
            rotate([0, 0, angle])
            translate([screw_r_lower, 0, -1])
            cylinder(h = height + 2, d = 3.2, $fn = 20);
        }
        
        // Agujeros superiores
        for (i = [0 : 7]) {
            angle = i * 45 + angle_offset_upper;
            rotate([0, 0, angle])
            translate([screw_r_upper, 0, -1])
            cylinder(h = height + 2, d = 3.2, $fn = 20);
        }
    }
    
    // Nervios de refuerzo
    for (i = [0 : 3]) {
        rotate([0, 0, i * 90 + 45])
        translate([inner_d/2 - 1, -1.5, 0])
        cube([wall + 2, 3, height * 0.7]);
    }
}

// Anillo 1
module anillo_1() { structural_ring(226, 190, 22, 104, 100, 0, 22.5); }

// Anillo 2
module anillo_2() { structural_ring(212, 176, 24, 100, 95, 22.5, 0); }

// Anillo 3
module anillo_3() { structural_ring(196, 160, 26, 95, 90, 0, 22.5); }

// Anillo 4
module anillo_4() { structural_ring(178, 142, 26, 90, 84, 22.5, 0); }

// Anillo 5
module anillo_5() { structural_ring(160, 124, 26, 84, 78, 0, 22.5); }

// Anillo 6
module anillo_6() { structural_ring(142, 106, 26, 78, 72, 22.5, 0); }

// Ejemplo de uso (descomenta el que quieras generar)
anillo_1();
// anillo_2();
// anillo_3();
// anillo_4();
// anillo_5();
// anillo_6();
