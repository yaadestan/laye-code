// wall-hook.scad
// worked example: a hook printed on its side, so layers follow the curve
width = 16;       // hook width, which is the print height, mm
thick = 6;        // plate and arm thickness, mm
back_h = 60;      // back plate height, mm
reach = 30;       // arm length, mm
lip = 12;         // tip height above the arm, mm
web = 5;          // chamfer in the inside corner, mm
screw_d = 4.5;    // PLACEHOLDER: your screw plus your gap from chapter 2

$fn = 48;

// the side view of the hook, drawn in X and Y
module profile() {
    polygon([
        [0, 0], [reach + thick, 0], [reach + thick, thick + lip],
        [reach, thick + lip], [reach, thick], [thick + web, thick],
        [thick, thick + web], [thick, back_h], [0, back_h]
    ]);
}

// a hole along X with its point upward in the print
module tear(d, h) {
    rotate([0, 90, 0])
        linear_extrude(height = h)
            hull() {
                circle(d = d);
                translate([-d / 2 * sqrt(2), 0])
                    circle(d = 0.02);
            }
}

difference() {
    linear_extrude(height = width)
        profile();
    for (y = [back_h - 8, back_h - 26])
        translate([-1, y, width / 2 - 1])
            tear(screw_d, thick + 2);
}
