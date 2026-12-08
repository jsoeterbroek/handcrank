// Pi Flux - hand crank generator: printable coil winder
//
// Winds the 8 stator coils to one size: a 3.8 x 28.0 mm inner stadium, building out
// to about 13.4 x 37.6 mm, 6 mm thick. 19-20 turns per layer x 16 layers is 304-320
// turns of 0.30 mm wire, which fits the 14 x 40 x 6 mm stator windows.
//
// The form is a cantilevered mandrel: the coil is wound between the base cheek and a
// removable end plate, then the end plate comes off and the coil slides forward off
// the mandrel. Wrap the mandrel with one layer of PET tape as a release film.
//
// Print all parts flat, no supports. One 608 bearing, one 8 mm shaft offcut, M3 screws.
include <crank_common.scad>

// ---------------- coil / form ----------------
CW_COIL_W      = 3.8;       // mandrel width = coil inner width
CW_COIL_L      = 28.0;      // mandrel length = coil inner length
CW_COIL_T      = 6.0;       // coil / winding gap between the cheeks
CW_MANDREL_H   = 5.8;       // 0.2 mm under the end plate
CW_DRAFT       = 0.97;      // 3 % release draft toward the free end
CW_CHEEK_D     = 60.0;
CW_CHEEK_T     = 4.0;
CW_END_T       = 3.0;
CW_POST_D      = 6.0;
CW_POST_R      = 24.0;      // end-plate posts, clear of the 18.8 mm coil end radius
CW_POST_H      = CW_COIL_T;
CW_HUB_SCR_R   = 15.0;      // 4 x M3 form-to-hub
CW_HUB_PILOT   = 2.5;

// ---------------- shaft clamp hub ----------------
CW_HUB_D       = 20.0;
CW_HUB_L       = 16.0;      // flange face to bearing face, including the boss
CW_HUB_BODY_L  = CW_HUB_L - 1.5;
CW_HUB_BOSS_D  = 10.0;      // rides the 608 inner race
CW_HUB_BOSS_H  = 1.5;
CW_FLANGE_D    = 34.0;
CW_FLANGE_T    = 4.0;
CW_BORE        = CR_BORE_D;  // 8.2
CW_SLIT        = 1.2;
CW_SCREW       = CR_SCREW_D; // 3.4, M3 clearance

// ---------------- crank ----------------
CW_ARM_R       = 45.0;
CW_ARM_T       = 8.0;
CW_KNOB_D      = 20.0;
CW_KNOB_L      = 24.0;

// ---------------- frame ----------------
CW_UP_W        = 70.0;
CW_UP_H        = 90.0;
CW_UP_T        = 8.0;
CW_BRG_Z       = 60.0;      // local plate height; 66 above the base after mounting
CW_CLAMP_X     = 90.0;
CW_CLAMP_Y     = 26.0;
CW_CLAMP_Z     = 36.0;
CW_CLAMP_SLOT  = CR_BORE_D + 0.2;  // 8.4, the 8 mm upright slides in
CW_CLAMP_WEB   = 6.0;
CW_CLAMP_W     = 5.0;       // end wall thickness
CW_BASE_X      = 160.0;
CW_BASE_Y      = 110.0;
CW_BASE_T      = 6.0;
CW_BASE_ROUND  = 8.0;
CW_EXPLODE     = 0;        // set > 0 for an exploded preview only

// ---------------- spool holder ----------------
CW_SPOOL_BASE_X   = 120.0;
CW_SPOOL_BASE_Y   = 100.0;
CW_SPOOL_BASE_T   = 6.0;
CW_SPOOL_POST_W   = 60.0;
CW_SPOOL_POST_H   = 80.0;
CW_SPOOL_POST_T   = 8.0;
CW_SPOOL_POST_Y0  = CW_SPOOL_BASE_Y/2 - CW_SPOOL_POST_T - 4;  // 38
CW_SPOOL_AXLE_H   = 55.0;     // above the base top
CW_SPOOL_SLOT_W   = 8.4;      // M8 axle drops into the U-slot
CW_SPOOL_CONE_D   = 30.0;
CW_SPOOL_CONE_L   = 14.0;
CW_SPOOL_DEMO_D   = 80.0;     // demo spool flange
CW_SPOOL_DEMO_BARREL = 40.0;
CW_SPOOL_DEMO_W   = 50.0;
CW_SPOOL_DEMO_FLANGE_T = 3.0;
CW_SPOOL_DEMO_BORE = 20.0;

