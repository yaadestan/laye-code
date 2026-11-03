// dimension-gauge.scad
// two outer sizes and two holes, to tell a scale error from an offset
big = 40;       // lower square, mm
small = 20;     // upper square, mm
step_h = 4;     // height of each square, mm
hole_a = 10;    // centre hole diameter, mm
hole_b = 5;     // corner hole diameter, mm

$fn = 96;

difference() {
    union() {
        cube([big, big, step_h]);
        translate([(big - small) / 2, (big - small) / 2, step_h - 0.01])
            cube([small, small, step_h]);
    }
    translate([big / 2, big / 2, -1])
        cylinder(d = hole_a, h = 2 * step_h + 2);
    translate([6, 6, -1])
        cylinder(d = hole_b, h = step_h + 2);
}
