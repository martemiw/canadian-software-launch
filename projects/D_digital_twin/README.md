# Project D — Vehicle Performance & Business Case Digital Twin

## Purpose

An interactive model that connects launch vehicle design parameters to mission performance to business economics in one coherent, live system. Change a design parameter — Isp, mass ratio, launch site, propellant type — and watch the payload fraction, cost per kg, addressable market, and NPV update in real time.

Designed to be **shared with investors** who can explore the trade space themselves. An investor who spends 20 minutes adjusting assumptions and finds the model holds up is more convinced than one who sat through a slide deck.

## What It Proves

- Systems engineering thinking: design decisions connect to economics, not just physics
- The founder holds the full vehicle system in their head, not just one subsystem
- Commercial depth alongside technical credibility — rare combination
- The "digital twin before touching metal" thesis, demonstrated at vehicle level

## Key Features

### v1 (Weeks 1–3) — Propulsion and Performance Core
- [ ] Vehicle parameter inputs (sidebar): Isp (s), propellant mass fraction, number of stages, staging split
- [ ] Compute: delta-v budget, payload fraction (Tsiolkovsky, multi-stage), gross liftoff mass for target payload
- [ ] Target orbit inputs: altitude (km), inclination (°), launch site
- [ ] Apply delta-v penalty for inclination changes from launch site latitude
- [ ] Output: payload mass (kg), payload fraction (%), gross mass (t), propellant mass (t)
- [ ] Plotly chart: payload fraction vs. Isp for current vehicle configuration

### v2 (Weeks 4–6) — Business Economics Layer
- [ ] Unit economics: vehicle manufacturing cost model ($M), launch ops cost, range fees, insurance
- [ ] Revenue model: launch price input ($M), launches per year slider
- [ ] Reusability model: flight reuse count slider → manufacturing cost amortization → COGS per launch
- [ ] Annual P&L: revenue, COGS, gross profit, fixed costs (headcount × salary), EBITDA
- [ ] NPV calculator: discount rate, growth rate, terminal multiple → enterprise value
- [ ] Break-even analysis: launches/year required to reach EBITDA positive
- [ ] Sensitivity tornado chart: which inputs move NPV most

### v3 (Weeks 7–10) — Market and Competitive Layer
- [ ] Market demand model: SSO small sat launches/year globally, Softrock market share slider
- [ ] Competitive positioning: Falcon 9 rideshare price/kg as floor, dedicated launch premium
- [ ] Site comparison: select Canadian site → show delta-v penalty vs. baseline, payload impact, addressable inclinations
- [ ] Scenario presets: Conservative / Base / Optimistic
- [ ] Export: shareable link (Streamlit Cloud) or PNG/PDF of all charts

## Technical Architecture

```
src/
├── app.py                      # Streamlit entry point — sidebar inputs, tabbed outputs
├── physics/
│   ├── rocket_equation.py      # Multi-stage Tsiolkovsky, gravity/drag losses
│   ├── trajectory.py           # Delta-v budget model (simplified vs Project A's full 6-DOF)
│   └── orbit.py                # Inclination change delta-v, SSO conditions
├── economics/
│   ├── unit_economics.py       # COGS model: vehicle, ops, range, insurance
│   ├── pnl.py                  # Annual P&L builder
│   ├── valuation.py            # DCF, NPV, break-even
│   └── market.py               # TAM, market share, competitive pricing model
├── viz/
│   ├── performance.py          # Payload fraction charts, delta-v waterfall
│   ├── financials.py           # P&L bar charts, NPV curves, sensitivity tornado
│   └── market.py               # Market share, TAM visualization
└── scenarios/
    ├── presets.py              # Conservative / Base / Optimistic parameter sets
    └── defaults.py             # Default values for a methane/LOX Alpha-class vehicle
```

## Key Libraries

```
streamlit       # Interactive web app — sliders, number inputs, tabs
plotly          # All charts — interactive, investor-friendly
numpy           # Numerics
pandas          # Data manipulation for charts
scipy           # Optimization (break-even solver)
```

No LLM API needed for this project — it is a pure physics + financial model.

## Default Vehicle Parameters (Methane/LOX Alpha-class)

These are the starting point when the app loads. Based on the Firefly Alpha-class analysis.

