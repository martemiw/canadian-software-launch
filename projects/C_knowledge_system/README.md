# Project C — Engineering Knowledge System

## Purpose

A retrieval-augmented generation (RAG) system built over a curated corpus of launch vehicle engineering literature. Engineers query it like a senior colleague who has read everything. It returns grounded, cited answers with source traceability — not hallucinations.

Demonstrates the claim: *an AI-augmented team of 12 compresses the knowledge ramp that previously required months and a team of 60.*

## What It Proves

- The AI leverage thesis is real and concrete — show it live by asking it a hard propulsion question
- You understand where LLMs actually add value (literature synthesis) vs. where they don't (physics simulation)
- Every engineer shown this wants to use it immediately — it's a recruiting tool as much as an investor demo
- Shared infrastructure: the same corpus and retrieval layer powers the literature component of Project B

## Key Features

### v1 (Weeks 1–3) — Core RAG Pipeline
- [ ] Document ingestion pipeline: PDF → text extraction → chunking → embedding → vector store
- [ ] Embedding model: `text-embedding-3-large` (OpenAI) or `voyage-large-2` (Voyage AI) — evaluate both
- [ ] Vector store: Chroma (local, no infra) for development; migrate to Pinecone for production
- [ ] Retrieval: top-k semantic search with MMR (Maximum Marginal Relevance) reranking to reduce redundancy
- [ ] Generation: Claude claude-sonnet-4-6 with retrieved context, strict citation requirement in system prompt
- [ ] Basic Streamlit chat interface: question → retrieved chunks (shown) → generated answer with citations

### v2 (Weeks 4–6) — Corpus Quality and Metadata
- [ ] Document metadata: source, year, authors, document type (test report / design guide / failure analysis)
- [ ] Hybrid search: combine semantic (vector) + keyword (BM25) retrieval — better for specific technical terms
- [ ] Cross-reference detection: when two sources contradict each other, surface both and flag the conflict
- [ ] Failure mode index: tag documents with failure modes (combustion instability, turbopump cavitation, seal failure, etc.) for targeted retrieval
- [ ] Query expansion: Claude rewrites ambiguous queries into multiple precise retrieval queries

### v3 (Weeks 7–10) — Specialized Interfaces
- [ ] Design review mode: paste a design parameter set → system retrieves relevant precedents and known failure modes
- [ ] Failure analysis mode: describe a test anomaly → system retrieves similar historical cases and diagnoses
- [ ] Regulatory gap analysis mode: paste a document section → system identifies missing requirements vs. FAA Part 450 / Transport Canada standards
- [ ] Source traceability: every claim linkable to a specific page of a specific document

## Technical Architecture

```
src/
├── app.py                      # Streamlit entry point — chat interface
├── ingestion/
│   ├── pipeline.py             # Orchestrates: load → extract → chunk → embed → store
│   ├── extractors.py           # PDF text extraction (pymupdf), metadata parsing
│   ├── chunker.py              # Semantic chunking with overlap, respects section boundaries
│   └── embedder.py             # Embedding API wrapper with batching and retry
├── retrieval/
│   ├── store.py                # Chroma vector store wrapper
│   ├── search.py               # Hybrid search: semantic + BM25, MMR reranking
│   └── reranker.py             # Cross-encoder reranking (optional, cohere or local)
├── generation/
│   ├── client.py               # Anthropic Claude API wrapper with prompt caching
│   ├── prompts.py              # System prompts by query mode
│   └── citations.py            # Citation extraction and formatting
└── data/
    ├── corpus/                 # Raw PDFs (gitignored — too large)
    ├── processed/              # Extracted text and metadata (JSON)
    └── chroma_db/              # Vector store (gitignored)
```

## Key Libraries

```
anthropic           # Claude API — generation with prompt caching
chromadb            # Local vector store
pymupdf             # PDF text extraction (fitz)
rank_bm25           # BM25 keyword search
sentence-transformers  # Local embedding option (fallback)
tiktoken            # Token counting for chunk sizing
streamlit           # Chat interface
python-dotenv
```

## Corpus — What to Ingest

Priority order. All sources are free and publicly available.

### Tier 1 — Ingest First (highest signal density)
| Source | Content | Access |
|---|---|---|
| NASA SP-8120 | Liquid rocket injector design guide | NASA TRS (free PDF) |
| NASA SP-8107 | Turbopump systems for liquid rocket engines | NASA TRS (free PDF) |
| NASA SP-8087 | Liquid rocket engine fluid-cooled combustion chambers | NASA TRS (free PDF) |
| NASA SP-194 | Combustion stability | NASA TRS (free PDF) |
| NASA SP-8040 | Liquid rocket combustion instability | NASA TRS (free PDF) |
| NASA SP-125 | Design of liquid propellant rocket engines (Huzel & Huang) | NASA TRS (free PDF) |
| FAA Part 450 | Commercial space transportation regulations | FAA.gov (free) |
| Transport Canada new framework | Canadian launch regulations | TC.gc.ca (free) |

