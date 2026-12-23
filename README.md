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

See the [assembly guide](docs/ASSEMBLY.md) for the complete build, coil-winder setup, electrical notes
and testing.

## Credit

The printed frame, rotor/stator arrangement, gear step-up and coil winder are this project's own CAD.
The generator concept and winding approach were informed by the public build videos transcribed in
`reference/yt/` (transcripts only; the videos themselves are not redistributed); the reference build's
winding jig informed the winder.

## Use at your own risk

This is a hobby project, published as-is, with no warranty of any kind. The case and the wiring information are design proposals, not certified hardware. You are responsible for your own build: check the fit of your parts, verify polarity and fusing before connecting lithium cells, and never leave a charging pack unattended. Anything you print, assemble or power up is at your own risk; the author accepts no liability for damage, injury, data loss or fire.

