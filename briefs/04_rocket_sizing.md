# Rocket Sizing: 500 kg to LEO

## The Rocket Equation

Reaching LEO requires ~9,200 m/s of delta-v (including gravity and drag losses). Chemical rockets achieve roughly **2–3% payload fraction** — payload is 2–3% of total liftoff mass.

For 500 kg: `500 kg / 0.025 = ~20,000 kg liftoff mass`

This puts the mission in the **small launch vehicle class** — 20–60 tonnes liftoff mass.

## Real-World Comparators

| Vehicle | Payload to SSO | Liftoff Mass | Height | Diameter | Thrust |
|---|---|---|---|---|---|
| Rocket Lab Electron | ~300 kg | 13 t | 18 m | 1.2 m | 162 kN |
| **Firefly Alpha** | **~630 kg** | **54 t** | **29 m** | **1.8 m** | **736 kN** |
| ABL RS1 | ~1,350 kg | ~40 t | 27 m | 1.8 m | ~890 kN |
| Falcon 9 | ~22,800 kg | 549 t | 70 m | 3.7 m | 7,600 kN |

**Firefly Alpha is the closest match.** Electron is slightly undersized; Falcon 9 is grotesquely oversized.

## Propellant Choice: Methane/LOX

| Propellant | Isp (vacuum) | Notes |
|---|---|---|
| RP-1 / LOX | ~340s | Dense, simple storage, most common small rocket |
| **Methane / LOX** | **~360s** | Better Isp, **enables reusability** — less engine coking |
| LH2 / LOX | ~450s | Highest efficiency, bulky tanks, complex handling |

For a new-design vehicle, **methane/LOX is the correct choice** — not for per-flight cost savings (propellant is <1% of launch cost) but because methane enables engine reuse, which is where long-term economics are won.

## Infrastructure Implications

A Firefly Alpha-class vehicle is manageable infrastructure:
- Launch pad footprint: modest, road-transportable components
- Propellant storage: ~50 tonnes (not hundreds)
- Integration facility: ~35–40m tall building
- Thrust load: ~750 kN (vs. Falcon 9's 7,600 kN — simpler flame trench)

**Estimated site build cost for this class: $150–300M** — significant, but not a billion-dollar megaproject.