// ---------------- turns counter ----------------
CW_CNT_R0        = 16.0;      // cam base radius
CW_CNT_R1        = 20.0;      // cam high radius (4 mm rise)
CW_CNT_T         = 8.0;
CW_CNT_PLATE_Z   = 66.0;      // follower axis above the base
CW_CNT_PLATE_W   = 60.0;
CW_CNT_PLATE_H   = 70.0;
CW_CNT_PLATE_T   = 8.0;
CW_CNT_FOOT_X    = 60.0;
CW_CNT_FOOT_Y    = 50.0;
CW_CNT_FOOT_T    = 6.0;
CW_CNT_HOLE      = 5.2;
CW_CNT_SPRING_D  = 12.0;

// ---------------- wire guide ----------------
CW_GUIDE_BASE_X  = 80.0;
CW_GUIDE_BASE_Y  = 60.0;
CW_GUIDE_BASE_T  = 6.0;
CW_GUIDE_SOCKET  = 16.0;
CW_GUIDE_SOCKET_H = 20.0;
CW_GUIDE_ROD_L   = 150.0;
CW_GUIDE_BLOCK   = 20.0;
CW_GUIDE_BLOCK_H = 16.0;
CW_GUIDE_ARM_L   = 50.0;
CW_GUIDE_ARM_W   = 10.0;
CW_GUIDE_ARM_T   = 4.0;
CW_GUIDE_EYE     = 3.2;      // 3 mm PTFE tube

// ---------------- wire tensioner ----------------
CW_TENS_X        = 30.0;
CW_TENS_Y        = 30.0;
CW_TENS_Z        = 20.0;
CW_TENS_CH_Y     = 9.0;     // wire channel centre
CW_TENS_CH_W     = 4.0;
CW_TENS_CH_Z     = 10.0;     // channel bottom
CW_TENS_CH_H     = 10.0;
CW_TENS_PAD_D    = 10.0;
CW_TENS_PAD_T    = 2.0;
CW_TENS_PLUNGER_D = 10.0;
CW_TENS_PLUNGER_L = 8.0;

module cw_stadium(w, l) {
    hull() for (p = [-1, 1]) translate([0, p*(l-w)/2]) circle(d = w);
}

// base cheek + mandrel + the two end-plate posts
module cw_form() {
    difference() {
        union() {
            cylinder(d = CW_CHEEK_D, h = CW_CHEEK_T);
            translate([0, 0, CW_CHEEK_T])
                linear_extrude(height = CW_MANDREL_H, scale = CW_DRAFT)
                    cw_stadium(CW_COIL_W, CW_COIL_L);
            for (p = [-1, 1]) translate([0, p*CW_POST_R, CW_CHEEK_T])
                cylinder(d = CW_POST_D, h = CW_POST_H);
        }
        // 4 x M3 through the cheek into the hub flange; heads sit outside the coil
        for (i = [0:3]) rotate([0, 0, 45 + i*90])
            translate([CW_HUB_SCR_R, 0, -1]) cylinder(d = CW_SCREW, h = CW_CHEEK_T + 2);
        // self-tapping pilots for the end-plate screws
        for (p = [-1, 1]) translate([0, p*CW_POST_R, CW_CHEEK_T])
            cylinder(d = CW_HUB_PILOT, h = CW_POST_H + 1);
    }
}

// shaft clamp, print flange down
module cw_hub() {
    difference() {
        union() {
            cylinder(d = CW_FLANGE_D, h = CW_FLANGE_T);
            translate([0, 0, CW_FLANGE_T]) cylinder(d = CW_HUB_D, h = CW_HUB_BODY_L);
            translate([0, 0, CW_FLANGE_T + CW_HUB_BODY_L])
                cylinder(d = CW_HUB_BOSS_D, h = CW_HUB_BOSS_H);
        }
        translate([0, 0, -1]) cylinder(d = CW_BORE, h = CW_FLANGE_T + CW_HUB_L + 2);
        // pinch slit on -y, clamp screw across it
        translate([-CW_SLIT/2, -CW_HUB_D/2 - 1, CW_FLANGE_T - 0.5])
            cube([CW_SLIT, CW_HUB_D/2 + 1, CW_HUB_L + 2]);
        translate([-CW_HUB_D/2 - 1, -CW_HUB_D/2 + 3, CW_FLANGE_T + CW_HUB_BODY_L/2])
            rotate([0, 90, 0]) cylinder(d = CW_SCREW, h = CW_HUB_D + 2);
        for (i = [0:3]) rotate([0, 0, 45 + i*90])
            translate([CW_HUB_SCR_R, 0, -1]) cylinder(d = CW_HUB_PILOT, h = CW_FLANGE_T + 2);
    }
}

