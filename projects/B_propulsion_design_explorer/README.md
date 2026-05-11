# Project B — AI-Augmented Propulsion Design Explorer

## Purpose

A tool that demonstrates how AI and simulation can compress methane/LOX injector and combustion chamber design iteration from months of expert time to days. Engineers input design parameters; the system returns predicted thermochemical performance, stability risk signals, thermal loads, and AI-generated design suggestions grounded in published literature.

## What It Proves

- The highest-credibility technical claim in the pitch: AI compresses combustion design
- Genuine propulsion domain knowledge — a non-expert produces obviously wrong outputs
- That a small AI-augmented team can explore design space a traditional team of 10 cannot
- Directly speaks to the CTO candidate: "this is the tool you'll use"

## Key Features

### v1 (Weeks 1–4) — Thermochemical Core
- [ ] Propellant input: methane/LOX mixture ratio (O/F), chamber pressure (bar)
- [ ] Compute equilibrium combustion products and flame temperature using Cantera
- [ ] Compute theoretical Isp (vacuum and sea-level), characteristic velocity (c*), thrust coefficient (Cf)
- [ ] Visualize: Isp vs O/F curve, flame temperature vs chamber pressure
- [ ] Compare to published data (SpaceX Merlin, Rocket Lab Rutherford, RD-180 where available) as sanity checks

### v2 (Weeks 5–8) — Injector Sizing and Stability Signals
- [ ] Injector input: element type (coaxial swirl, unlike doublet, pintle), number of elements, orifice diameter
- [ ] Compute: injection velocity, momentum flux ratio, Lc (characteristic length)
- [ ] Stability heuristics: Hewitt stability factor, injection pressure drop ratio (target >20% of chamber pressure)
- [ ] Acoustic mode frequencies: compute first three longitudinal, tangential, radial modes for given chamber geometry
- [ ] Flag designs where injection frequencies are close to acoustic modes (combustion instability risk signal)
- [ ] Surrogate model: train a Gaussian Process on published injector datasets to predict stability margin score

### v3 (Weeks 9–14) — AI Design Assistant Layer
- [ ] RAG layer over propulsion literature corpus (shared with Project C)
- [ ] For any flagged stability risk, retrieve relevant case studies and mitigations from literature
- [ ] Design suggestion engine: given current parameters, suggest next design point to explore (Bayesian optimization)
- [ ] Cooling channel designer: given chamber dimensions and heat flux, compute required coolant flow and channel geometry for regenerative cooling
- [ ] Export: design summary PDF, parameter JSON for handoff to CAD/AM workflow

## Technical Architecture

```
src/
├── app.py                      # Streamlit entry point
├── thermo/
│   ├── combustion.py           # Cantera wrapper — equilibrium, Isp, c*, Cf
│   └── propellants.py          # Methane/LOX property definitions
├── injector/
│   ├── sizing.py               # Orifice sizing, injection velocity, Lc
│   ├── stability.py            # Acoustic mode frequencies, stability heuristics
│   └── surrogate.py            # GP surrogate model for stability margin
├── cooling/
│   └── regenerative.py         # Heat flux model, cooling channel sizing
├── ai/
│   ├── suggestions.py          # Bayesian optimization for next design point
│   └── literature.py           # RAG interface (shared with Project C corpus)
└── data/
    ├── validation/             # Published performance data for sanity checks
    └── training/               # Injector dataset for surrogate training
```

## Key Libraries

```
cantera         # Thermochemical equilibrium calculations — the core physics engine
scikit-learn    # Gaussian Process surrogate model
scipy           # Optimization, integration
numpy           # Numerics
plotly          # Interactive charts
streamlit       # Web interface
anthropic       # Claude API for literature RAG and design suggestions
```

## Physics Reference

**Specific impulse (vacuum):**
```
Isp = c* × Cf / g₀
```

**Characteristic velocity:**
```
c* = sqrt(R_u × T_c / (M × γ)) × [2/(γ+1)]^((γ+1)/(2(γ−1))) / γ^0.5
```
(Use Cantera equilibrium solver — do not implement from scratch)

**Injection pressure drop (stability criterion):**
```
ΔP_inj / P_c ≥ 0.20    (Hewitt criterion for stable combustion)
```

**Acoustic mode frequencies (cylindrical chamber):**
```
Longitudinal: f_L = n × c / (2L_c)       n = 1, 2, 3...
Tangential:   f_T = α_mn × c / (π × D_c)  α_11 = 1.841, α_21 = 3.054
Radial:       f_R = β_mn × c / D_c
```
Where c = speed of sound in combustion products (from Cantera).

**Heat flux to chamber wall (simplified Bartz correlation):**
```
q = 0.026 × (μ^0.2 × Cp / Pr^0.6) × (P_c × g / c*)^0.8 × (D_t)^(-0.2) × (A_t/A)^0.9 × σ
```

## Validation Data Sources (Public)

- NASA SP-8120: Liquid Rocket Engine Injectors — design guidelines and experimental data
- NASA SP-194: Liquid Rocket Engine Combustion Stabilization Devices
- AIAA 2014-3671: Methane/LOX injector characterization (open access)
- RPA (Rocket Propulsion Analysis) software — free version for cross-validation of Cantera outputs
- NIST WebBook — methane and LOX thermodynamic properties

## Surrogate Model Training Data

Collect from published sources:
- Injector geometry parameters (element type, orifice diameter, L/D, momentum flux ratio)
- Observed stability behavior (stable / marginal / unstable)
- Available in NASA SP-8120, AIAA combustion stability papers

Target: ~100–200 data points for initial GP training. Label as binary (stable/unstable) for classification, or continuous stability margin where available.

## Methane/LOX Design Targets (Reference Point)

| Parameter | Target Range | Notes |
|---|---|---|
| O/F ratio | 3.4–3.7 | Near-stoichiometric, optimized for Isp |
| Chamber pressure | 60–120 bar | Balance between Isp and structural mass |
| Theoretical Isp (vac) | 363–375 s | Cantera equilibrium at 100 bar |
| Injection pressure drop | >20% of P_c | Stability requirement |
| Chamber L* | 0.9–1.2 m | Sufficient residence time for complete combustion |

## First LLM Session Prompt

> Build the thermochemical core for a methane/LOX propulsion design tool.
> Start with `src/thermo/combustion.py`.
>
> Requirements:
> - Class `CombustionAnalysis` that wraps Cantera to compute equilibrium combustion of methane (CH4) and liquid oxygen (O2)
> - Method `compute_equilibrium(of_ratio, chamber_pressure_bar)` → returns dict with: flame_temperature_K, isp_vacuum_s, isp_sealevel_s, characteristic_velocity_ms, thrust_coefficient, gamma, molecular_weight, speed_of_sound_ms
> - Method `sweep_of_ratio(of_range, chamber_pressure_bar)` → returns DataFrame for plotting Isp and T_c vs O/F
> - Method `sweep_chamber_pressure(of_ratio, pressure_range_bar)` → returns DataFrame for Isp vs Pc
> - Validate against published RPA or CEA output for CH4/LOX at O/F=3.5, Pc=100 bar (expected Isp_vac ≈ 369s)
> - Write pytest tests comparing output to published reference values (within 1%)
>
> Use SI units internally. Assume frozen equilibrium at nozzle throat for simplicity in v1.

## Success Criteria

A credible propulsion engineer (the CTO candidate) reviews the stability analysis and says the acoustic mode calculation and injection pressure drop criterion are correctly implemented. An investor asks for the tool after the demo.
