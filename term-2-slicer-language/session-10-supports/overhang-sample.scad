// overhang-sample.scad
// four leaning fins, then a bridge between two posts
angles = [30, 45, 60, 75];  // lean from vertical, degrees
fin_h = 10;      // fin height, mm
fin_t = 6;       // fin thickness along x, mm
fin_w = 8;       // fin width along y, mm
pitch = 11;      // fin to fin along y, mm
span = 30;       // clear gap under the bridge, mm

// a strip that ties the fins to the bridge
cube([fin_t + 2, pitch * 5, 1.2]);

for (i = [0 : 3])
    hull() {
        translate([1, 2 + i * pitch, 0])
            cube([fin_t, fin_w, 1]);
        translate([1 + fin_h * tan(angles[i]), 2 + i * pitch, fin_h - 0.4])
            cube([fin_t, fin_w, 0.4]);
    }

// the bridge: two posts and a deck across them
translate([1, 2 + 4 * pitch, 0]) cube([fin_t, fin_w, fin_h + 1]);
translate([1 + fin_t + span, 2 + 4 * pitch, 0]) cube([fin_t, fin_w, fin_h + 1]);
translate([1, 2 + 4 * pitch, fin_h]) cube([2 * fin_t + span, fin_w, 2]);
