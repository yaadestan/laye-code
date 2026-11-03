// flex-ring.scad
// one thin ring with no floor: the nozzle stays on the wall, so almost no travel
outer_d = 40;   // outer diameter, mm
wall = 1.6;     // wall thickness, mm: four lines of 0.4 mm
h = 12;         // height, mm

$fn = 96;

difference() {
    cylinder(d = outer_d, h = h);
    translate([0, 0, -1])
        cylinder(d = outer_d - 2 * wall, h = h + 2);
}
