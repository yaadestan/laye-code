// flow-square.scad
// a solid pad for the top surface, and a thin square ring to measure
pad = [30, 30, 3];  // length, width, height, mm
ring = 30;          // outer size of the ring, mm
wall = 0.8;         // ring wall: two 0.4 mm lines
ring_h = 10;        // ring height, mm

cube(pad);

translate([pad[0] + 6, 0, 0])
    difference() {
        cube([ring, ring, ring_h]);
        translate([wall, wall, -1])
            cube([ring - 2 * wall, ring - 2 * wall, ring_h + 2]);
    }
