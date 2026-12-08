# Hand crank generator

A printed **axial-flux hand crank generator**, built as the backup charger for an off-grid handheld
computer or mobile telephone.

Output is a regulated 5 V on a USB-A pigtail, which charges the device through its sealed charge port.

![Crank assembly, exploded](renders/crank_assembly.png)

*Exploded view: base plate and posts, stator with its 8 coil windows, the two rotor discs, top plate,
66T/22T gear pair, crank arm and knob.*

![Stack section](renders/crank_stack_sec.png)

*Half-section through both axes: the two magnet rotors either side of the stator, the 608 bearings and
the clamp hubs, and the electronics tray under the base plate.*

## How it works

An **axial-flux alternator** with a 3:1 spur-gear step-up:

- two **rotors** (the same printed disc, one flipped) each carry 8 N48 disc magnets on a 42 mm pitch
  radius, with alternating polarity around the circle;
- a **stator** between them has 8 coil windows; the magnets sweep past, so each coil sees a reversing
  field;
- the coils are wired **2 in series / 4 in parallel**, rectified by a bridge, buffered by capacitors and
  fed to a 5 V USB module in the tray;
- the crank drives the rotor through a 66T : 22T pair, so a comfortable 60 rpm at the handle gives
  180 rpm at the rotor.

Everything is printed in PLA/PETG except the shafting, bearings and fasteners. All parts print flat with
no supports. Footprint 180 × 126 mm, 68 mm tall.

### Back iron

The rotors are printed without a steel back iron on purpose. Steel would close the flux path and raise
the air-gap flux, but two steel-backed rotors also attract each other hard; the 0.6 mm gap, printed
spacers, four M3 stack screws and pinch-clamped hubs are not sized for that axial load. The magnets
would also have to sit directly on the steel: a plate bolted behind the existing pocket floor leaves
3.7 mm of PLA between magnet and iron and does little. Two 7 mm steel discs add about 1 kg, and the
8-coil / 8-pole layout is not a low-cogging choice once the iron is there.

The 5 V module is the limit, not flux: the winding already produces 10–15 V AC at 150–200 rpm. More flux
buys voltage headroom, not charge current, unless the coils are rewound or the gearing changed. A
back-iron version is a new machine: mild-steel discs (not 304/316 stainless) with the magnets glued
directly on, a rigid frame with thrust bearings, an adjustable stator gap, and a lower-cogging slot/pole
combination.

## Files

| STL (`stl/`) | Source (`cad/`) | Print orientation |
|---|---|---|
| `crank_base.stl` – base plate + four stator posts | `crank_base.scad` | plate down, posts up |
| `crank_stator.stl` – 8-coil stator with mounting lugs | `crank_stator.scad` | flat, coil windows up |
| `crank_top.stl` – top plate + crank bearing boss | `crank_top.scad` | plate down, boss up |
| `crank_rotor.stl` – magnet rotor, **print 2** | `crank_rotor.scad` | flat, magnet pockets up |
| `crank_hub.stl` – shaft clamp hub, **print 2** (one per rotor) | `crank_hub.scad` | boss down |
| `crank_gear_big.stl` – 66T rotor gear | `crank_gears.scad` | flat |
| `crank_gear_small.stl` – 22T crank gear | `crank_gears.scad` | flat |
| `crank_arm.stl` – crank arm | `crank_arm.scad` | flat |
| `crank_knob.stl` – crank knob | `crank_tray.scad` | washer down |
| `crank_tray.stl` – electronics tray | `crank_tray.scad` | opening up |
| `crank_lid.stl` – tray lid | `crank_tray.scad` | flat |
| `crank_foot.stl` – screw-on foot, **print 4** | `crank_tray.scad` | flange down |
| `crank_spacer.stl` – stator→plate spacer, **print 4** | `crank_tray.scad` | standing up |

