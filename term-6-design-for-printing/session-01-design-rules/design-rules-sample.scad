// design-rules-sample.scad
// one block, four tests: bottom edges, thin walls, round and teardrop holes
block = [60, 20, 20];   // length, depth, height, mm
chamfer = 1.5;          // bottom edge cut on the right end, mm
hole_d = 8;             // both horizontal holes, mm
walls = [0.4, 0.8, 1.2, 1.6];  // fin thickness, mm
fin = [14, 10];         // fin depth and height, mm

$fn = 64;

module round_hole(x) {
    translate([x, -1, 11])
        rotate([-90, 0, 0])
            cylinder(d = hole_d, h = block[1] + 2);
}

module teardrop_hole(x) {
    r = hole_d / 2;
    translate([x, -1, 11])
        rotate([-90, 0, 0])
            linear_extrude(height = block[1] + 2)
                hull() {
                    circle(d = hole_d);
                    translate([0, -r * sqrt(2)])
                        circle(d = 0.02);
                }
}

difference() {
    cube(block);
    round_hole(15);
    teardrop_hole(35);
    // 45 degree chamfer along the bottom right edge
    translate([block[0], -1, 0])
        rotate([-90, 0, 0])
            linear_extrude(height = block[1] + 2)
                polygon([[-chamfer, 0], [1, 0], [1, -chamfer - 1], [0, -chamfer]]);
}

// four thin fins on top, thinnest first
for (i = [0 : 3])
    translate([6 + i * 13, 3, block[2] - 0.01])
        cube([walls[i], fin[0], fin[1] + 0.01]);
