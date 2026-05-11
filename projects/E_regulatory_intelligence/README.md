# Project E — Regulatory Intelligence Tool

## Purpose

A compliance assistant that helps a Canadian launch operator navigate the new regulatory framework, compare it to established regimes (FAA Part 450, UK Space Industry Act, Australian Space Act), generate compliance document sections, and identify gaps.

Demonstrates the claim: *the regulatory burden is a software problem — a team of 3 with this tool does what previously needed a team of 10 over 2 years.*

Unique secondary value: **this tool opens government doors.** A well-built regulatory intelligence tool is interesting to Transport Canada and CSA as they develop the new framework. It positions the founder as a thought leader in Canadian space policy, not just a rocket builder.

## What It Proves

- Deep regulatory domain knowledge — you've read everything
- The AI-leverage thesis applied to a non-obvious domain (regulation, not physics)
- Commercial sophistication: you understand the compliance cost that every competitor will face, and you've already solved it
- Regulatory moat: compliance capability built early is a barrier to entry for competitors

## Key Features

### v1 (Weeks 1–3) — Regulatory RAG Core
- [ ] Ingest and index: Canadian new framework, FAA Part 450, UK Space Industry Regulations 2021, Australian Space (Launches and Returns) Act 2018
- [ ] Query interface: ask any compliance question, get cited answer from the right jurisdiction
- [ ] Jurisdiction selector: Canada / USA / UK / Australia — compare how each handles a given requirement
- [ ] Gap identifier: given a user-described operation, identify which regulatory sections apply

### v2 (Weeks 4–6) — Compliance Document Generator
- [ ] Safety Management System (SMS) section generator: input company structure and operations description → generate draft SMS sections with regulatory citations
- [ ] Flight Safety Analysis checklist: for a given launch profile, generate the required analysis elements per Transport Canada / FAA Part 450
- [ ] Insurance requirements calculator: input vehicle class, payload value, launch site → output required third-party liability coverage with regulatory basis
- [ ] Environmental Assessment scoping questionnaire: input site location → generate preliminary scoping questions and required consultation triggers

### v3 (Weeks 7–10) — Canadian-Specific Intelligence
- [ ] Indigenous consultation mapper: input proposed launch site coordinates → identify which First Nations have treaty rights or traditional territory in the affected area (based on public treaty maps)
- [ ] Regulatory comparison matrix: side-by-side table of how each jurisdiction handles: operator licensing, site licensing, per-launch licensing, liability caps, insurance requirements, flight termination requirements
- [ ] Framework gap analysis: identify areas where Canada's new framework is silent vs. FAA/UK precedent — flags where policy uncertainty exists
- [ ] Export: compliance checklist PDF, gap analysis report

## Technical Architecture

```
src/
├── app.py                      # Streamlit entry point — tabbed interface
├── ingestion/
│   └── pipeline.py             # Shared with or adapted from Project C
├── retrieval/
│   ├── store.py                # Chroma collections: one per jurisdiction
│   └── search.py               # Cross-jurisdiction retrieval
├── generation/
│   ├── client.py               # Claude API wrapper with prompt caching
│   ├── prompts.py              # Regulatory-specific system prompts
│   └── document_gen.py         # Structured document section generation
├── compliance/
│   ├── checklist.py            # Compliance checklist builder
│   ├── insurance.py            # Insurance requirement calculator
│   ├── sms_generator.py        # Safety Management System section generator
│   └── indigenous_mapper.py    # First Nations territory lookup
└── data/
    ├── corpus/                 # Regulatory PDFs (gitignored)
    │   ├── canada/
    │   ├── usa/
    │   ├── uk/
    │   └── australia/
    └── geodata/                # Treaty territory shapefiles (public sources)
```

## Key Libraries

```
anthropic           # Claude API — generation with prompt caching
chromadb            # Vector store (separate collections per jurisdiction)
pymupdf             # PDF text extraction
rank_bm25           # Keyword search for regulatory cross-references
geopandas           # Indigenous territory mapping (v3)
shapely             # Geospatial operations
streamlit           # Web interface
reportlab           # PDF export for compliance documents
```

## Corpus — Regulatory Documents to Ingest

### Tier 1 — Core Framework Documents
| Document | Jurisdiction | Source |
|---|---|---|
| Canada Aeronautics Act amendments (new launch provisions) | Canada | TC.gc.ca |
| Transport Canada Commercial Space Launch Regulations (new) | Canada | TC.gc.ca / Canada Gazette |
| 14 CFR Part 450 — Launch and Reentry | USA | eCFR.gov (free) |
| 14 CFR Part 460 — Human Space Flight | USA | eCFR.gov |
| Space Industry Act 2018 | UK | legislation.gov.uk (free) |
| Space Industry Regulations 2021 | UK | legislation.gov.uk (free) |
| Space (Launches and Returns) Act 2018 | Australia | legislation.gov.au (free) |
| Space (Launches and Returns) (General) Rules 2019 | Australia | legislation.gov.au |

### Tier 2 — Guidance and Advisory Material
| Document | Source |
|---|---|
| FAA Part 450 preamble and rationale (Federal Register) | FederalRegister.gov |
| FAA Flight Safety Analysis Handbook | FAA.gov |
| FAA Reusable Launch Vehicle Risk Framework | FAA.gov |
| UK CAA Space Industry Guidance Material | CAA.co.uk |
| Canadian Environmental Assessment: Launch Facilities guidance | IAAC-AEIC.gc.ca |
| MTCR Guidelines (public version) | mtcr.info |