| Winder STL (`stl/`) | Source (`cad/`) | Print orientation |
|---|---|---|
| `crank_winder_form.stl` – mandrel + base cheek + end-plate posts | `crank_winder.scad` | cheek down, mandrel up |
| `crank_winder_hub.stl` – shaft clamp with 608 boss | `crank_winder.scad` | flange down |
| `crank_winder_end.stl` – removable front cheek | `crank_winder.scad` | flat |
| `crank_winder_crank.stl` – crank arm + knob | `crank_winder.scad` | arm flat, knob up |
| `crank_winder_upright.stl` – 608 bearing plate | `crank_winder.scad` | flat |
| `crank_winder_clamp.stl` – U-clamp for the upright | `crank_winder.scad` | web down, walls up |
| `crank_winder_base.stl` – base plate with C-clamp slot | `crank_winder.scad` | flat |
| `crank_spool_stand.stl` – spool stand, base + 80 mm post | `crank_winder.scad` | flat, post up |
| `crank_spool_cone.stl` – stepped spool cone, **print 2** | `crank_winder.scad` | flange down |
| `crank_counter_cam.stl` – 4 mm spiral cam | `crank_winder.scad` | flat |
| `crank_counter_plate.stl` – counter plate + C-clamp foot | `crank_winder.scad` | foot down, plate up |
| `crank_counter_plunger.stl` – follower plunger | `crank_winder.scad` | standing |
| `crank_guide_base.stl` – C-clamp base + 8 mm rod socket | `crank_winder.scad` | flat, socket up |
| `crank_guide_carriage.stl` – sliding carriage + eyelet | `crank_winder.scad` | flat |
| `crank_tension_body.stl` – inline felt tensioner body | `crank_winder.scad` | flat |
| `crank_tension_plunger.stl` – spring-loaded felt plunger | `crank_winder.scad` | standing |

`stl/handcrank.3mf` is a Bambu Studio project with the tray and base pre-plated.

## Commands

```bash
python3 cad/tools/export.py                 # export all parts to stl/ (binary, centred, on z=0)
python3 cad/tools/export.py base stator     # only some parts
python3 cad/tools/render.py                 # regenerate renders/*.png (run export.py first)
openscad cad/crank_assembly.scad            # assembled preview (add -D EXPLODE=45)
openscad -D 'CHECK="rotor:stator"' cad/crank_assembly.scad   # clearance check
openscad -D SECTION=true cad/crank_assembly.scad             # half-section
openscad cad/crank_winder_assembly.scad            # coil winder preview (add -D CW_EXPLODE=20)
openscad cad/crank_spool_assembly.scad             # spool holder preview
openscad cad/crank_counter_assembly.scad            # turns counter preview
openscad cad/crank_guide_assembly.scad             # wire guide preview
openscad cad/crank_tension_assembly.scad           # wire tensioner preview
```

`export.py` prints the size, triangle count and open-edge count per part; `bad edges: 0` means the mesh
is manifold. Run `render.py` after `export.py` if you changed the STLs.

OpenSCAD 2021.01 or later. `crank_common.scad` holds every parameter (magnet pitch, rotor/stator
thickness, gear module, bearing seats) and the helpers (involute profile, D-bore, rotor/stator modules),
so dimensions are changed in one place.

## Print parts

| Part | Qty | Notes |
|---|---|---|
| `crank_base` | 1 | Base plate, four M3 insert posts, 608 pocket for the rotor shaft |
| `crank_stator` | 1 | 8 coil windows, 4 mounting lugs (M3 through), wire channel on top |
| `crank_top` | 1 | Top plate, 608 pocket in the crank boss, rotor guide bore |
| `crank_rotor` | 2 | 8 magnet pockets, 4 screws to the hub; use one as printed and one flipped |
| `crank_hub` | 2 | Clamp hub with a pinch slit: one under the bottom rotor, one above the top rotor |
| `crank_gear_big` | 1 | 66T, 1.5 mm module, clamp hub on the rotor shaft |
| `crank_gear_small` | 1 | 22T, clamp hub on the crank shaft |
| `crank_arm` | 1 | Arm plus M6 knob bolt and nut trap |
| `crank_knob` | 1 | Printable knob (an M6 star knob also works) |
| `crank_tray` | 1 | Electronics tray under the plate, gland for the output cable |
| `crank_lid` | 1 | Screw-on lid with a vent slot |
| `crank_foot` | 4 | Screw-on feet with M3 nut traps; set the 20 mm bench clearance |
| `crank_spacer` | 4 | Spacer tube Ø14 × 12.4 mm between a stator lug and the top plate |

![All 3D printed parts](renders/01_3D.jpeg)

The coil winder, spool holder, turns counter, wire guide and wire tensioner are separate accessories; their printed parts are listed under *Coil winder*.

## Other parts

