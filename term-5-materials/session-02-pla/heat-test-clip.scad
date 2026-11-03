// heat-test-clip.scad
// two U clips and two spacers: one pair for cold water, one for warm water
arm_t = 2.4;    // arm thickness, mm
gap = 10;       // gap between the arms, mm
arm_l = 40;     // arm length, mm
back = 6;       // solid back of the U, mm
h = 8;          // height on the plate, mm
spacer = 14;    // spacer thickness, mm: it forces the arms open
pitch = 26;     // distance between the two rows, mm

module clip() {
    difference() {
        cube([back + arm_l, gap + 2 * arm_t, h]);
        translate([back, arm_t, -1])
            cube([arm_l + 1, gap, h + 2]);
    }
}

for (i = [0, 1])
    translate([0, i * pitch, 0]) {
        clip();
        translate([back + arm_l + 6, 0, 0])
            cube([12, spacer, h]);
    }
