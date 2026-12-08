# Feasibility: second-hand car alternator instead of the axial-flux generator

Research note, 2026-11-20. Question: should this project adopt the salvage advice from
Lewis Dartnell's *The Knowledge* (2014) and drive a used car alternator from the hand crank?

**Verdict: technically buildable, technically a regression.** At hand-crank power (10–50 W
mechanical) a claw-pole car alternator is dominated by field, iron and windage losses, needs
15–30:1 step-up gearing and a 12 V battery to excite it, and delivers no more electrical power
than the existing 180 rpm axial-flux machine — at 5–8× the mass. The book's advice is sound for
its own case (pedal/wind input, 50–150 W, 12 V battery bank). It does not transfer to a 5 V
hand charger.

## What the book actually says

> "Spin the shaft and a perfectly steady 12 volts of direct current appears across its
> terminals, regardless of how quickly the shaft is turned." — *The Knowledge*, ch. 2

That sentence is wrong in three ways, and each one matters here:

1. **Cut-in speed.** Below roughly 1000 rpm (alternator shaft) the induced EMF is under the
   battery voltage and output is zero. Output then rises with speed: ~30 % of rating at
   1500 rpm, 100 % at 6000 rpm.
2. **Excitation.** The rotor is a wound field coil, not a permanent magnet. Without a 12 V
   source feeding the field through the regulator, a stock alternator produces only residual
   millivolts. "One-wire" units self-excite only after being flashed and spun fast; the
   practical bootstrap is a battery and a charge-warning lamp.
3. **"Steady 12 V"** is the regulator holding 14.4 V *while the machine has current to spare*.
   It is not independent of shaft speed.

The book's surrounding context is a windmill or waterwheel through bicycle gearing, charging a
12 V lead-acid bank (and later electrolysis). Its companion *Wired* piece is explicit about the
speed problem: gear it up, or rewind the stator with thinner wire. Both are pedal/wind-scale
fixes.

## Why the numbers don't work for a hand crank

Claw-pole alternator, 90 A / 14 V class, from the standard first-order model (cut-in 1000 rpm,
τ = 1400 rpm, efficiency 55–75 %):

| Alternator speed | Current capability at 14.4 V | Equivalent power | Spin loss, field at 5 % |
|---|---|---|---|
| 600 rpm | 0 | 0 | 7 W |
| 1000 rpm | 0 | 0 | 12 W |
| 1200 rpm | 12 A | 180 W | 14 W |
| 1440 rpm | 25 A | 360 W | 17 W |
| 2400 rpm | 59 A | 840 W | 30 W |
| 3000 rpm | 70 A | 1010 W | 40 W |

Two separate problems:

**Speed.** The crank turns at 60–90 rpm. Reaching 1200 rpm needs 13–20:1; reaching the
alternator's efficient 2400–3000 rpm needs 27–50:1. The existing 66T:22T pair is 3:1 and gives
180 rpm at the rotor. A second stage — belt or gear — plus a lay shaft, a rigid metal bracket
for 5 kg of alternator and 100–200 N of belt tension, and a guard is a new machine, not an
addition.

**Excitation at low speed.** This is the decisive one. The regulator holds 14.4 V. At 1200 rpm
the machine only just exceeds 14.4 V at full field, so even at a 5 W load the regulator runs
at high duty — inferred 25–50 W dissipated in the rotor (3–4 A × 12 V at 70–100 % duty; the
Iowa demo measures ~20 W at a higher shaft speed). Add 8–12 W of bearing, fan and
iron loss and the alternator consumes 45–60 W of mechanical input to put 5 W on the 5 V rail —
under 10 % end-to-end. The axial-flux machine at 180 rpm has no field, no iron core and no
brushes, and converts 10–20 W of cranking into 5–10 W (≈50 %).

Put differently: one minute of comfortable cranking is ~0.5 Wh of arm work. The alternator's
own field and windage eat most of it before anything reaches the phone.

**Load behaviour.** With a battery connected the regulator will demand 12 A the moment it cuts
in — ~27 N·m at the crank, which stalls a hand crank. The standard pedal-generator fix (the
"HIPPO" leaflet) is a series resistance of 0.5–1 Ω to detune the machine, or an undersized
charge lamp to raise the cut-in speed. Both are workarounds for a machine that is the wrong
size, and both throw away 6–10 % more power.

## Options considered

| Option | What it takes | Hand-crank result |
|---|---|---|
| **A. Stock alternator, 15–20:1, 12 V SLA** | Two-stage step-up, metal frame, belt guard, 12 V 1.3–7 Ah battery, fuse, 14→5 V buck | 5–10 W out for 45–70 W in; 7–10 kg; stalls at cut-in without detuning |
| **B. Rewound stator (thinner wire, more turns)** | Full 3-phase rewind for ~400–600 rpm | Reduces step-up to 5–7:1, but field excitation and the 12 V bus remain; current rating collapses; still 5 kg |
| **C. Permanent-magnet conversion** (magnets in the claw rotor, regulator bypassed) | Machining/fixturing the rotor, balancing, custom rectifier + wide-input buck or shunt dump | Best alternator variant: no field, no battery, self-starting at 300–400 rpm. Irreversible mod, unregulated output, open-circuit voltage can exceed the buck's input rating |
| **D. Keep the axial-flux machine** | — | 5–10 W for 10–20 W in; 1.3 kg; all printed; no battery, no field, no belt |

