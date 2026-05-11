# The Software-First Development Approach

## The Hypothesis

AI, LLMs, and additive manufacturing can compress the rocket development cycle — reducing capital required, delaying the largest costs, and allowing a small team to do what previously required hundreds of engineers. The physics don't change; the iteration speed and team leverage do.

## Where It Works

### Engine Design
- **LLM-assisted synthesis**: One engineer absorbs 50 years of NASA combustion research in weeks, not months
- **Generative design + CFD**: AI-assisted topology optimization explores injector and cooling channel geometries human designers wouldn't reach
- **3D printing for iteration**: Design change to new combustion chamber test article in days, not months. Part counts drop from hundreds to dozens (Relativity Space achieved 100x fewer parts)
- **Net effect**: Engine development cost $100–200M → $40–80M; team 200 → 80

### GNC and Flight Software
Nearly entirely a software problem. LLM-augmented teams write, test, and verify flight software faster. Simulation environments replace expensive hardware-in-the-loop rigs.
- **Net effect**: $30–50M over 3 years → $10–20M over 18 months

### Regulatory Documentation
FAA Part 450 / Transport Canada licensing is a massive documentation burden. LLMs draft and iterate safety analysis, FMEA, range safety, and environmental assessments.
- **Net effect**: Team of 10 over 2 years → 3 people over 8 months

### Structures and Vehicle
Generative design tools optimize airframe structures. Digital twins replace many physical structural tests. Strong candidate for AI-acceleration.

## Where It Does Not Work

**Combustion instability** — The killer of rocket programs. Fluid dynamics at combustion scales are chaotic. No simulation fully predicts this. You will burn propellant finding it. Budget for it.

**Turbopump dynamics** — Seal behavior, cavitation, bearing loads at 30,000 RPM in cryogenic fluids require physical testing.

**Regulatory certification** — Transport Canada / FAA will not license a vehicle on simulation alone. Physical test data is a hard requirement.

## The Relativity Space Lesson

Relativity went all-in on 3D printing and software-first manufacturing. The manufacturing approach worked — they printed most of Terran 1. But:
- Still spent ~$1.3B total
- Aeon methane engine required extensive hot fire testing despite simulation
- Market shifted under them (Falcon 9 rideshare got too cheap for small sats)
- Pivoted away from small launch entirely

**Lesson**: The approach genuinely reduces cost but cannot eliminate the physics floor. And market timing risk is real.

## Revised Investment With Software-First Approach

| Phase | Timeline | Cost | Team |
|---|---|---|---|
| Phase 0 — Pure Software | 12–18 months | $5–10M | 12 people |
| Phase 1 — Minimal Hardware | 18–24 months | $20–40M | 30–50 people |
| Phase 2 — Vehicle Build | 24–36 months | $80–140M | 60–100 people |
| Phase 3 — Launch Campaign (existing range) | 12–24 months | $60–100M | 80–130 people |
| **Total to first orbital attempt** | | **$165–290M** | |

**vs. traditional $550–700M**

## The Launch Site Timing Lever

Building a Canadian launch site in parallel with development is the traditional (expensive) approach. Using Kodiak, Andøya, or Vandenberg for the first 5–10 flights delays $150–300M by 4–6 years — until the vehicle is proven and customers are signed. Only then does a Canadian site make economic sense.

## Development Cost Compression Summary

| Component | Traditional | Software-First | Savings |
|---|---|---|---|
| Engine development | $100–200M | $40–80M | ~55% |
| Vehicle development | $200–400M | $80–150M | ~60% |
| Launch site | $150–300M | Deferred | 100% (delayed) |
| Working capital | $100–200M | $60–120M | ~40% |
| **Total** | **$550–1,100M** | **$180–350M** | **~65%** |
