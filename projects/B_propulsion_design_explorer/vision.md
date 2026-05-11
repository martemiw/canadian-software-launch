# AI-Augmented Propulsion Design Explorer

## Problem

Methane/LOX combustion chamber and injector design is one of the most expensive and time-consuming phases of rocket development. Traditional design iteration requires a large team of propulsion engineers, months of CFD computation, and extensive physical test campaigns to converge on a stable design. Combustion instability — the most common killer of rocket programs — is poorly predicted by simulation alone and discovered late, at enormous cost. Small teams cannot afford this process; they either skip it (and fail) or hire the expertise they cannot yet attract.

## Goals

- Given injector geometry and operating parameters, compute thermochemical performance (Isp, c*, Cf, flame temperature) grounded in real combustion physics via Cantera
- Identify acoustic mode frequencies for a given chamber geometry and flag proximity to injection frequencies as a combustion instability risk signal
- Provide AI-generated design suggestions grounded in published NASA and AIAA literature, not hallucination
- Compress the injector design exploration cycle from months of expert time to days for a small team
- Serve as a demonstration to CTO candidates that this is the engineering environment they will work in

## Success Criteria

- Isp and c* outputs match published RPA/CEA reference values for CH4/LOX at O/F=3.5, Pc=100 bar to within 1%
- Acoustic mode frequency calculations reviewed by a credible propulsion engineer and found correctly implemented
- Combustion instability risk flagging correctly identifies at least 3 of 5 known unstable historical injector configurations from published data
- A propulsion engineer shown the tool says they would use it during a design review
- Demo runs end-to-end in under 10 seconds for a single design point evaluation

## Scope

**In scope:**
- Thermochemical equilibrium via Cantera: Isp (vacuum and sea-level), c*, Cf, flame temperature, gamma, molecular weight, speed of sound — for methane/LOX across O/F ratios and chamber pressures
- Injector sizing: orifice velocity, momentum flux ratio, characteristic length (L*)
- Combustion stability analysis: acoustic mode frequencies (longitudinal, tangential, radial), injection pressure drop criterion, Hewitt stability factor
- Gaussian Process surrogate model trained on published injector stability datasets
- Regenerative cooling channel sizing: Bartz heat flux correlation, coolant flow requirements
- AI design suggestion layer: RAG over propulsion literature corpus (shared with Project C) for literature-grounded recommendations
- Streamlit interface with parameter inputs, performance charts, stability risk indicators

**Out of scope:**
- Full CFD simulation (OpenFOAM, Ansys) — this tool uses analytical models and surrogates, not high-fidelity CFD
- Turbopump design
- Structural analysis of engine components
- Multi-element injector array analysis (single-element correlations only in v1)
- Physical test planning or test data ingestion

## Constraints

- Python only; Cantera for all thermochemistry — do not implement combustion equilibrium from scratch
- Streamlit web interface; runs on a laptop CPU without GPU
- All training data for surrogate model sourced from publicly available published literature (NASA SP series, AIAA open access)
- Physics outputs must be validated against published reference values before any investor demo
- Build to demonstrable v1 (thermochemical core + basic stability heuristics) within 4 weeks
