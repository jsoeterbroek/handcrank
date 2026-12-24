// Print-oriented export wrapper for the hand crank generator (used by tools/export_crank.py).
// Each part is rotated into its print orientation here; the exporter then centres it on
// x/y and drops it onto z = 0.
//   openscad -D 'PART="base"' -o base.stl cad/export_crank.scad
ASSEMBLY = true;
include <crank_common.scad>
use <crank_base.scad>
use <crank_stator.scad>
use <crank_top.scad>
use <crank_rotor.scad>
use <crank_hub.scad>
use <crank_gears.scad>
use <crank_arm.scad>
use <crank_tray.scad>
use <crank_winder.scad>

PART = "base";

// base: plate down, posts up (as modelled; the plate is at z < 0, posts rise from 0)
if (PART == "base") cr_base_plate();
// stator: wire channel up (as modelled)
if (PART == "stator") cr_stator();
// top plate: boss up (as modelled)
if (PART == "top") cr_top_plate();
// rotor disc: magnet pockets up (as modelled)
if (PART == "rotor") cr_rotor();
// clamp hub: boss up (as modelled)
if (PART == "hub") cr_hub();
// optional screw-seat ring for original deep rotor counterbores
if (PART == "hub_ring") cr_hub_ring();
// gears: flat, profile vertical
if (PART == "gear_big") cr_gear_big();
if (PART == "gear_small") cr_gear_small();
// crank arm: flat, D-bore vertical
if (PART == "arm") cr_arm();
// knob: standing on its washer
if (PART == "knob") cr_knob();
// tray: opening up (as modelled, it hangs below the plate plane)
if (PART == "tray") cr_tray();
// lid: flat
if (PART == "lid") cr_lid();
// foot: flange down, nut trap up
if (PART == "foot") translate([0, 0, 0]) cr_foot();
// spacer tube: standing up (x4)
if (PART == "spacer") cr_spacer();

// ---- coil winder accessory (print flat, no supports) ----
if (PART == "winder_form") cw_form();
if (PART == "winder_hub") cw_hub();
if (PART == "winder_end") cw_end();
if (PART == "winder_crank") cw_crank();
if (PART == "winder_upright") cw_upright();
if (PART == "winder_clamp") cw_clamp();
if (PART == "winder_base") cw_base();
if (PART == "spool_stand") cw_spool_stand();
if (PART == "spool_cone") cw_spool_cone();
if (PART == "counter_cam") cw_counter_cam();
if (PART == "counter_plate") cw_counter_plate();
if (PART == "counter_plunger") cw_counter_plunger();
if (PART == "guide_base") cw_guide_base();
if (PART == "guide_carriage") cw_guide_carriage();
if (PART == "tension_body") cw_tension_body();
if (PART == "tension_plunger") cw_tension_plunger();
