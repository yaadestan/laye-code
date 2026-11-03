// cable-clip.scad
// worked batch part: an open clip that snaps onto one cable
cable_d = 6;     // cable diameter, mm
wall = 2.4;      // six 0.4 mm lines
height = 10;     // clip height along the cable, mm
opening = 4.5;   // gap, smaller than the cable, mm

$fn = 64;

difference() {
    cylinder(d = cable_d + 2 * wall, h = height);

    translate([0, 0, -1])
        cylinder(d = cable_d, h = height + 2);

    translate([0, -opening / 2, -1])
        cube([cable_d + wall, opening, height + 2]);
}
