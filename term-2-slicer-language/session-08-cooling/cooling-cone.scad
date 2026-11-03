// cooling-cone.scad
// a cone: every layer is smaller and quicker than the one under it
d_bottom = 30;   // diameter at the bed, mm
d_top = 2;       // diameter at the tip, mm
height = 30;     // total height, mm

$fn = 64;

// d1 and d2: a cylinder with two different end diameters
cylinder(d1 = d_bottom, d2 = d_top, h = height);