| Item | Qty | Size / spec |
|---|---|---|
| N48 disc magnets | 16 (+1 spare) | Ø15 × 3 mm |
| 608-2RS bearings | 2 (+1 for the winder) | 8 × 22 × 7 mm |
| Silver-steel shaft | 2 (+55 mm for the winder) | Ø8 mm, one ground flat; rotor 55 mm, crank 32 mm |
| M3 socket screws | 4 × 30 | Stack screws: top plate → spacer tube → stator lug → base post insert |
| M3 × 16 | 8 | Rotor discs to clamp hubs (7 mm disc + 4.3 mm hub body = 11.3 mm, so 16 mm is the shortest screw that still engages) |
| M3 × 8 + nuts | 8 | Tray lid and feet |
| M6 × 40 bolt + nut | 1 | Knob through the crank arm |
| M3 heat-set inserts | 8 | 4 in the base posts, 4 in the plate underside for the tray |
| Enamelled copper wire | ≈185 m | 0.30 mm, 304–320 turns per coil (≈23 m each); 500 g spool = 770 m at 0.30 mm |
| Bridge rectifier | 1 | e.g. KBPC2504 or a 4× 1N5408 bridge |
| Capacitors | 2–3 | 1000 µF 25 V (buffer) |
| 5 V USB buck module | 1 | MP1584 / LM2596 set to 5.1 V, 1 A |
| USB-A pigtail | 1 | To the device's charge port (USB-A→USB-C adapter if needed) |
| Spacer tubes | 4 | Printed (`crank_spacer`), or aluminium cut to `CR_TPOST_H` = 11.9 mm of clear height |

## Assembly

Read the whole sequence first: the two rotors and their clamp hubs are built as sub-assemblies
**before** the stator goes in, because the M3 hub screws are inserted from the magnet face and that
face ends up 0.6 mm from the stator.

### A. Rotor sub-assemblies (×2, mirror images)

![Empty rotor pockets and the stacked magnets](assembly/assembly_a_1.jpg)

*Before gluing: two empty discs and the magnet stack. Dot one reference face on every magnet before it goes in.*

![Both rotors with the magnets glued in](assembly/assembly_a_2.jpg)

*After gluing: alternating pattern, marked rims visible. Some magnets chipped when they snapped together — keep loose magnets apart; a chipped edge is cosmetic but must not sit proud of the disc face.*

1. **Magnets.** Press the 16 N48 discs into the rotor pockets, alternating polarity around the circle.
   Do not hunt for N/S: stack all 16 (they self-align, so every magnet in the stack has the same pole
   facing up) and dot that exposed face on the rim of each as you slide it off — call it **A**. The
   bridge rectifier makes the absolute pole irrelevant; only the pattern matters. Both discs are built
   **magnet face up**:

   | Pocket | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
   |---|---|---|---|---|---|---|---|---|
   | Rotor 1 (bottom) | A↑ | A↓ | A↑ | A↓ | A↑ | A↓ | A↑ | A↓ |
   | Rotor 2 (top) | A↓ | A↑ | A↓ | A↑ | A↓ | A↑ | A↓ | A↑ |

   Rotor 2 is the **inverse** of rotor 1 because it is flipped at installation (step 9). Copying rotor
   1 would put like poles across the gap and collapse the output. Glue each magnet flush with the disc
   face — never proud, the rotor-to-stator gap is 0.6 mm. Before fitting the hubs, hold the two
   finished discs magnet-face to magnet-face with the pockets aligned: they must attract. Repulsion
   means rotor 2's pattern is wrong.
2. **Hub to disc.** Lay a rotor with its **magnet face up**. Drop a clamp hub into the recess so its
   body sits against the disc, and fit 4 × M3×16 through the counterbored holes in the magnet face into
   the hub's self-tapping holes. Snug them: the counterbore is 6.2 mm, so the heads end up flush with
   the magnet face. This is the only chance to fit these screws.
3. **Shaft.** Slide the hub onto the rotor shaft (flat to flat) and tighten the pinch screw through the
   hub's side slit.
4. **Repeat** for the second rotor, but with its **magnet face down** (mirror image). The two discs are
   identical parts; the second one is simply flipped.

### B. Frame and alternator

5. **Base bearing.** Press a 608 into the base plate's top pocket, flush with the plate top.
6. **Bottom rotor.** Slide the shaft through the bearing from above. The hub's 10 mm boss sits on the
   bearing inner race, so the disc turns 5.8 mm above the plate.
