// calibration-cube.scad
// a 20 mm test cube with a small tab that marks the +X side
side = 20;            // cube side, mm
tab = [4, 4, 2];      // tab length, width, height, mm

cube(side);

translate([side - 1, (side - tab[1]) / 2, 0])
    cube(tab);
