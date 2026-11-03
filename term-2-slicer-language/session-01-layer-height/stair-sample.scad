// stair-sample.scad
// six small steps: each step is 0.5 mm taller than the one before
steps = 6;       // number of steps
step_d = 6;      // depth of one step, mm
step_h = 0.5;    // rise of one step, mm
width = 20;      // width of the stair, mm
base = 2;        // height under the lowest step, mm

for (i = [0 : steps - 1])
    translate([i * step_d, 0, 0])
        cube([(steps - i) * step_d, width, base + (i + 1) * step_h]);
