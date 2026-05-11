# Pre-Seed Demonstration Strategy

## What Pre-Seed Investors Are Actually Buying

At pre-seed, investors are not buying a rocket. They are buying **a founding thesis and the person behind it**. The demo needs to answer three questions:

1. **Does this person understand the problem deeply enough to solve it?** (domain credibility)
2. **Can they actually build the software-first approach they're describing?** (execution credibility)
3. **Is this insight unique to them, or could anyone build it?** (founder-market fit)

The best pre-seed demo is the one that is hardest to fake. A slide deck is easy to fake. A running system that produces non-obvious, technically correct output is not.

---

## Option A: Canadian Launch Corridor and Range Safety Simulator

**What it is:** A tool that takes a Canadian launch site (lat/lon), vehicle parameters (Isp, mass ratios, staging), and target orbit as inputs, and outputs: valid launch azimuths, achievable inclination bands, ground track over a 3D Earth, population overflight risk, and debris reentry zones. Covers all candidate Canadian sites and compares to Kodiak and Andøya.

**What it proves:**
- Genuine astrodynamics competence (6-DOF trajectory, orbital mechanics, range safety)
- Canadian-specific insight — this analysis doesn't exist anywhere else
- The "simulation before hardware" thesis made concrete and visual
- Directly useful for Transport Canada and CSA conversations — a policy artifact, not just a demo

**Who it's compelling to:**
- Government stakeholders (CSA, Transport Canada, DND) — they can actually use it
- Technical investors who understand astrodynamics
- Potential engineering hires who want to see the tools they'd be using

**What expertise it requires:** Astrodynamics, GNC, orbital mechanics, or strong physics/math background. Python + open-source orbital mechanics libraries (Poliastro, Skyfield, GMAT) make this achievable without custom physics code.

**Difficulty to fake:** High — a non-expert produces obviously wrong trajectories. Technically literate investors will probe the numbers.

**Rough build time (solo):** 6–10 weeks for a credible version.

---

## Option B: AI-Augmented Propulsion Design Explorer

**What it is:** A system that wraps CFD simulation (OpenFOAM or a surrogate model trained on published NASA/academic combustion data) with an ML optimization layer. Input: injector geometry parameters, mixture ratio, chamber pressure. Output: predicted combustion efficiency, stability risk score, thermal load, suggested design improvements. Demonstrates that a small team can explore injector design space in days that previously took months of expert time.

**What it proves:**
- The single most credible technical claim in the pitch — "AI compresses combustion design"
- Deep domain knowledge (you have to understand combustion to build a non-embarrassing version)
- The AI-leverage thesis is real, not marketing

**Who it's compelling to:**
- The CTO candidate you're trying to recruit — shows you speak their language
- Technical deep-tech investors (Lux Capital, Space Capital)
- Any propulsion engineer evaluating whether to join

**What expertise it requires:** Propulsion engineering knowledge is essential — without it, the output is unverifiable and the system will produce plausible-sounding nonsense. This is the highest-floor option.

**Difficulty to fake:** Very high — a propulsion engineer will stress-test it immediately. This is both the risk and the reward.

**Rough build time (solo):** 10–16 weeks for a credible v1; requires access to published validation data.

---

## Option C: LLM-Powered Engineering Knowledge System (Domain-Specific RAG)

**What it is:** A retrieval-augmented generation system built over a curated corpus — NASA Technical Reports Server, AIAA papers, ESA propulsion documentation, NRC reports, historical launch failure analyses — specialized for small launch vehicle development. Engineers query it like a senior colleague: *"What are the known failure modes of film-cooled combustion chambers in methane/LOX systems at chamber pressures below 100 bar?"* It cites sources, flags contradictions between papers, and surfaces relevant test data.

**What it proves:**
- The "LLM compresses the knowledge ramp from months to days" thesis, demonstrated
- Shows you understand where AI actually adds value in engineering (literature, not physics)
- Shows the AI/ML competency that distinguishes this from a traditional rocket startup
- Has immediate, tangible value — every engineer you show it to wants to use it

**Who it's compelling to:**
- AI/software investors who understand the RAG thesis
- Engineering recruits — it's a tool they'd actually use from Day 1
- Less technical investors who can experience the value directly by asking it questions

**What expertise it requires:** Strong software/ML engineering background; domain knowledge enough to curate the corpus and validate outputs. Does not require propulsion expertise to build, but requires it to evaluate quality.

**Difficulty to fake:** Medium — the architecture is increasingly well-known, but a domain-expert corpus with good retrieval quality is genuinely hard. Probe questions from an expert reveal quality immediately.

**Rough build time (solo):** 4–8 weeks for a working system; ongoing improvement thereafter.

**Important nuance:** Position this as an internal engineering tool, not as the product. The risk is investors see "you built a chatbot." Frame it as: *"This is how a team of 12 does the knowledge work of 60 — let me show you."*

---

## Option D: Vehicle Performance and Business Case Digital Twin

**What it is:** An interactive model that connects vehicle design parameters to mission performance to business economics in one coherent system. Change Isp by 5%: payload fraction updates, cost-per-kg updates, NPV of the business updates. Change launch site latitude: accessible inclinations update, addressable market updates. Built as a live, shareable web app — an investor can explore the trade space themselves.