// removable front cheek; screws into the two posts
module cw_end() {
    difference() {
        cylinder(d = CW_CHEEK_D, h = CW_END_T);
        for (p = [-1, 1]) {
            translate([0, p*CW_POST_R, -1]) cylinder(d = CW_SCREW, h = CW_END_T + 2);
            translate([0, p*CW_POST_R, CW_END_T - 1.8]) cylinder(d = 6.2, h = 2.8);
        }
    }
}

// crank: arm + hub + knob, print arm flat
module cw_crank() {
    difference() {
        union() {
            hull() {
                cylinder(d = 20, h = CW_ARM_T);
                translate([CW_ARM_R, 0, 0]) cylinder(d = 12, h = CW_ARM_T);
            }
            translate([CW_ARM_R, 0, CW_ARM_T]) hull() {
                cylinder(d = 12, h = 0.1);
                translate([0, 0, 6]) cylinder(d = CW_KNOB_D, h = 0.1);
            }
            translate([CW_ARM_R, 0, CW_ARM_T + 6]) cylinder(d = CW_KNOB_D, h = CW_KNOB_L);
            translate([CW_ARM_R, 0, CW_ARM_T + 6 + CW_KNOB_L]) sphere(d = CW_KNOB_D);
        }
        translate([0, 0, -1]) cylinder(d = CW_BORE, h = CW_ARM_T + 2);
        // pinch slit on -y, away from the arm
        translate([-CW_SLIT/2, -CW_HUB_D/2 - 1, -1])
            cube([CW_SLIT, CW_HUB_D/2 + 1, CW_ARM_T + 2]);
        translate([-CW_HUB_D/2 - 1, -CW_HUB_D/2 + 3, CW_ARM_T/2])
            rotate([0, 90, 0]) cylinder(d = CW_SCREW, h = CW_HUB_D + 2);
    }
}

// bearing plate, print flat; 608 presses into the 22.2 pocket against the 20 mm shoulder
module cw_upright() {
    difference() {
        translate([-CW_UP_W/2, 0, 0]) linear_extrude(CW_UP_T) cr_rrect(CW_UP_W, CW_UP_H, 5);
        translate([0, CW_BRG_Z, -1]) cylinder(d = 20, h = CW_UP_T + 2);
        translate([0, CW_BRG_Z, CW_UP_T - CR_BRG_T]) cylinder(d = CR_BRG_D, h = CR_BRG_T + 1);
        // two clamp through-bolts
        for (x = [-20, 20]) for (y = [9, 21])
            translate([x, y, -1]) cylinder(d = CW_SCREW, h = CW_UP_T + 2);
    }
}

// U-clamp: web on the bed, upright drops into the open slot
module cw_clamp() {
    difference() {
        translate([-CW_CLAMP_X/2, -CW_CLAMP_Y/2, 0]) cube([CW_CLAMP_X, CW_CLAMP_Y, CW_CLAMP_Z]);
        translate([-CW_CLAMP_X/2 + CW_CLAMP_W, -CW_CLAMP_SLOT/2, CW_CLAMP_WEB])
            cube([CW_CLAMP_X - 2*CW_CLAMP_W, CW_CLAMP_SLOT, CW_CLAMP_Z]);
        for (x = [-20, 20]) for (z = [15, 27])
            translate([x, -CW_CLAMP_Y/2 - 1, z]) rotate([-90, 0, 0])
                cylinder(d = CW_SCREW, h = CW_CLAMP_Y + 2);
        for (x = [-30, 30]) for (y = [-6, 6])
            translate([x, y, -1]) cylinder(d = CW_HUB_PILOT, h = CW_CLAMP_WEB + 1);
    }
}