### Tier 2 — Add in v2
| Source | Content | Access |
|---|---|---|
| NASA TRS — search "methane LOX" | Modern methane propulsion papers | NASA TRS API |
| AIAA open-access papers | Recent propulsion research | AIAA (select open access) |
| ESA ESTEC technical reports | European propulsion standards | ESA (free) |
| RPA software documentation | Propulsion analysis reference | Free |
| Historical failure reports (Titan, Atlas, Thor) | Failure mode library | NASA TRS |

### Tier 3 — Add before seed demo
| Source | Content |
|---|---|
| UK Space Industry Regulations 2021 | Regulatory comparison |
| Australian Space (Launches and Returns) Act 2018 | Regulatory comparison |
| Rocket Lab Electron technical papers | Modern small launch reference |
| Firefly Alpha documentation (public) | Modern small launch reference |

## Ingestion Script

```python
# Quick start: ingest NASA SP series
python src/ingestion/pipeline.py --source data/corpus/nasa_sp/ --collection propulsion
python src/ingestion/pipeline.py --source data/corpus/regulatory/ --collection regulatory
```

## Prompt Caching Strategy

The corpus context is large and expensive to re-send. Use Anthropic prompt caching:
- Cache the system prompt + retrieved context block (changes per query but is reused within a session)
- Cache the base system prompt (static — save on every call)
- Expected cache hit rate: ~60–70% in active use sessions
- Estimated cost reduction: 80–90% vs. uncached at same quality

```python
# In generation/client.py — always use cache_control on system prompt
messages = [{"role": "user", "content": [
    {"type": "text", "text": system_prompt, "cache_control": {"type": "ephemeral"}},
    {"type": "text", "text": retrieved_context, "cache_control": {"type": "ephemeral"}},
    {"type": "text", "text": user_query}
]}]
```

## System Prompt (Core)

```
You are a senior launch vehicle engineer with deep knowledge of liquid rocket propulsion, 
structural systems, GNC, and regulatory compliance. You answer questions based ONLY on 
the provided source documents. 

Rules:
1. Every factual claim must be followed by [Source: <document name>, p.<page>]
2. If sources contradict each other, present both positions and flag the conflict explicitly
3. If the answer is not in the provided sources, say so — do not hallucinate
4. Prefer specific numbers, test results, and design rules over general statements
5. If a question involves a known failure mode, always mention it even if not asked

Format answers as a senior engineer would brief a junior colleague — direct, specific, 
with enough context to act on the information.
```

## Demonstration Queries (For Investor/Recruit Sessions)

These are hard enough that a naive LLM fails but the RAG system should handle:

1. *"What injection pressure drop ratio is required to avoid combustion instability in methane/LOX coaxial swirl injectors, and what's the evidence base for this number?"*
2. *"What are the three most common failure modes of turbopump seals in LOX service and what design features mitigate each?"*
3. *"Compare the combustion stability approaches used in the F-1 engine vs. modern pintle injector designs — what did each solve and what tradeoffs did each accept?"*
4. *"What does FAA Part 450 require for flight termination system reliability, and how does the new Canadian framework compare?"*
5. *"What wall heat flux should I design for in a regeneratively cooled methane/LOX chamber at 80 bar chamber pressure?"*

## First LLM Session Prompt

> Build the document ingestion pipeline for a RAG system over aerospace engineering literature.
> Start with `src/ingestion/pipeline.py` and `src/ingestion/extractors.py`.
>
> Requirements:
> - `extract_pdf(path)` → returns list of dicts: {text, page_number, source_file, section_title (if detectable)}
> - `chunk_document(pages, chunk_size=800, overlap=100)` → returns list of chunks preserving page metadata
> - `embed_chunks(chunks, model="text-embedding-3-large")` → returns chunks with embedding vectors, handles rate limiting with exponential backoff
> - `store_chunks(chunks, collection_name)` → upserts into Chroma with full metadata
> - CLI interface: `python pipeline.py --source <dir_or_file> --collection <name>`
> - Progress bar for large ingestion jobs
> - Idempotent: skip already-ingested documents (check by file hash)
>
> Use `pymupdf` for PDF extraction, `chromadb` for vector store, `openai` for embeddings.
> Write tests for chunking logic (verify overlap, verify metadata preservation).

## Success Criteria

A propulsion engineer asks it a question they don't know the answer to and trusts the result enough to act on it. An investor asks "can this be used for other engineering domains?" (yes — and that's a bigger business conversation).
