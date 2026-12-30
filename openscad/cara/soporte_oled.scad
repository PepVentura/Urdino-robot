// ===================================================
// URDINO ROBOT - Soporte para ojo OLED 0.96"
// Versión 1.0
// ===================================================

oled_width          = 27.5;
oled_height         = 27.5;
oled_thickness      = 4.5;
oled_screen_w       = 22;
oled_screen_h       = 11;

wall                = 1.8;
frame_depth         = 7;
back_thickness      = 2.2;
mount_screw_d       = 2.7;
clearance           = 0.4;

fn = 50;

module oled_support() {
    difference() {
        union() {
            translate([-oled_width/2 - wall, -oled_height/2 - wall, 0])
            cube([oled_width + wall*2, oled_height + wall*2, frame_depth]);
            
            for (x = [-1, 1]) {
                translate([x * (oled_width/2 + wall + 6), 0, 0])
                difference() {
                    translate([-6, -7, 0])
                    cube([12, 14, back_thickness]);
                    translate([0, 0, -1])
                    cylinder(h = back_thickness + 2, d = mount_screw_d, $fn = 20);
                }
            }
        }
        
        translate([-oled_width/2 - clearance/2, -oled_height/2 - clearance/2, back_thickness])
        cube([oled_width + clearance, oled_height + clearance, frame_depth]);
        
        translate([-oled_screen_w/2, -oled_screen_h/2 + 2, -1])
        cube([oled_screen_w, oled_screen_h, back_thickness + 2]);
        
        translate([-8, -oled_height/2 - wall - 1, back_thickness + 1])
        cube([16, wall + 3, 5]);
    }
    
    translate([-4, oled_height/2 - 1.5, back_thickness + oled_thickness - 1])
    cube([8, 2, 1.5]);
    
    for (x = [-1, 1]) {
        translate([x * (oled_width/2 - 1.2), -3, back_thickness + oled_thickness - 1])
        cube([1.5, 6, 1.5]);
    }
}

oled_support();