module cw_base() {
    difference() {
        translate([-CW_BASE_X/2, -CW_BASE_Y/2, 0]) linear_extrude(CW_BASE_T) cr_rrect(CW_BASE_X, CW_BASE_Y, CW_BASE_ROUND);
        for (x = [-30, 30]) for (y = [-6, 6]) {
            translate([x, y, -1]) cylinder(d = CW_SCREW, h = CW_BASE_T + 2);
            translate([x, y, -1]) cylinder(d = 6.2, h = 3.2 + 1);   // flush screw heads underneath
        }
        // C-clamp slot at the front edge
        translate([0, -45, -1]) hull() for (x = [-20, 20])
            translate([x, 0, 0]) cylinder(d = 12, h = CW_BASE_T + 2);
    }
}


// spool stand: base + post, M8 axle drops into the open U-slot
module cw_spool_stand() {
    difference() {
        union() {
            translate([-CW_SPOOL_BASE_X/2, -CW_SPOOL_BASE_Y/2, 0])
                linear_extrude(CW_SPOOL_BASE_T) cr_rrect(CW_SPOOL_BASE_X, CW_SPOOL_BASE_Y, 8);
            translate([-CW_SPOOL_POST_W/2, CW_SPOOL_POST_Y0, CW_SPOOL_BASE_T])
                cube([CW_SPOOL_POST_W, CW_SPOOL_POST_T, CW_SPOOL_POST_H]);
        }
        // U-slot: open at the top, semicircular cradle at the axle height
        translate([-CW_SPOOL_SLOT_W/2, CW_SPOOL_POST_Y0 - 1, CW_SPOOL_BASE_T + CW_SPOOL_AXLE_H])
            cube([CW_SPOOL_SLOT_W, CW_SPOOL_POST_T + 2, CW_SPOOL_POST_H + 2]);
        translate([0, CW_SPOOL_POST_Y0 - 1, CW_SPOOL_BASE_T + CW_SPOOL_AXLE_H])
            rotate([-90, 0, 0]) cylinder(d = CW_SPOOL_SLOT_W, h = CW_SPOOL_POST_T + 2);
        // C-clamp slot in the base
        translate([0, -40, -1]) hull() for (x = [-15, 15])
            translate([x, 0, 0]) cylinder(d = 12, h = CW_SPOOL_BASE_T + 2);
    }
}

// stepped spool cone, print flange down; 11/16/20/24 mm steps cover common bores
module cw_spool_cone() {
    difference() {
        union() {
            cylinder(d = CW_SPOOL_CONE_D, h = 4);
            translate([0, 0, 4]) cylinder(d = 24, h = 4);
            translate([0, 0, 8]) cylinder(d = 20, h = 2);
            translate([0, 0, 10]) cylinder(d = 16, h = 2);
            translate([0, 0, 12]) cylinder(d = 12, h = 2);
        }
        translate([0, 0, -1]) cylinder(d = CW_BORE, h = CW_SPOOL_CONE_L + 2);
    }
}

// demo spool for the assembly render (not printed)
module cw_spool_demo() {
    z = CW_SPOOL_BASE_T + CW_SPOOL_AXLE_H;
    difference() {
        union() {
            translate([0, -CW_SPOOL_DEMO_W/2, z]) rotate([-90, 0, 0])
                cylinder(d = CW_SPOOL_DEMO_BARREL, h = CW_SPOOL_DEMO_W);
            translate([0, CW_SPOOL_DEMO_W/2, z]) rotate([-90, 0, 0])
                cylinder(d = CW_SPOOL_DEMO_D, h = CW_SPOOL_DEMO_FLANGE_T);
            translate([0, -CW_SPOOL_DEMO_W/2 - CW_SPOOL_DEMO_FLANGE_T, z]) rotate([-90, 0, 0])
                cylinder(d = CW_SPOOL_DEMO_D, h = CW_SPOOL_DEMO_FLANGE_T);
        }
        translate([0, -CW_SPOOL_DEMO_W/2 - 5, z]) rotate([-90, 0, 0])
            cylinder(d = CW_SPOOL_DEMO_BORE, h = CW_SPOOL_DEMO_W + 10);
    }
}


