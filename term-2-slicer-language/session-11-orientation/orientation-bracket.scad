// orientation-bracket.scad
// a plain L bracket: one foot, one upright
foot = [40, 20, 4];      // length, width, height of the foot, mm
upright = [4, 20, 40];   // length, width, height of the upright, mm

cube(foot);
cube(upright);
