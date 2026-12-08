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

`stl/handcrank.3mf` is a Bambu Studio project with the tray and base pre-plated.

## Commands

```bash
python3 cad/tools/export.py                 # export all parts to stl/ (binary, centred, on z=0)
python3 cad/tools/export.py base stator     # only some parts
python3 cad/tools/render.py                 # regenerate renders/*.png (run export.py first)
openscad cad/crank_assembly.scad            # assembled preview (add -D EXPLODE=45)
openscad -D 'CHECK="rotor:stator"' cad/crank_assembly.scad   # clearance check
openscad -D SECTION=true cad/crank_assembly.scad             # half-section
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

## Other parts

| Item | Qty | Size / spec |
|---|---|---|
| N48 disc magnets | 16 (+1 spare) | Ø15 × 3 mm |
| 608-2RS bearings | 2 | 8 × 22 × 7 mm |
| Silver-steel shaft | 2 | Ø8 mm, one ground flat; rotor 55 mm, crank 32 mm |
| M3 socket screws | 4 × 30 | Stack screws: top plate → spacer tube → stator lug → base post insert |
| M3 × 16 | 8 | Rotor discs to clamp hubs (7 mm disc + 4.3 mm hub body = 11.3 mm, so 16 mm is the shortest screw that still engages) |
| M3 × 8 + nuts | 8 | Tray lid and feet |
| M6 × 40 bolt + nut | 1 | Knob through the crank arm |
| M3 heat-set inserts | 8 | 4 in the base posts, 4 in the plate underside for the tray |
| Enamelled copper wire | ≈ 180 m | 0.30–0.32 mm, 300–350 turns per coil (≈19–22 m each); 500 g spool = 770 m at 0.3 mm |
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
8. **Coils.** Wind 8 coils of ≈300–350 turns of 0.30–0.32 mm enamelled wire (≈19–22 m per coil) and
   lay them into the windows. Join them 2 in series × 4 in parallel (see *Electrical notes*), then
   run the two output leads through the channel on the stator's top face and out of the −x hole.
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

## Electrical notes

- **Wiring:** 8 coils at 0.30–0.32 mm wire, 300–350 turns each (≈19–22 m, ≈180 m total). Two in series
  per branch, four branches in parallel: about 10–15 V AC at 150–200 rpm, which the rectifier and
  capacitor bank turn into a stiff DC rail for the 5 V module.
- **Coil fit:** the 14 mm window takes 21 turns per layer at 0.30 mm, so 350 turns is 17 layers ≈4.7 mm
  of the 6 mm window. 0.35 mm only reaches 324 turns; 0.40 mm cannot reach 300 in this window.
- **Winding jig:** eight identical coils are much easier on a crank-driven form. The reference build
  uses a bearing-mounted shaft, interchangeable forms and a spool holder; for eight coils a printed form
  with the coil's inner opening, a lead slot and a clamp plate on a bolt-and-crank is enough. Count
  turns mechanically or mark every 50, and check the first coil fits the 14 mm window and the 6 mm
  stator before winding the other seven.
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

- No supports anywhere: every part prints flat or standing on a flat face.
- The rotor discs are identical; print two and flip one.
- The gears print flat. Use 4 walls and 40 % infill for the 66T gear; the teeth are 1.5 mm module.
- PETG for the gears and arm is worth it; PLA is fine for the frame.
- The stator needs the coil windows clean: print at 0.2 mm layers and check the windows before winding.

## Credit

The printed frame, rotor/stator arrangement and gear step-up are this project's own CAD. The generator
concept and winding approach were informed by the public build videos transcribed in `reference/yt/`
(transcripts only; the videos themselves are not redistributed).

## Use at your own risk

This is a hobby project, published as-is, with no warranty of any kind. The case and the wiring information are design proposals, not certified hardware. You are responsible for your own build: check the fit of your parts, verify polarity and fusing before connecting lithium cells, and never leave a charging pack unattended. Anything you print, assemble or power up is at your own risk; the author accepts no liability for damage, injury, data loss or fire.

