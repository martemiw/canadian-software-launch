# Project A — Canadian Launch Corridor & Range Safety Simulator

## Purpose

An interactive tool that answers the foundational question for any Canadian launch program: **from which Canadian sites can you reach which orbits, and is it safe to do so?**

Takes a launch site, vehicle parameters, and target orbit as inputs. Outputs valid launch azimuths, achievable inclinations, 3D ground track, population overflight risk, and debris reentry zones. Covers all candidate Canadian sites and benchmarks against Kodiak and Andøya.

## What It Proves

- Genuine astrodynamics competence — wrong physics are immediately visible to any expert
- The "simulation before hardware" thesis, made concrete and visual
- Canadian-specific insight that no existing tool provides
- Directly useful in Transport Canada and CSA conversations — a policy artifact, not just a demo

## Key Features

### v1 (Weeks 1–3)
- [ ] Launch site selector: Nova Scotia (~45°N), Churchill MB (~58°N), Haida Gwaii (~54°N), Kodiak (~57°N), Andøya (~69°N)
- [ ] Target orbit input: altitude (km), inclination (°), orbit type (LEO / SSO / Polar / HEO)
- [ ] Compute valid launch azimuth range for given site and inclination
- [ ] Compute and display ground track on interactive globe (Plotly)
- [ ] Compute delta-v penalty for inclination change if target inclination < site latitude

### v2 (Weeks 4–6)
- [ ] Vehicle parameter inputs: Isp (s), mass ratio, staging configuration
- [ ] Payload mass to orbit calculation (rocket equation integration with gravity/drag loss model)
- [ ] Range safety analysis: generate ground track footprint, overlay Canadian population density raster
- [ ] Overflight risk scoring: classify trajectory segments by population density
- [ ] Debris reentry zone estimation for spent stages

### v3 (Weeks 7–10)
- [ ] Launch window analysis: RAAN targeting for SSO ground track repeat
- [ ] Multi-site comparison view: side-by-side azimuth constraints and payload performance
- [ ] Export: PNG of trajectory, JSON of computed parameters, summary PDF
- [ ] Embed in Streamlit with clean investor-facing UI

## Technical Architecture

```
src/
├── app.py                  # Streamlit entry point
├── orbital/
│   ├── trajectory.py       # 6-DOF trajectory integration, gravity turn model
│   ├── range_safety.py     # Azimuth computation, ground track, footprint
│   ├── performance.py      # Rocket equation, delta-v budget, payload fraction
│   └── windows.py          # Launch window / RAAN analysis
├── data/
│   ├── sites.py            # Launch site coordinates and metadata
│   └── population.py       # Population density raster loader
└── viz/
    ├── globe.py            # Plotly 3D Earth visualization
    └── charts.py           # Performance trade charts
```

## Key Libraries

```
poliastro       # Orbital mechanics (Python-native, well-documented)
astropy         # Time systems, coordinate frames
plotly          # 3D globe visualization, interactive charts
numpy / scipy   # Numerical integration, optimization
rasterio        # Population density raster data (GeoTIFF)
streamlit       # Web interface
```

## Data Sources

- **Population density**: NASA SEDAC GPWv4 (free, global 1km grid) — https://sedac.ciesin.columbia.edu/data/collection/gpw-v4
- **Launch site coordinates**: hard-coded from public sources (ICAO, Wikipedia, agency publications)
- **Atmospheric model**: NRLMSISE-00 via `nrlmsise00` Python package for drag loss estimation
- **Terrain**: SRTM 90m DEM via `elevation` Python package (optional, for site-specific analysis)

## Physics Reference

**Launch azimuth for target inclination i from latitude φ:**
```
cos(i) = cos(φ) × sin(Az)
Az = arcsin(cos(i) / cos(φ))    [prograde]
Az = 180° - arcsin(cos(i) / cos(φ))   [retrograde, for SSO]
```
Note: inclination i must be ≥ latitude φ for a direct launch.

**SSO inclination for altitude h:**
```
i_SSO ≈ 90° + arcsin(−(3/2) × (R_E / (R_E + h))^(7/2) × J2 × (T_sun / T_orbit))
```
Approximately 97–98° for 400–600 km altitude.

**Gravity and drag loss estimates (rough):**
- Gravity loss: ~1,200–1,500 m/s for a well-optimized gravity turn
- Drag loss: ~100–200 m/s for a small vehicle at SSO altitude
- Total delta-v to SSO ~500 km: ~9,300–9,500 m/s

## Launch Sites Reference Data

| Site | Lat | Lon | Min Inclination | Notes |
|---|---|---|---|---|
| Canso, Nova Scotia | 45.3°N | 61.0°W | 45.3° | Atlantic downrange E |
| Churchill, Manitoba | 58.7°N | 94.2°W | 58.7° | Hudson Bay N |
| Haida Gwaii, BC | 53.5°N | 132.5°W | 53.5° | Pacific downrange NW (retrograde) |
| Kodiak, Alaska | 57.4°N | 152.3°W | 57.4° | Pacific downrange S, polar N |
| Andøya, Norway | 69.3°N | 16.1°E | 69.3° | Arctic downrange N/S |

## First LLM Session Prompt

> Build the core trajectory and range safety module for a Canadian launch site analysis tool. 
> Start with `src/orbital/trajectory.py` and `src/orbital/range_safety.py`.
> 
> Requirements:
> - Function `compute_azimuth(site_lat, target_inclination)` → returns valid prograde and retrograde azimuths, raises ValueError if inclination < site latitude
> - Function `compute_ground_track(site_lat, site_lon, azimuth, altitude_km, duration_minutes)` → returns list of (lat, lon) points at 10-second intervals
> - Function `compute_payload_fraction(isp_s, mass_ratio, delta_v_ms)` → returns payload fraction using Tsiolkovsky equation
> - Use `poliastro` and `astropy` for coordinate transforms
> - Write pytest tests for each function covering edge cases (polar launch, SSO retrograde, launch exactly at latitude limit)
> 
> Use SI units internally. No Streamlit yet — pure Python with tests.

## Success Criteria

A session with a Transport Canada official or CSA engineer where they ask to keep a copy of the tool. An investor who explores the Canadian vs. Kodiak comparison and says "I didn't know that."
