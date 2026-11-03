// insert-block.scad
// a block with a coarse printed nut and a blind hole, plus its printed bolt
block = [50, 24, 16];  // length, width, height, mm
pitch = 3;             // thread pitch, mm
core = 9;              // thread circle diameter, mm
offs = 1;              // how far the circle sits off centre, mm
gap = 0.25;            // gap per side: put your own value from chapter 2
insert_d = 4;          // PLACEHOLDER: use your insert's datasheet hole
insert_h = 8;          // PLACEHOLDER: your insert length plus spare depth

$fn = 48;

// a circle pushed off centre and twisted once per pitch is a one-start thread
module screw(h, extra) {
    linear_extrude(height = h, twist = -360 * h / pitch, slices = 4 * h)
        translate([offs, 0])
            circle(d = core + 2 * extra);
}

difference() {
    cube(block);
    translate([14, block[1] / 2, -1])
        screw(block[2] + 2, gap);
    translate([38, block[1] / 2, block[2] - insert_h])
        cylinder(d = insert_d, h = insert_h + 1);
}

// the bolt: a round head and a shaft, printed head down beside the block
translate([14, -16, 0]) {
    cylinder(d = 20, h = 6);
    translate([0, 0, 5.99])
        screw(20, 0);
}
