// corner-sample.scad
// a square tube with sharp corners: speed changes at every corner
size = 40;      // outer size, mm
wall = 0.8;     // two 0.4 mm lines
height = 20;    // mm
floor_h = 0.6;  // closed floor, mm

difference() {
    cube([size, size, height]);
    translate([wall, wall, floor_h])
        cube([size - 2 * wall, size - 2 * wall, height]);
}