// spiral cam: one 4 mm rise per shaft revolution
module cw_counter_cam() {
    difference() {
        linear_extrude(CW_CNT_T) polygon([
            for (a = [0:5:355])
                let (r = CW_CNT_R0 + (CW_CNT_R1 - CW_CNT_R0)*a/360)
                    [r*cos(a), r*sin(a)]
        ]);
        translate([0, 0, -1]) cylinder(d = CW_BORE, h = CW_CNT_T + 2);
        translate([-CW_SLIT/2, -CW_CNT_R0 - 1, -0.5])
            cube([CW_SLIT, CW_CNT_R0 + 1, CW_CNT_T + 1]);
        translate([-CW_CNT_R0 - 1, -10, CW_CNT_T/2]) rotate([0, 90, 0])
            cylinder(d = CW_SCREW, h = 2*CW_CNT_R0 + 2);
    }
}

// vertical counter plate with C-clamp foot, follower guide and zip-tie slots
module cw_counter_plate() {
    difference() {
        union() {
            translate([-CW_CNT_FOOT_X/2, -CW_CNT_FOOT_Y/2, 0])
                cube([CW_CNT_FOOT_X, CW_CNT_FOOT_Y, CW_CNT_FOOT_T]);
            translate([-CW_CNT_PLATE_T/2, -CW_CNT_PLATE_W/2, CW_CNT_FOOT_T])
                cube([CW_CNT_PLATE_T, CW_CNT_PLATE_W, CW_CNT_PLATE_H]);
        }
        translate([-CW_CNT_PLATE_T/2 - 1, 0, CW_CNT_PLATE_Z])
            rotate([0, 90, 0]) cylinder(d = CW_CNT_HOLE, h = CW_CNT_PLATE_T + 2);
        translate([-CW_CNT_PLATE_T/2 - 1, 0, CW_CNT_PLATE_Z])
            rotate([0, 90, 0]) cylinder(d = CW_CNT_SPRING_D, h = 3);
        for (y = [-12, 24]) for (z = [60, 72])
            translate([-CW_CNT_PLATE_T/2 - 1, y - 2, z - 5])
                cube([CW_CNT_PLATE_T + 2, 4, 10]);
        // C-clamp slot in the foot
        translate([0, 8, -1]) hull() for (x = [-15, 15])
            translate([x, 0, 0]) cylinder(d = 12, h = CW_CNT_FOOT_T + 2);
    }
}

// plunger: 5 mm rod, guide flange, rounded button tip
module cw_counter_plunger() {
    union() {
        cylinder(d = 5, h = 14);
        translate([0, 0, 2]) cylinder(d = 10, h = 3);
        translate([0, 0, 14]) sphere(d = 5);
    }
}

// demo tally counter for the assembly render (not printed)
module cw_counter_demo() {
    color("#3a3a3a") translate([34, -6, 53.5]) cube([50, 28, 25]);
    color("#d0d0d0") translate([36, 22.2, 60]) cube([46, 0.5, 10]);
    color("#c0392b") translate([33.2, 4, 61]) rotate([0, 90, 0]) cylinder(d = 8, h = 1.5);
}


// wire guide base: C-clamp foot and 8 mm rod socket
module cw_guide_base() {
    difference() {
        union() {
            translate([-CW_GUIDE_BASE_X/2, -CW_GUIDE_BASE_Y/2, 0])
                cube([CW_GUIDE_BASE_X, CW_GUIDE_BASE_Y, CW_GUIDE_BASE_T]);
            translate([25, 0, CW_GUIDE_BASE_T])
                cylinder(d = CW_GUIDE_SOCKET, h = CW_GUIDE_SOCKET_H);
        }
        translate([25, 0, -1]) cylinder(d = CW_BORE, h = CW_GUIDE_SOCKET_H + 2);
        translate([25, -9, 16]) rotate([90, 0, 0])
            cylinder(d = CW_SCREW, h = 18);
        translate([-20, 0, -1]) hull() for (x = [-15, 15])
            translate([x, 0, 0]) cylinder(d = 12, h = CW_GUIDE_BASE_T + 2);
    }
}

