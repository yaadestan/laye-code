// first-shapes.scad
// the three commands of this chapter, side by side
cube([20, 20, 10]);

translate([35, 10, 0])
    cylinder(d = 20, h = 10, $fn = 48);
