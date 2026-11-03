// thin-post-sample.scad
// a tall post on a small footprint: the bed holds it by very little
post_d = 8;      // post diameter, mm
post_h = 50;     // post height, mm

$fn = 48;

cylinder(d = post_d, h = post_h);
