// fit-gauge.scad
// one peg and a row of holes: each hole is bigger by a known gap per side
peg_d = 10;      // peg diameter, mm
peg_h = 10;      // peg height above its foot, mm
gaps = [0.1, 0.15, 0.2, 0.25, 0.3, 0.35, 0.4];  // gap per side, mm
pitch = 15;      // hole spacing, mm
plate = [107, 16, 4];  // length, width, height, mm

$fn = 96;

difference() {
    cube(plate);
    for (i = [0 : len(gaps) - 1])
        translate([9 + i * pitch, plate[1] / 2, -1])
            cylinder(d = peg_d + 2 * gaps[i], h = plate[2] + 2);
    // one notch per gap step, so the holes can be counted from the left
    for (i = [0 : len(gaps) - 1])
        translate([9 + i * pitch - 0.75, -1, plate[2] - 1])
            cube([1.5, 2, 2]);
}

// the peg, on its own foot, beside the plate
translate([9, -14, 0]) {
    cylinder(d = peg_d + 6, h = 2);
    translate([0, 0, 1.99])
        cylinder(d = peg_d, h = peg_h + 0.01);
}