// sliding carriage: 8 mm rod bore, pinch, 50 mm arm and PTFE eyelet
module cw_guide_carriage() {
    difference() {
        union() {
            translate([-CW_GUIDE_BLOCK/2, -CW_GUIDE_BLOCK/2, 0])
                cube([CW_GUIDE_BLOCK, CW_GUIDE_BLOCK, CW_GUIDE_BLOCK_H]);
            translate([-CW_GUIDE_ARM_L, -CW_GUIDE_ARM_W/2, 0])
                cube([CW_GUIDE_ARM_L, CW_GUIDE_ARM_W, CW_GUIDE_ARM_T]);
        }
        translate([0, 0, -1]) cylinder(d = CW_BORE, h = CW_GUIDE_BLOCK_H + 2);
        translate([-CW_SLIT/2, -CW_GUIDE_BLOCK/2 - 1, -1])
            cube([CW_SLIT, CW_GUIDE_BLOCK/2 + 1, CW_GUIDE_BLOCK_H + 2]);
        translate([-CW_GUIDE_BLOCK/2 - 1, -7, CW_GUIDE_BLOCK_H/2])
            rotate([0, 90, 0]) cylinder(d = CW_SCREW, h = CW_GUIDE_BLOCK + 2);
        translate([-CW_GUIDE_ARM_L + 3, 0, -1])
            cylinder(d = CW_GUIDE_EYE, h = CW_GUIDE_ARM_T + 2);
    }
}


// in-line felt tensioner, clamps on the 8 mm wire-guide rod
module cw_tension_body() {
    difference() {
        translate([-CW_TENS_X/2, -CW_TENS_Y/2, 0])
            cube([CW_TENS_X, CW_TENS_Y, CW_TENS_Z]);
        translate([0, 0, -1]) cylinder(d = CW_BORE, h = CW_TENS_Z + 2);
        translate([-CW_SLIT/2, -CW_TENS_Y/2 - 1, -1])
            cube([CW_SLIT, CW_TENS_Y/2 + 1, CW_TENS_Z + 2]);
        translate([-CW_TENS_X/2 - 1, -7, CW_TENS_Z/2])
            rotate([0, 90, 0]) cylinder(d = CW_SCREW, h = CW_TENS_X + 2);
        // open-top wire channel and fixed pad recess
        translate([-CW_TENS_X/2 - 1, CW_TENS_CH_Y - CW_TENS_CH_W/2, CW_TENS_CH_Z])
            cube([CW_TENS_X + 2, CW_TENS_CH_W, CW_TENS_CH_H + 2]);
        translate([0, CW_TENS_CH_Y, CW_TENS_CH_Z])
            cylinder(d = CW_TENS_PAD_D, h = CW_TENS_PAD_T);
        // plunger guide and adjuster
        translate([0, CW_TENS_CH_Y, CW_TENS_CH_Z + CW_TENS_PAD_T])
            cylinder(d = CW_TENS_PLUNGER_D + 0.5, h = CW_TENS_PLUNGER_L + 2);
        translate([0, CW_TENS_CH_Y, CW_TENS_CH_Z + CW_TENS_PAD_T])
            cylinder(d = CW_SCREW, h = CW_TENS_Z);
    }
}

module cw_tension_plunger() {
    difference() {
        union() {
            cylinder(d = CW_TENS_PLUNGER_D, h = CW_TENS_PLUNGER_L);
            translate([0, 0, CW_TENS_PLUNGER_L]) cylinder(d = 12, h = 2);
        }
        translate([0, 0, -1]) cylinder(d = CW_TENS_PAD_D, h = CW_TENS_PAD_T + 1);
        translate([0, 0, CW_TENS_PLUNGER_L]) cylinder(d = CW_SCREW, h = 3);
    }
}

module cw_tension_assembly() {
    color("#3a6ea5") cw_guide_base();
    color("silver") translate([25, 0, CW_GUIDE_BASE_T])
        cylinder(d = CR_SHAFT_D, h = CW_GUIDE_ROD_L);
    color("#d98c00") translate([25, 0, 30]) cw_tension_body();
    color("#c0392b") translate([25, CW_TENS_CH_Y, 42]) cw_tension_plunger();
    color("#b03030") translate([25, CW_TENS_CH_Y, 40]) cylinder(d = CW_TENS_PAD_D, h = CW_TENS_PAD_T);
    color("silver") translate([25, CW_TENS_CH_Y, 50]) cylinder(d = 6, h = 4);
    color("#7f8c8d") translate([25, CW_TENS_CH_Y, 54]) cylinder(d = 6, h = 3);
    color("#d98c00") translate([25, 0, 64]) cw_guide_carriage();
}

