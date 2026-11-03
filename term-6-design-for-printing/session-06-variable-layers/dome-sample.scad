// dome-sample.scad
// a half sphere on a short drum: flat top, steep sides, every slope in between
r = 25;       // dome radius, mm
drum = 5;     // straight part under the dome, mm

$fn = 128;

cylinder(r = r, h = drum);
intersection() {
    translate([0, 0, drum])
        sphere(r = r);
    translate([-r - 1, -r - 1, drum - 0.01])
        cube([2 * r + 2, 2 * r + 2, r + 2]);
}
