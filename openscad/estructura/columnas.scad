// ===================================================
// URDINO ROBOT - Columnas verticales de refuerzo
// Versión 1.0
// ===================================================

column_height       = 150;
column_width        = 14;
column_depth        = 10;

tab_thickness       = 4;
tab_length          = 16;
screw_d             = 3.2;

ring_heights = [11, 34, 59, 85, 111, 137];

fn = 40;

module vertical_column() {
    difference() {
        union() {
            cube([column_width, column_depth, column_height]);
            
            for (h = ring_heights) {
                translate([column_width, 0, h - tab_thickness/2])
                cube([tab_length, column_depth, tab_thickness]);
            }
        }
        
        for (h = ring_heights) {
            translate([column_width + tab_length/2, column_depth/2, h])
            rotate([90, 0, 0])
            cylinder(h = column_depth + 2, d = screw_d, center = true, $fn = 20);
        }
        
        // Aligerado
        for (z = [20 : 25 : column_height - 20]) {
            translate([column_width/2, -1, z])
            rotate([-90, 0, 0])
            cylinder(h = column_depth + 2, d = 6, $fn = 20);
        }
    }
}

vertical_column();