module cw_guide_assembly() {
    color("#3a6ea5") cw_guide_base();
    color("silver") translate([25, 0, CW_GUIDE_BASE_T])
        cylinder(d = CR_SHAFT_D, h = CW_GUIDE_ROD_L);
    color("#d98c00") translate([25, 0, 64]) cw_guide_carriage();
    color("#e0e0e0") translate([25 - CW_GUIDE_ARM_L + 3, 0, 64 - 1])
        cylinder(d = 3, h = CW_GUIDE_ARM_T + 2);
}

module cw_counter_assembly() {
    color("#3a6ea5") translate([30, 8, 0]) cw_counter_plate();
    color("#d98c00") translate([0, 8, CW_CNT_PLATE_Z]) rotate([90, 0, 0]) cw_counter_cam();
    color("#b87333") translate([20, 8, CW_CNT_PLATE_Z]) rotate([0, -90, 0]) cw_counter_plunger();
    cw_counter_demo();
}

module cw_spool_assembly() {
    z = CW_SPOOL_BASE_T + CW_SPOOL_AXLE_H;
    color("#3a6ea5") cw_spool_stand();
    color("#3a3a3a") cw_spool_demo();
    color("#d98c00") {
        translate([0, 36, z]) rotate([90, 0, 0]) cw_spool_cone();
        translate([0, -36, z]) rotate([-90, 0, 0]) cw_spool_cone();
    }
    color("#b03030") translate([0, 38, z]) rotate([90, 0, 0]) cylinder(d = 30, h = 2);
    color("silver") {
        translate([0, 50, z]) rotate([90, 0, 0]) cylinder(d = 8, h = 92);
        translate([0, 50, z]) rotate([90, 0, 0]) cylinder(d = 14, h = 4);
    }
    color("#7f8c8d") translate([0, -36, z]) rotate([90, 0, 0]) cylinder(d = 18, h = 6);
}

module cw_bearing() {
    difference() {
        cylinder(d = CR_BRG_D, h = CR_BRG_T);
        translate([0, 0, -1]) cylinder(d = CR_SHAFT_D, h = CR_BRG_T + 2);
    }
}

module cw_assembly() {
    color("#3a6ea5") translate([0, 0, -CW_BASE_T]) cw_base();
    color("#7f8c8d") cw_clamp();
    color("#3a6ea5") translate([0, 4, 6]) rotate([90, 0, 0]) cw_upright();
    color("silver") translate([0, -4, 66]) rotate([-90, 0, 0]) cw_bearing();
    color("silver") translate([0, -20, 66]) rotate([-90, 0, 0]) cylinder(d = CR_SHAFT_D, h = 55);
    color("#d98c00") translate([0, -24, 66]) rotate([90, 0, 0]) cw_form();
    color("#c0392b") translate([0, -24, 66]) rotate([-90, 0, 0]) cw_hub();
    color("#e0e0e0") translate([0, -34 - CW_EXPLODE, 66]) rotate([90, 0, 0]) cw_end();
    color("#8e44ad") translate([0, 16, 66]) rotate([-90, 0, 0]) cw_crank();
}

if (is_undef(ASSEMBLY) && is_undef(CW_ASSEMBLY) && is_undef(CW_SPOOL_ASSEMBLY) && is_undef(CW_COUNTER_ASSEMBLY) && is_undef(CW_GUIDE_ASSEMBLY) && is_undef(CW_TENSION_ASSEMBLY)) cw_form();
if (!is_undef(CW_ASSEMBLY) && CW_ASSEMBLY) cw_assembly();
if (!is_undef(CW_SPOOL_ASSEMBLY) && CW_SPOOL_ASSEMBLY) cw_spool_assembly();
if (!is_undef(CW_COUNTER_ASSEMBLY) && CW_COUNTER_ASSEMBLY) cw_counter_assembly();
if (!is_undef(CW_GUIDE_ASSEMBLY) && CW_GUIDE_ASSEMBLY) cw_guide_assembly();
if (!is_undef(CW_TENSION_ASSEMBLY) && CW_TENSION_ASSEMBLY) cw_tension_assembly();