### Tier 3 — Supporting Reference
| Document | Source |
|---|---|
| Outer Space Treaty 1967 | UNOOSA |
| Liability Convention 1972 | UNOOSA |
| Registration Convention 1975 | UNOOSA |
| ICAO Circular 388 — Space weather | ICAO |
| Transport Canada Impact Assessment guidance | TC.gc.ca |

## System Prompt (Regulatory Mode)

```
You are a regulatory compliance specialist with expertise in commercial space launch 
licensing across Canada, the United States, the United Kingdom, and Australia.

You answer questions based ONLY on the provided regulatory documents.

Rules:
1. Every requirement you cite must include: [Jurisdiction | Document | Section/Part]
2. Distinguish between: SHALL (mandatory), SHOULD (recommended), and MAY (discretionary)
3. When jurisdictions differ on a requirement, present each position and the practical implication
4. Flag where the Canadian framework is silent on an issue that other jurisdictions address
5. Never give legal advice — present the regulatory text and its plain-language meaning; recommend consulting a space law specialist for legal interpretation
6. When discussing Indigenous consultation, be precise: duty to consult is a Crown duty 
   triggered by federal decisions — the operator's role is to facilitate, not substitute

Format: direct, specific, with section references. A startup founder reading this 
should be able to take the next compliance action.
```

## Key Demonstration Scenarios

### For Government Stakeholders (CSA, Transport Canada)
*"Compare how FAA Part 450 handles flight termination system reliability requirements vs. what the new Canadian framework specifies. Where are the gaps?"*

Expected output: side-by-side comparison, identification of specific sections where Canadian framework is silent, practical implications for an operator designing an FTS.

### For Investors
*"Walk me through everything a Canadian operator needs to do before their first launch. In what order, with what lead times?"*

Expected output: sequenced checklist with timelines, regulatory citations for each step, identification of longest-lead items.

### For Engineering Team
*"What does Part 450 require for a flight safety analysis for a vehicle launching to SSO from a site at 45°N with an eastward azimuth over the Atlantic?"*

Expected output: specific analysis requirements with citations, identification of required hazard areas, relevant FAA guidance documents.

## Indigenous Territory Mapper (v3)

Use public treaty and territorial data:
- **First Nations Treaty Map**: Natural Resources Canada (open data) — treaty boundaries
- **Indigenous Land Data**: First Nations Information Governance Centre data (where publicly available)
- **CROWN-Indigenous Relations**: Crown-Indigenous Relations and Northern Affairs Canada publishes consultation guides

```python
def get_consultation_requirements(site_lat, site_lon, launch_azimuth_deg, range_km=500):
    """
    Given a proposed launch site and downrange corridor, identify:
    - First Nations with treaty rights in the area
    - Type of consultation likely required (information sharing / consultation / accommodation)
    - Relevant federal trigger (Impact Assessment, TC license)
    Returns list of affected nations with contact information where public
    """
```

**Important note:** This tool helps identify who to consult — it does not replace the consultation itself, which must be conducted in person and in good faith.

## Compliance Checklist Generator — Sample Output Structure

```markdown
# Launch Operator Compliance Checklist
## Jurisdiction: Canada (Transport Canada Commercial Space Launch Regulations)
## Generated: 2026-04-26
## Operation type: Orbital launch, expendable vehicle, uncrewed

### Phase 1: Pre-Application (Start: Immediately)
- [ ] Apply for Controlled Goods Program registration [EIPA s.35; CGP Regulations]
  Lead time: 60-90 days
- [ ] Submit pre-application consultation request to Transport Canada
  Lead time: Variable; begin 18+ months before intended launch
- [ ] Commission legal review of export permit requirements for technology acquisition
  [Export and Import Permits Act]

### Phase 2: Operator License Application
- [ ] Demonstrate financial responsibility: [TC Regs s.XX] minimum $XXM
- [ ] Submit Safety Management System: [TC Regs s.XX]
  ...
```

## First LLM Session Prompt

> Build the regulatory RAG pipeline for a compliance intelligence tool.
> Start with `src/ingestion/pipeline.py` (adapt from Project C if available) and `src/app.py`.
>
> Requirements:
> - Ingest regulatory PDFs into separate Chroma collections by jurisdiction (canada, usa, uk, australia)
> - `search_regulation(query, jurisdictions=["all"], top_k=5)` → returns ranked chunks with {text, source, jurisdiction, section, page}
> - `compare_jurisdictions(query, jurisdictions)` → retrieves top results from each jurisdiction separately, returns dict keyed by jurisdiction
> - Streamlit app with:
>   - Sidebar: jurisdiction multi-select checkboxes, query mode selector (Q&A / Compare / Checklist)
>   - Main panel: question input, answer with citations, expandable source chunks
>   - Compare mode: side-by-side columns per jurisdiction
> - System prompt enforces citation format: [Jurisdiction | Document | Section]
> - Use Claude claude-sonnet-4-6 with prompt caching on system prompt
>
> Test with these queries and verify citations are correct:
> 1. "What insurance is required for a Canadian commercial launch operator?"
> 2. "What does FAA Part 450 require for flight termination system reliability?"
> 3. "Compare liability caps across Canada, USA, and UK"

## Success Criteria

A Transport Canada official uses it to look up a cross-reference and finds the answer faster than they would have using their own filing system. A space law firm expresses interest in licensing it. An investor says "this is actually a separate business."