```python
DEFAULTS = {
    # Propulsion
    "isp_stage1_s": 330,        # sea level Isp, methane/LOX
    "isp_stage2_s": 363,        # vacuum Isp, methane/LOX
    "propellant_mass_fraction_s1": 0.88,
    "propellant_mass_fraction_s2": 0.87,
    "staging_mass_split": 0.85,  # fraction of propellant in stage 1

    # Mission
    "target_altitude_km": 500,
    "target_inclination_deg": 97.5,  # SSO
    "launch_site_lat_deg": 45.3,     # Nova Scotia

    # Economics (expendable baseline)
    "vehicle_cost_m": 10.0,
    "launch_ops_cost_m": 2.0,
    "range_fees_m": 0.75,
    "insurance_m": 1.0,
    "launch_price_m": 16.0,
    "launches_per_year": 12,
    "fixed_costs_annual_m": 100.0,

    # Reusability
    "reuse_flights": 1,          # 1 = expendable; 10 = 10-flight reuse
    "reuse_refurb_fraction": 0.2, # refurbishment cost as fraction of new vehicle

    # Financial
    "discount_rate": 0.12,
    "projection_years": 15,
    "terminal_ev_ebitda_multiple": 10,
}
```

## Physics Notes

**Multi-stage rocket equation (two-stage):**
```python
def delta_v_two_stage(isp1, isp2, pmf1, pmf2, staging_split, payload_mass):
    # Stage 2 mass (structure + payload)
    m_s2_dry = (1 - pmf2) * m_prop_s2 / pmf2 + payload_mass
    dv2 = isp2 * 9.81 * ln((m_s2_dry + m_prop_s2) / m_s2_dry)
    # Stage 1 (carries stage 2 as payload)
    dv1 = isp1 * 9.81 * ln(m0 / (m0 - m_prop_s1))
    return dv1 + dv2 - gravity_loss - drag_loss
```

**Inclination change delta-v penalty:**
```python
def inclination_change_dv(v_orbital, delta_i_deg):
    # Pure plane change — actual missions use combined maneuvers, this is conservative
    return 2 * v_orbital * sin(radians(delta_i_deg / 2))
# v_orbital at 500 km ≈ 7,613 m/s
# 1° inclination change ≈ 133 m/s — significant, use to show site latitude matters
```

**Reusability economics:**
```python
def vehicle_cost_per_flight(new_vehicle_cost, reuse_flights, refurb_fraction):
    # Amortize new vehicle cost over reuse_flights, add refurb each flight after first
    return new_vehicle_cost / reuse_flights + new_vehicle_cost * refurb_fraction * (reuse_flights - 1) / reuse_flights
```

## Key Charts

1. **Payload fraction vs Isp** — show the methane advantage over RP-1; show how staging efficiency matters
2. **Delta-v waterfall** — break down the 9,300 m/s budget: gravity loss, drag loss, maneuvers, useful delta-v
3. **P&L bridge** — revenue minus COGS minus fixed costs = EBITDA, for each year of the projection
4. **Break-even curve** — EBITDA vs. launches per year, highlight the break-even point, show reusability shift
5. **NPV sensitivity tornado** — which inputs (reuse flights, launch price, cadence) move NPV most
6. **Reusability step-change** — COGS per launch vs. reuse flight count; show the step-change at 10 reuses

## First LLM Session Prompt

> Build the physics core and Streamlit app skeleton for an interactive launch vehicle performance tool.
> Start with `src/physics/rocket_equation.py` and a basic `src/app.py`.
>
> Requirements:
> - `compute_payload_fraction(isp1_s, isp2_s, pmf1, pmf2, target_dv_ms)` → returns payload fraction as fraction of gross mass
> - `compute_gross_mass(payload_kg, isp1_s, isp2_s, pmf1, pmf2, target_dv_ms)` → returns gross liftoff mass in kg
> - `delta_v_budget(altitude_km, inclination_deg, site_lat_deg)` → returns dict: {gravity_loss, drag_loss, inclination_penalty, orbital_dv, total_dv} all in m/s
> - Streamlit app with sidebar sliders for: Isp stage 1 & 2, propellant mass fractions, target altitude, inclination, launch site latitude
> - Main panel shows: payload fraction %, gross mass (t), delta-v budget breakdown as a Plotly waterfall chart
> - Use the DEFAULTS dict above as starting values
> - Write tests for rocket equation against known values (single-stage, two-stage)
>
> Keep the app to one file for now. Clean, investor-readable labels (no jargon in the UI).

## Success Criteria

An investor adjusts the reusability slider from 1 to 10 flights and says "oh, that's why reusability matters so much." Someone asks to share the link so they can show it to their partners.