**What it proves:**
- Systems thinking across engineering and business — rare combination
- The "design decisions connect to economics" thesis, made interactive
- Founder understands both the technical and commercial dimensions
- Shows the "digital twin before touching metal" claim, applied at vehicle level

**Who it's compelling to:**
- Business-oriented investors who want to stress-test assumptions
- Anyone who doesn't want to sit through a static spreadsheet
- Shows the founder can hold engineering and business simultaneously

**What expertise it requires:** Systems engineering, basic orbital mechanics, and financial modeling. Achievable with strong quantitative background even without propulsion depth. Python (Streamlit or Dash) or a JavaScript frontend makes this accessible.

**Difficulty to fake:** Medium — the physics must be correct, but the model structure is more important than any single equation. An investor who explores it and finds obviously wrong outputs is worse than not building it.

**Rough build time (solo):** 4–8 weeks for a credible version.

---

## Option E: AI-Assisted Regulatory Intelligence Tool

**What it is:** A system that ingests Canada's new launch regulatory framework, FAA Part 450, UK Space Industry Regulations, and Australian equivalents — then helps a launch operator navigate compliance: generate sections of a Safety Management System, identify gaps in a Flight Safety Analysis, compare Canadian requirements to FAA precedents, flag Indigenous consultation triggers by proposed launch site location.

**What it proves:**
- The regulatory burden compression claim (one of the genuinely unique advantages)
- Deep familiarity with the regulatory landscape — shows the founder has done their homework
- Could be genuinely useful to Transport Canada as they build out the framework
- Positions the founder as a thought leader in Canadian space policy — opens government doors

**Who it's compelling to:**
- Government stakeholders — this could seed the CSA/Transport Canada relationship
- Investors who value regulatory moat (compliance capability is a barrier to entry)
- Policy-oriented angels and advisors

**What expertise it requires:** Legal/regulatory literacy, software engineering. Does not require propulsion background. Strong fit for a founder with policy or legal background transitioning into deep tech.

**Difficulty to fake:** Low for investors, high for regulatory experts. The risk is it looks like a compliance chatbot without genuine insight.

**Rough build time (solo):** 3–6 weeks.

---

## The Combinations That Work

No single demo proves everything. The strongest pre-seed story combines:

### If the founder has engineering depth (propulsion, astrodynamics, or systems):

**Option A + Option C** — Range Safety Simulator (proves technical credibility) + Knowledge System (proves the AI thesis is real). A is the technical proof; C is the force-multiplier demonstration. Together they say: *"I can do the hard physics, and I've built the tool that means a team of 12 can do it at the speed of a team of 60."*

### If the founder has software/AI depth:

**Option C + Option D** — Knowledge System (proves AI execution) + Business Case Twin (proves commercial depth). Together they say: *"I've built the AI infrastructure the team will use, and I understand the economics well enough to model them dynamically."* This profile pairs best with a co-founder who has propulsion depth.

### If the founder has a systems engineering or policy background:

**Option D + Option E** — Business Case Twin (proves systems thinking) + Regulatory Tool (proves unique domain insight). Together they say: *"I understand the full system — technical, commercial, regulatory — and I've built tools that demonstrate that."* Strongest for opening government doors and early CSA/Transport Canada relationships.

---

## What Matters More Than the Demo

The demo is table stakes. What actually moves pre-seed investors is:

**Evidence you've recruited seriously.** If you have had a substantive conversation with even one credible propulsion engineer who said "I'm interested," that outweighs any demo. Investors are buying the team that will assemble — demonstrating you can attract that team is the pre-seed proof.

**A specific named customer signal.** A letter of interest from a Canadian satellite company (even informal) that says "if you could launch from Canada, we'd talk" is worth more than any simulation. MDA, Telesat, exactEarth, Wyvern — any of these. One conversation that produced a genuine expression of interest is a signal.

**A unique insight about the regulatory moment.** If you can walk into a meeting and say "I've read the new Transport Canada framework and here's what it says that no one has noticed yet" — that's founder-market fit that cannot be manufactured.

**The demo proves you're serious and competent. The conversations prove you're the right person for this specific moment.**

---

## Recommended Pre-Seed Build (12 Weeks, Solo or 2-Person)

1. **Weeks 1–4**: Canadian Launch Corridor Simulator (Option A) — orbital mechanics, Canadian site analysis, 3D visualization. This is the technical anchor.
2. **Weeks 5–8**: Engineering Knowledge System (Option C) — RAG over NASA TRS and AIAA corpus, specialized for small launch vehicle propulsion and GNC.
3. **Weeks 9–12**: Interactive Business Case Model (Option D) — connect vehicle parameters to mission economics, shareable web interface.

By week 12: three running systems that collectively demonstrate astrodynamics competence, AI execution, and commercial thinking. Each is independently demonstrable. Together they tell a coherent story about what a software-first launch company actually looks like before it touches hardware.

**Total cost:** AWS/GCP compute (~$200–500/month), LLM API costs (~$100–300/month for development), open-source tooling. This entire pre-seed program is buildable for under $10K in infrastructure.
