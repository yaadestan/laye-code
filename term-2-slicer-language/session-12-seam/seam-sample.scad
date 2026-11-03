// seam-sample.scad
// a round tower and a square tower on one base
side = 24;       // tower width, mm
tower_h = 20;    // tower height above the base, mm
base = [60, 30, 1.2];  // length, width, height, mm

$fn = 96;

cube(base);

translate([17, 15, 0])
    cylinder(d = side, h = base[2] + tower_h);

translate([34, 3, 0])
    cube([side, side, base[2] + tower_h]);
