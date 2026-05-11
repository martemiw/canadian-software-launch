# Canadian Launch Corridor & Range Safety Simulator

## Problem

No tool exists that maps Canadian launch sites to accessible orbits with range safety analysis. Founders, investors, and policy makers evaluating Canadian commercial launch must rely on first-principles orbital mechanics or expensive consultant work to answer basic questions: which sites can reach which orbits, at what launch azimuth, over what population density, with what payload penalty. This gap makes informed site selection and regulatory pre-application work slow and expensive.

## Goals

- Given a Canadian launch site and target orbit, instantly show valid launch azimuths, achievable inclinations, and the ground track over a 3D globe
- Quantify population overflight risk along the launch corridor using real density data
- Show payload mass penalty for inclination changes from a given site latitude
- Enable side-by-side comparison of all candidate Canadian sites against benchmark ranges (Kodiak, Andøya)
- Produce a shareable, investor-ready web interface requiring no setup to run

## Success Criteria

- A Transport Canada or CSA official uses it during a meeting and asks to keep a copy
- An investor runs the Nova Scotia vs. Churchill comparison themselves and reaches the correct conclusion about SSO access without being told
- A credible astrodynamics engineer reviews the ground track and azimuth calculations and finds no errors
- The app loads and produces output in under 3 seconds for any input combination

## Scope

**In scope:**
- Launch site selector covering Nova Scotia, Churchill MB, Haida Gwaii BC, Kodiak AK, Andøya Norway
- Target orbit inputs: altitude, inclination, orbit type (LEO / SSO / Polar / Molniya)
- Launch azimuth computation with prograde/retrograde options
- Ground track visualization on interactive 3D globe (Plotly)
- Population overflight risk scoring using NASA SEDAC population density raster
- Payload fraction calculation using multi-stage rocket equation with gravity/drag loss model
- Delta-v penalty for inclination changes below site latitude
- Debris reentry zone estimation for spent stages

**Out of scope:**
- Full 6-DOF trajectory integration (handled by Project A v2+ or a dedicated GNC tool)
- Real-time launch window scheduling
- Vehicle design optimization (that is Project B and D)
- Legal or regulatory range safety certification — this is analysis, not a licensed safety system

## Constraints

- Python only; Streamlit for the web interface — must run with `streamlit run src/app.py`
- No paid data sources — population density from NASA SEDAC (free), terrain from SRTM (free)
- Physics must be correct to within 5% of high-fidelity tools — this will be reviewed by engineers
- Must run on a laptop without GPU — no heavy ML inference
- Build to demonstrable v1 within 3 weeks solo or with LLM assistance
