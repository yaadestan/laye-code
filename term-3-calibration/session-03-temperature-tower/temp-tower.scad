// temp-tower.scad
// one block of a temperature tower: export and print once per temperature
index = 1;         // block number, 1 to 5: this many grooves on top
width = 12;        // block width, mm

difference() {
    // side profile: two feet, a 14 mm bridge, a 45 degree overhang
    translate([0, width, 0])
        rotate([90, 0, 0])
            linear_extrude(height = width)
                polygon([[0, 0], [10, 0], [10, 8], [24, 8], [24, 0],
                         [30, 0], [30, 6], [36, 12], [0, 12]]);

    // one groove across the top for each block number
    for (i = [1 : index])
        translate([i * 4, -1, 11])
            cube([2, width + 2, 2]);
}