7. **Posts.** Heat-set four M3 inserts into the base-plate posts. Lower the **stator** onto them, coil
   windows up, with the wire exit notch at the −x side. Do not screw it down yet.
8. **Coils.** Wind 8 coils on the coil winder (see *Coil winder*): 19–20 turns per layer × 16 layers
   ≈304–320 turns of 0.30 mm wire each. Slide each coil into a window with its long axis radial, inner
   end toward the hub. Join them 2 in series × 4 in parallel (see *Electrical notes*), then run the two
   output leads through the channel on the stator's top face and out of the −x hole.
9. **Top rotor.** Lower the second rotor onto the shaft, magnet face **down**, so its magnets face the
   stator. Align it with the bottom rotor: its magnets sit directly over the lower ones, with opposite
   polarity (the pattern in step 1 is already mirrored for this). Tighten its hub pinch screw.
10. **Top plate.** Fit the four **spacer tubes** on the stator lugs, then the top plate, and run the
    four M3×30 screws down through the plate, the spacers, the stator lugs and into the base-post
    inserts. Do not fully tighten yet.
11. **Crank bearing.** Press the second 608 into the crank boss, flush with the boss top, and slide the
    crank shaft down through it.

### C. Drive and electronics

12. **Gears.** Clamp the **66T** gear to the rotor shaft above the top plate and the **22T** gear to the
    crank shaft, both with their pinch screws. The centres are 66.4 mm apart, giving ≈0.4 mm backlash:
    turn the crank by hand and check for a smooth mesh with no binding before going further.
13. **Arm and knob.** Bolt the arm to the crank shaft and tighten its pinch screw. Push the M6 bolt
    through the knob, then through the arm's end, and fit the M6 nut in the trap under the arm; tighten
    from above.
14. **Electronics.** Solder the coils to the bridge rectifier and the capacitor bank, then to the 5 V
    module's input, and the module's output to the USB pigtail. Fix the boards in the tray, run the
    pigtail out through the −x gland, and screw the tray and its lid under the base plate. Fit the four
    feet.
15. **Test.** Spin the crank slowly: the rotor should run free with a light cogging from the magnets,
    and the multimeter should show ≥5 V DC at the module output. Load it with a phone and confirm the
    output holds 5 V. Check that no screw head or magnet touches the stator (the gap is 0.6 mm per
    side).

## Coil winder

The eight coils are much easier to make identical on the printed winder in `cad/crank_winder.scad`. The
form sets a **3.8 × 28.0 mm** inner opening; 16 layers of 0.30 mm wire build out to about
**13.4 × 37.6 mm**, 6 mm thick, which drops into the 14 × 40 × 6 mm stator windows.

![Coil winder, exploded](renders/crank_winder.png)

*Exploded view: base, clamp, bearing upright, form and hub, end plate and crank.*

![Coil winder form](renders/crank_winder_form.png)

*The form: 3.8 × 28.0 mm mandrel, two end-plate posts, and the 6 mm winding gap.*

Winding target: **19–20 turns per layer × 16 layers = 304–320 turns** of 0.30 mm wire, about 23 m per
coil. Check the first coil in a stator window before winding the other seven. 0.32 mm wire fills the
6 mm gap with fewer turns; the 3.8 mm mandrel is sized for 0.30 mm.

| Winder part | Qty | Notes |
|---|---|---|
| `crank_winder_form` | 1 | Base cheek, 3.8 × 28 mm mandrel, end-plate posts |
| `crank_winder_hub` | 1 | Shaft clamp with 10 mm 608 boss |
| `crank_winder_end` | 1 | Removable front cheek |
| `crank_winder_crank` | 1 | Crank and knob |
| `crank_winder_upright` | 1 | 608 bearing plate |
| `crank_winder_clamp` | 1 | U-clamp for the upright |
| `crank_winder_base` | 1 | Base plate with C-clamp slot |

Hardware: 1 × 608-2RS, 55 mm of 8 mm shaft, 4 × M3×8 (form to hub), 2 × M3×8 (end plate),
2 × M3×16 + nuts (hub and crank pinch), 2 × M3×30 + nuts (clamp through-bolts), 4 × M3×8 (clamp to
base). All parts print flat, no supports.

Assembly:

