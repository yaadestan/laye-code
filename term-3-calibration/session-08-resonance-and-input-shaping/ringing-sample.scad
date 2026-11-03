// ringing-sample.scad
// long flat walls, with a small rib that jolts the print head
size = 60;      // outer size, mm
wall = 1.2;     // wall thickness, mm
height = 30;    // mm
floor_h = 0.6;  // closed floor, mm
rib = 2;        // rib width and depth, mm

difference() {
    cube([size, size, height]);
    translate([wall, wall, floor_h])
        cube([size - 2 * wall, size - 2 * wall, height]);
}

// one rib on the front face, one on the left face
translate([size / 4, -rib, 0])
    cube([rib, rib + 0.1, height]);
translate([-rib, size / 4, 0])
    cube([rib + 0.1, rib, height]);
