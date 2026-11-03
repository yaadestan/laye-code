// first-layer-square.scad
// a thin square for judging the first layer by eye
side = 80;        // square side, mm
height = 0.4;     // two layers of 0.2 mm

translate([-side / 2, -side / 2, 0])
    cube([side, side, height]);
