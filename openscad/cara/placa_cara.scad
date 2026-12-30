// ===================================================
// URDINO ROBOT - Placa de la cara (Face Plate)
// Versión 1.0
// ===================================================

face_width          = 110;
face_height         = 55;
face_thickness      = 3.5;
corner_radius       = 12;
eye_distance        = 58;
oled_mount_distance = 34;
oled_screw_d        = 2.7;
mount_screw_d       = 3.2;
mount_offset_x      = 42;
mount_offset_y      = 18;

fn = 60;

module rounded_plate(width, height, thickness, radius) {
    hull() {
        for (x = [-1, 1]) {
            for (y = [-1, 1]) {
                translate([x * (width/2 - radius), y * (height/2 - radius), 0])
                cylinder(h = thickness, r = radius, $fn = fn);
            }
        }
    }
}

module face_plate() {
    difference() {
        rounded_plate(face_width, face_height, face_thickness, corner_radius);
        
        for (side = [-1, 1]) {
            translate([side * eye_distance/2, 3, 0]) {
                for (x = [-oled_mount_distance/2, oled_mount_distance/2]) {
                    translate([x, 0, -1])
                    cylinder(h = face_thickness + 2, d = oled_screw_d, $fn = 20);
                }
            }
        }
        
        for (x = [-mount_offset_x, mount_offset_x]) {
            for (y = [-mount_offset_y, mount_offset_y]) {
                translate([x, y, -1])
                cylinder(h = face_thickness + 2, d = mount_screw_d, $fn = 20);
            }
        }
        
        for (x = [-20, 0, 20]) {
            translate([x, -18, -1])
            hull() {
                translate([0, -3, 0]) cylinder(h = face_thickness + 2, d = 4, $fn = 20);
                translate([0,  3, 0]) cylinder(h = face_thickness + 2, d = 4, $fn = 20);
            }
        }
    }
}

face_plate();
