// thin-wall-sample.scad
// six ribs on a base, from thinner than the nozzle to three lines wide
ribs = [0.3, 0.4, 0.6, 0.8, 1.0, 1.2];  // rib thickness, mm
pitch = 9;       // centre to centre, mm
rib_len = 12;    // rib length, mm
rib_h = 10;      // rib height above the base, mm
base = [60, 18, 1.2];  // length, width, height, mm

cube(base);

for (i = [0 : len(ribs) - 1])
    translate([pitch * (i + 1) - ribs[i] / 2, 3, 0])
        cube([ribs[i], rib_len, base[2] + rib_h]);
