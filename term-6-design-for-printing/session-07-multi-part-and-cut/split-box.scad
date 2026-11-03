// split-box.scad
// a long open box already cut in two, with pin holes and two loose pins
half = [60, 40, 25];  // one half: length to the joint, width, height, mm
wall = 2.4;           // wall and floor thickness, mm
pin_d = 5;            // pin diameter, mm
pin_len = 16;         // pin length, mm
gap = 0.2;            // gap per side: put your own value from chapter 2

$fn = 64;

// holes sit in two solid pads at the joint, so the wall is not weakened
module half_box() {
    difference() {
        union() {
            difference() {
                cube(half);
                translate([wall, wall, wall])
                    cube([half[0], half[1] - 2 * wall, half[2]]);
            }
            for (y = [wall - 0.01, half[1] - wall - 10 + 0.01])
                translate([half[0] - 10, y, 0])
                    cube([10, 10, half[2]]);
        }
        for (y = [wall + 5, half[1] - wall - 5])
            translate([half[0] + 1, y, half[2] / 2])
                rotate([0, -90, 0])
                    cylinder(d = pin_d + 2 * gap, h = pin_len / 2 + 2);
    }
}

half_box();
translate([0, half[1] + 8, 0])
    half_box();

// two pins, printed standing
for (x = [10, 20])
    translate([x, -10, 0])
        cylinder(d = pin_d, h = pin_len);
