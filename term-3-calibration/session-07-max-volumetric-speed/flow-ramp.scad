// flow-ramp.scad
// a one-line square wall: print it again at each step of the speed ramp
size = 60;      // outer size, mm
wall = 0.4;     // one 0.4 mm line
height = 6;     // mm
floor_h = 0.6;  // closed floor, mm

difference() {
    cube([size, size, height]);
    translate([wall, wall, floor_h])
        cube([size - 2 * wall, size - 2 * wall, height]);
}
