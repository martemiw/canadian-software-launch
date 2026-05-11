# Engineering Knowledge System

## Problem

Launch vehicle development requires engineers to synthesize decades of institutional knowledge spread across thousands of NASA technical reports, AIAA papers, ESA documents, and historical failure analyses. A new engineer joining a propulsion team spends months just reaching baseline competency. A small founding team without that depth makes avoidable mistakes — rediscovering known failure modes, missing established design rules, or missing relevant precedents during design reviews. There is no tool that makes this body of knowledge queryable, cited, and immediately actionable.

## Goals

- Allow any engineer on the team to query 50+ years of launch vehicle engineering literature as if asking a senior colleague who has read everything
- Return grounded, cited answers traceable to specific pages of specific documents — not hallucinations
- Surface relevant failure modes proactively, even when not explicitly asked
- Compress the knowledge ramp for a new team member from months to days
- Provide the retrieval backbone shared with Projects B and E (propulsion literature and regulatory corpus)

## Success Criteria

- Every factual claim in a generated answer is traceable to a real source document and page number, verified by spot-checking 20 randomly selected responses
- A credible propulsion engineer asks the system a question they do not know the answer to and trusts the result enough to act on it without independent verification
- The five demonstration queries listed in the README return accurate, cited answers that a domain expert rates as correct
- Query response time (retrieval + generation) is under 15 seconds for any question
- Contradictions between source documents are flagged explicitly rather than silently resolved

## Scope

**In scope:**
- Document ingestion pipeline: PDF → text extraction → chunking → embedding → Chroma vector store
- Hybrid retrieval: semantic (vector) search + BM25 keyword search with MMR reranking
- Generation via Claude API with strict citation enforcement in the system prompt
- Streamlit chat interface with expandable source chunk display
- Corpus: NASA SP series, FAA Part 450, Transport Canada framework, AIAA open-access propulsion papers, historical failure reports
- Cross-jurisdiction regulatory retrieval (shared corpus with Project E)
- Prompt caching on system prompt and retrieved context to reduce API cost

**Out of scope:**
- Real-time ingestion of new documents during a session — corpus is batch-ingested
- Fine-tuning any language model — RAG only, no training
- Replacing physical test data or simulation results — this is literature synthesis, not physics computation
- Proprietary or export-controlled documents — corpus is public sources only
- Audio, video, or image content from source documents

## Constraints

- Claude API (Anthropic) for generation — implement prompt caching from day one to control costs
- Chroma for local vector store in development; architecture must allow migration to Pinecone for production
- All corpus documents must be publicly available and free — no paywalled sources in v1
- Python only; Streamlit for the interface
- Must run on a laptop without GPU — embeddings via API, not local model inference
- Build to demonstrable v1 (ingest + retrieval + basic chat UI) within 3 weeks
