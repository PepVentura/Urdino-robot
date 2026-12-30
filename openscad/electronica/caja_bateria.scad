// ===================================================
// URDINO ROBOT - Caja de batería
// Versión 1.0
// ===================================================

battery_length      = 72;
battery_width       = 36;
battery_height      = 22;
clearance           = 1.2;
wall                = 2.5;
base_thickness      = 3;
lid_height          = 4;
lid_tolerance       = 0.3;
screw_d             = 3.2;
mount_offset        = 8;

fn = 50;

module battery_box() {
    inner_l = battery_length + clearance*2;
    inner_w = battery_width + clearance*2;
    inner_h = battery_height + clearance;
    
    outer_l = inner_l + wall*2;
    outer_w = inner_w + wall*2;
    outer_h = inner_h + base_thickness;
    
    difference() {
        cube([outer_l, outer_w, outer_h]);
        
        translate([wall, wall, base_thickness])
        cube([inner_l, inner_w, inner_h + 1]);
        
        translate([outer_l/2 - 6, -1, base_thickness + inner_h - 8])
        cube([12, wall + 2, 10]);
        
        for (x = [mount_offset, outer_l - mount_offset]) {
            for (y = [mount_offset, outer_w - mount_offset]) {
                translate([x, y, -1])
                cylinder(h = base_thickness + 2, d = screw_d, $fn = 20);
            }
        }
    }
    
    translate([wall + 2, wall + 2, base_thickness]) cube([3, 3, 4]);
    translate([outer_l - wall - 5, wall + 2, base_thickness]) cube([3, 3, 4]);
    translate([wall + 2, outer_w - wall - 5, base_thickness]) cube([3, 3, 4]);
}

module battery_lid() {
    inner_l = battery_length + clearance*2;
    inner_w = battery_width + clearance*2;
    outer_l = inner_l + wall*2;
    outer_w = inner_w + wall*2;
    
    difference() {
        cube([outer_l, outer_w, lid_height]);
        translate([wall + lid_tolerance, wall + lid_tolerance, -1])
        cube([inner_l - lid_tolerance*2, inner_w - lid_tolerance*2, lid_height - 1.2]);
    }
    
    translate([outer_l/2 - 8, outer_w, 0])
    cube([16, 6, lid_height]);
}

battery_box();
translate([0, 55, 0]) battery_lid();