1. Press the 608 into the upright's front pocket; it seats against the 20 mm shoulder.
2. Screw the clamp to the base with four M3×8 from below; slide the upright into the clamp and fit the
   two M3×30 through-bolts and nuts.
3. Screw the hub to the back of the form with four M3×8 through the form face.
4. Slide the shaft through the bearing; fit the form hub on the front and the crank on the back;
   tighten both pinch screws with the hub's 10 mm boss against the bearing inner race.
5. Fit the end plate on the two posts with M3×8. The gap between the cheeks is 6.0 mm.
6. Clamp the base to the bench through the front slot if the tool walks while winding.

Winding:

1. Wrap the mandrel with one layer of PET tape as a release film; tape the start lead to the base
   cheek.
2. Feed from the spool through the tensioner and wire guide with light tension; keep the wire flat and count 19–20 turns per layer.
3. After 16 layers, tape the coil, remove the end plate, and slide the coil forward off the mandrel.
4. Check thickness (≤6.0 mm), width (≤14 mm) and length (≤38 mm) against a stator window; adjust the
   layer count before winding the rest.

### Spool holder

![Spool holder](renders/crank_spool.png)

*Spool holder with the demo spool (not printed): stand, two stepped cones, M8 axle and wing nut.*

The stand is separate; place it on the bench on the spool side of the winder. The M8 bolt drops into the
post's open U-slot, so the spool can be changed without threading the bolt out. The stepped cones
(12/16/20/24 mm) centre common spool bores; the felt washer between the post and the first cone sets the
drag.

| Spool part | Qty | Notes |
|---|---|---|
| `crank_spool_stand` | 1 | Base + 80 mm post with U-slot for the M8 axle |
| `crank_spool_cone` | 2 | Stepped 12/16/20/24 mm spool-bore adapters |

Hardware: M8 × 120–150 bolt, M8 wing nut + washer, 30 mm OD × 8 mm ID felt or leather washer.

1. Drop the bolt through the post's U-slot, head behind the post.
2. Slide on the felt washer, cone (large flange out, small end toward the spool), the spool, the second
   cone, a washer and the wing nut.
3. Tighten the wing nut until the spool turns with light drag; it should not overrun when you stop
   pulling.
4. Clamp the base through the front slot; feed the wire to the winder.

### Turns counter

![Turns counter](renders/crank_counter.png)

*Turns counter: spiral cam on the rotor shaft, counter plate with follower guide, and a demo hand tally (not printed).*

The cam makes one 4 mm rise per rotor revolution. Clamp the counter plate so the follower touches the cam; a light spring returns the plunger, and the tally button counts one per revolution. Zero the tally before each coil and wind to 304–320.

| Counter part | Qty | Notes |
|---|---|---|
| `crank_counter_cam` | 1 | 16–20 mm spiral cam, 4 mm rise, 8 mm shaft clamp |
| `crank_counter_plate` | 1 | Foot + upright, 5.2 mm follower guide, zip-tie slots, C-clamp slot |
| `crank_counter_plunger` | 1 | 5 mm rod, guide flange, rounded tip |

Hardware: hand tally counter, light spring (pen spring), 2 zip ties, C-clamp, M3×16 + nut for the cam pinch.

1. Slide the cam onto the rotor shaft beside the upright; tighten its pinch screw.
2. Clamp the counter plate to the winder base or bench; line the follower hole up with the cam and adjust the plate until the cam's outer profile just touches the plunger.
3. Insert the plunger through the plate, rounded tip against the tally button; the flange on the cam side, spring between flange and plate.
4. Zip-tie the tally to the plate with its button against the plunger; zero the tally.
5. One cam revolution = one count. Wind 304–320 and stop.

The tally may need a lighter return spring; the 4 mm cam rise gives a clear click without over-travelling the button.

### Wire guide

![Wire guide](renders/crank_guide.png)

*Wire guide: C-clamp base, 8 mm rod, sliding carriage and PTFE eyelet.*

The guide sits at the form and keeps the wire off the cheeks while you lay each layer. The carriage slides on the rod; pinch it at the form centre, then move it up and down across the 6 mm coil as the layers build.

| Guide part | Qty | Notes |
|---|---|---|
| `crank_guide_base` | 1 | C-clamp base, 8 mm rod socket, M3 set screw |
| `crank_guide_carriage` | 1 | 8 mm slide, pinch, 50 mm arm, 3.2 mm eyelet |