Option C is the only one that is genuinely attractive on paper; it is also the most work and
turns a salvage part into a machined part, which is contrary to this project's all-printed
premise. Option A is what the book describes and what the pedal-generator literature builds;
it is a 50–150 W machine.

## Pros and cons of the change as a whole

**Pros**

- Cheap and abundant: €20–60 used, any breaker yard, 1 billion vehicles' worth.
- 1 kW+ capability and industrial bearings; tolerant of heat, vibration and overload.
- Built-in 3-phase rectifier and regulator: 14.4 V DC with no winding, magnets or custom
  power electronics. 14 → 5 V is a trivial buck.
- A 12 V bus is a useful system voltage: lights, radio, battery buffer, inverter later.
- Salvage-friendly: the whole generator can be replaced from a wreck.
- No precision printed rotor/stator/gear stack; less CAD and fewer printed parts.

**Cons**

- 100–200× oversized for the 5–10 W use case. Mass 4.6–6.5 kg vs ~0.6 kg for the generator.
- Requires 15–30:1 step-up from a 60–90 rpm crank: second stage, lay shaft, belt, tensioner,
  guard, metal frame. The printed 180 × 126 mm base cannot carry it.
- Wound rotor: needs a 12 V battery and a bootstrap circuit; no output when the battery is
  flat; brushes and slip rings wear; a flat battery is a hard failure.
- Field + iron + windage dominate at low speed: 10–50 W of excitation for a few watts out.
- Regulator + battery present a nonlinear load that stalls the crank at cut-in; needs series
  resistance or lamp tuning, wasting a further 6–10 %.
- Efficiency 55–75 % at rated, far worse at part load; the axial-flux design is ~50 % at its
  design point.
- Electrical safety: 90 A at 14 V into a short is a fire; load dump when the battery
  disconnects can exceed 100 V and kill the buck; reverse polarity destroys the alternator.
- Lead-acid battery adds 1–2 kg, acid and hydrogen; belt nip and 15:1 rotating parts need a
  guard.
- Used-unit condition unknown: diodes, regulator, brushes, bearings. Needs a test rig before
  committing the frame design.
- Loses the project's defining properties: pocketable, all-printed, no battery, crank-any-
  direction, smooth load.

## Rough bill of materials and mass

| Item | Mass | Cost |
|---|---|---|
| Used 70–90 A alternator | 4.6–6.5 kg | €20–60 |
| 12 V 7 Ah SLA (or 1.3 Ah, 0.6 kg) | 2.0 kg | €15–25 |
| V-belt, pulleys, tensioner | 0.4 kg | €15–25 |
| Fuse holder + 15 A fuse, cabling | 0.2 kg | €5–10 |
| Metal bracket / plywood base | 0.8 kg | scrap |
| **Total added** | **8–10 kg** | **€55–120** |
| Current generator + electronics | 1.3 kg | ~€60 |

## Risks if built anyway

- **Stall at cut-in** — the crank bites hard when the regulator closes the loop. Mitigate with
  0.5–1 Ω series resistance or a 24 V 3 W lamp in the field circuit.
- **Battery dependence** — a flat 12 V battery means no output at all. Keep a charged spare or
  add a small PM bootstrap.
- **Load dump** — never disconnect the battery while cranking; add a TVS across the 14 V rail.
- **Frame** — printed PLA creeps under belt tension. Use metal or plywood; print only the
  guard and the crank interface.
- **Gearing** — a printed 22T pinion at 1400 rpm and 1–2 N·m is at the edge; belt drive is
  safer and quieter.

## Recommendation

- **Do not replace the axial-flux generator.** At hand-crank speed the alternator is heavier,
  more complex, battery-dependent, and no more powerful.
- **If the goal changes to a pedal-powered 12 V charger** (50–150 W, phone/laptop/light/
  inverter), the alternator is the right choice and the book's advice applies: bicycle wheel
  as the big pulley, 45–60:1 overall, 12 V battery, charge lamp for excitation, series
  resistance to keep it pedalable. That is a separate project, not a variant of this one.
- **If salvage is the constraint** (no magnets, no wire), a 12 V permanent-magnet blower motor
  or cordless-drill motor is a far better hand-crank generator than a claw-pole alternator:
  1–2 kg, self-exciting, useful from ~300 rpm, no battery, no regulator.

## Sources

- Dartnell, L. *The Knowledge: How to Rebuild Our World from Scratch* (2014), ch. 2 —
  alternator passage and generation/distribution section.
- Dartnell & Johnston, "How to make your own wind turbine", *Wired UK*, Sept 2014 — gearing
  and stator rewind advice.
- Alternator first-order model: cut-in 1000 rpm, τ = 1400 rpm, field 2–6 A, efficiency
  55–75 %, loss breakdown (procalclab alternator/regulator calculator, 2026).
- "Alternator and Racing Cycle Generator" (HIPPO leaflet, rev. 2005) — 100 W continuous human,
  ~60 W electrical, 3000 rpm, battery mandatory, series-resistance detuning, lamp-selected
  cut-in.
- University of Iowa, "Bicycle Generator" demo notes — field coil consumes ~20 W; 6 V battery
  needed to energise, then self-sustaining above a minimum speed.
- Delco Remy, "Flashing the Field" (2026); All About Circuits thread on alternator
  self-excitation — residual magnetism and bootstrap behaviour.
