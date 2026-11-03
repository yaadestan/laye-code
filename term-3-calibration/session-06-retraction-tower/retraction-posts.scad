// retraction-posts.scad
// two thin posts on a base: every layer the nozzle must cross the gap
post_d = 8;      // post diameter, mm
post_h = 30;     // post height above the base, mm
post_gap = 40;   // centre to centre, mm
base = [60, 12, 1.2];  // length, width, height, mm

$fn = 48;

translate([-base[0] / 2, -base[1] / 2, 0])
    cube(base);

for (x = [-post_gap / 2, post_gap / 2])
    translate([x, 0, base[2]])
        cylinder(d = post_d, h = post_h);
