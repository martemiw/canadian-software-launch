# Vehicle Performance & Business Case Digital Twin

## Problem

Early-stage launch vehicle investors and founding teams evaluate opportunities using static slide decks and disconnected spreadsheets. Design assumptions (Isp, mass ratio, reuse count) are disconnected from mission performance (payload fraction, addressable orbits), which are disconnected from business economics (COGS, EBITDA, NPV). When an investor asks "what happens if you achieve 10-flight reuse?" or "what if launch price drops 20%?" the answer requires manually re-running multiple models. This makes stress-testing assumptions slow and unconvincing, and prevents founders from demonstrating that they hold the full system — technical and commercial — in their head simultaneously.

## Goals

- Connect launch vehicle design parameters to mission performance to business economics in one live, interactive model
- Allow any input to be changed via a slider or number input with all downstream outputs updating instantly
- Enable an investor to explore the trade space themselves during a meeting without needing the founder to operate it
- Demonstrate that reusability is the single most important lever in the business model — visually and numerically
- Show the payload penalty for launching from different Canadian latitudes compared to equatorial sites

## Success Criteria

- An investor adjusts the reuse flight count from 1 to 10 and immediately understands why reusability changes the business without being told
- All physics outputs (payload fraction, delta-v budget) match reference values from Poliastro or RPA to within 5%
- The P&L model produces EBITDA figures consistent with the business model brief (briefs/06_business_model.md) at default parameters
- An investor asks to share the app link with their partners after the demo
- App loads and responds to any input change in under 2 seconds on a standard laptop

## Scope

**In scope:**
- Multi-stage rocket equation: payload fraction, gross liftoff mass, propellant mass — for a two-stage methane/LOX vehicle
- Delta-v budget waterfall: gravity loss, drag loss, inclination penalty, orbital delta-v
- Inclination change penalty as a function of launch site latitude and target orbit
- Unit economics model: vehicle cost (with reusability amortization), launch ops, range fees, insurance, launch price
- Annual P&L: revenue, COGS, gross profit, fixed costs, EBITDA — projected over 15 years
- Break-even analysis: launches per year required to reach EBITDA positive, as a function of reuse count
- NPV / DCF with adjustable discount rate and terminal multiple
- Sensitivity tornado chart: which inputs move NPV most
- Scenario presets: Conservative / Base / Optimistic
- Streamlit web interface with sidebar inputs and tabbed output panels

**Out of scope:**
- Full trajectory simulation (that is Project A)
- Propulsion design optimization (that is Project B)
- Market demand forecasting beyond a simple TAM × share model
- Crew rating, range safety, or regulatory cost modeling
- Integration with live market data or external APIs — all inputs are manual

## Constraints

- Python only; Streamlit for the interface; Plotly for all charts — no paid visualization libraries
- No external APIs required — pure physics and financial calculation, runs fully offline
- Default parameters must reproduce the business model analysis from briefs/06_business_model.md exactly
- Must be shareable via Streamlit Cloud with a single URL — no login, no setup for the viewer
- Build to demonstrable v1 (performance model + basic P&L) within 3 weeks
