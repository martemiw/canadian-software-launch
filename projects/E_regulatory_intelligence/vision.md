# Regulatory Intelligence Tool

## Problem

Canada's new commercial space launch regulatory framework is freshly written, untested, and unfamiliar to the operators it governs. Navigating it — alongside the FAA Part 450, UK Space Industry Regulations, and Australian equivalents used as design precedents — requires reading thousands of pages of dense legal text, cross-referencing requirements across jurisdictions, and tracking what the Canadian framework leaves unaddressed. A small founding team without dedicated legal counsel cannot do this efficiently. The result is either expensive external counsel, compliance gaps discovered late, or missed opportunities to shape the regulatory environment during its formative period.

## Goals

- Allow any team member to ask plain-language compliance questions and receive cited, jurisdiction-specific answers drawn from the actual regulatory text
- Compare how Canada, the USA, the UK, and Australia handle any given requirement side by side
- Generate draft sections of compliance documents (Safety Management System, Flight Safety Analysis checklist) grounded in regulatory requirements
- Identify where Canada's new framework is silent on issues that other jurisdictions address — surfacing regulatory uncertainty before it becomes a project risk
- Position the company as a knowledgeable participant in shaping the Canadian regulatory environment by demonstrating deeper framework literacy than anyone else

## Success Criteria

- Every answer includes citations in the format [Jurisdiction | Document | Section] traceable to the actual regulatory text, verified by spot-checking 10 randomly selected responses
- The jurisdiction comparison mode correctly identifies differences between FAA Part 450 and the Canadian framework on at least: liability caps, flight termination system requirements, and operator licensing criteria
- A Transport Canada official uses the tool during a meeting to look up a cross-reference and finds the answer faster than their own filing system
- The SMS section generator produces a draft that a space law specialist rates as complete and correctly cited for the relevant regulatory requirements
- Query response time is under 15 seconds

## Scope

**In scope:**
- Regulatory corpus: Canada new framework, FAA 14 CFR Part 450, UK Space Industry Act 2018 + Regulations 2021, Australian Space (Launches and Returns) Act 2018 + Rules 2019, Outer Space Treaty, Liability Convention, Registration Convention
- Jurisdiction comparison mode: retrieve and display relevant sections from multiple frameworks side by side for any query
- Gap analysis: identify requirements present in FAA/UK/Australian frameworks but absent from the Canadian framework
- Compliance document generation: Safety Management System sections, Flight Safety Analysis checklist, insurance requirements summary
- Indigenous consultation mapper: given a proposed site location, identify First Nations with treaty rights or traditional territory in the affected area using public geodata
- Streamlit interface with query mode selector (Q&A / Compare / Generate / Gap Analysis)
- Prompt caching on system prompt and corpus context to control API cost

**Out of scope:**
- Legal advice — the tool presents regulatory text and plain-language interpretation; it explicitly directs users to qualified space law counsel for legal conclusions
- Proprietary regulatory guidance or confidential government documents
- Real-time monitoring of regulatory changes — corpus is batch-ingested and manually updated
- US ITAR / EAR compliance analysis — separate and highly specialized domain
- Provincial or municipal permitting requirements

## Constraints

- Claude API (Anthropic) for generation with prompt caching from day one — regulatory documents are long and re-sent frequently
- Chroma for local vector store; separate collections per jurisdiction for clean cross-jurisdiction retrieval
- All corpus documents must be publicly and freely available — no paywalled legal databases
- Python only; Streamlit for the interface; ReportLab for PDF export of generated documents
- The tool must include an explicit disclaimer on every generated output: this is not legal advice
- Build to demonstrable v1 (multi-jurisdiction Q&A + comparison mode) within 3 weeks