Hardware: 8 mm × 150 rod, M3×16 + nut for the carriage pinch, M3 set screw for the base, C-clamp, 3 mm OD × ~1.5 mm ID PTFE tube.

1. Clamp the base to the bench or winder base; insert the 8 mm rod and tighten the set screw.
2. Slide the carriage onto the rod; set the eyelet at the form centre and pinch the carriage.
3. Glue a 10 mm length of PTFE tube in the eyelet; thread the wire through it.
4. Move the carriage up and down across the 6 mm coil to lay the turns evenly; keep light tension.

### Wire tensioner

![Wire tensioner](renders/crank_tension.png)

*Wire tensioner on the guide rod: felt clamp, spring-loaded plunger and M3 adjuster.*

The tensioner clips onto the 8 mm wire-guide rod below the carriage. Two felt pads clamp the wire; the spring-loaded plunger and M3 adjuster set a light, repeatable drag. It takes the overrun out of the spool and keeps the turns tight without stretching the wire.

| Tensioner part | Qty | Notes |
|---|---|---|
| `crank_tension_body` | 1 | 8 mm rod clamp, open wire channel, fixed pad recess |
| `crank_tension_plunger` | 1 | spring-loaded felt pad |

Hardware: M3×20 adjuster, M3 pinch, pen spring, 2 × 10 mm felt pads.

1. Slide the body onto the wire-guide rod below the carriage; pinch it in place.
2. Glue a felt pad into the body recess and one onto the plunger.
3. Insert the plunger, spring and M3 adjuster.
4. Thread the wire through the channel and adjust the M3 for light drag; the wire should pull smoothly but not overrun when you stop.

## Electrical notes

- **Wiring:** 8 coils at 0.30 mm wire, 304–320 turns each (≈23 m, ≈185 m total). Two in series
  per branch, four branches in parallel: about 10–15 V AC at 150–200 rpm, which the rectifier and
  capacitor bank turn into a stiff DC rail for the 5 V module.
- **Coil fit:** the winder builds a 13.4 × 37.6 mm coil, 6 mm thick, on a 3.8 × 28.0 mm mandrel:
  16 layers × 19–20 turns of 0.30 mm. It fits the 14 × 40 × 6 mm window with about 0.3 mm side
  clearance; check the first coil. 0.32 mm wire needs fewer layers/turns; 0.35–0.40 mm do not reach
  300 turns in this window.
- **Winding jig:** `crank_winder` makes all eight coils identical; see *Coil winder*. Count layers
  rather than every turn; 16 layers is the target.
- **Output:** the 5 V module feeds a USB-A pigtail, into the device's sealed charge port. Do **not**
  connect the raw alternator to the device: its UPS needs a regulated input.
- **Power:** expect 5–10 W at the battery after losses for 10–20 W of arm effort, i.e. roughly 1 minute
  of cranking per minute of runtime on a Pi 5-class device. Cranking a phone charge is the realistic
  use.
- **Direction and polarity:** the bridge rectifier makes the output polarity independent of crank
  direction, so the handle can be turned either way.
- **Safety:** the alternator can produce well over 20 V open circuit if spun fast; the 5 V module's input
  rating is the limit. Fit the capacitor bank before the module and never short the output.

## Printing notes

- No supports anywhere: every generator and coil-winder part prints flat or standing on a flat face.
- The rotor discs are identical; print two and flip one.
- The gears print flat. Use 4 walls and 40 % infill for the 66T gear; the teeth are 1.5 mm module.
- PETG for the gears and arm is worth it; PLA is fine for the frame.
- The stator needs the coil windows clean: print at 0.2 mm layers and check the windows before winding.

## Credit

The printed frame, rotor/stator arrangement, gear step-up and coil winder are this project's own CAD.
The generator concept and winding approach were informed by the public build videos transcribed in
`reference/yt/` (transcripts only; the videos themselves are not redistributed); the reference build's
winding jig informed the winder.

## Use at your own risk

This is a hobby project, published as-is, with no warranty of any kind. The case and the wiring information are design proposals, not certified hardware. You are responsible for your own build: check the fit of your parts, verify polarity and fusing before connecting lithium cells, and never leave a charging pack unattended. Anything you print, assemble or power up is at your own risk; the author accepts no liability for damage, injury, data loss or fire.

