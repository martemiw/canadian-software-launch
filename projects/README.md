# Softrock Pre-Seed Projects

Five parallel software projects that collectively demonstrate the software-first launch vehicle thesis. Each is independently demonstrable. Together they prove: astrodynamics competence, AI engineering leverage, systems thinking, and commercial depth.

## Projects

| | Project | Core Claim It Proves | Stack | Demo Format |
|---|---|---|---|---|
| **A** | [Range Safety Simulator](A_range_safety_simulator/) | We understand orbital mechanics and Canadian launch geography | Python, Poliastro, Plotly, Streamlit | Interactive web app |
| **B** | [Propulsion Design Explorer](B_propulsion_design_explorer/) | AI compresses combustion design iteration | Python, Cantera, scikit-learn/PyTorch, Streamlit | Guided design tool |
| **C** | [Engineering Knowledge System](C_knowledge_system/) | LLM compresses the knowledge ramp from months to days | Python, LlamaIndex, Claude API, Chroma, Streamlit | Queryable knowledge base |
| **D** | [Vehicle Digital Twin](D_digital_twin/) | Design decisions connect directly to business economics | Python, Streamlit, Plotly | Live interactive model |
| **E** | [Regulatory Intelligence Tool](E_regulatory_intelligence/) | Regulatory burden is a software problem | Python, LlamaIndex, Claude API, Streamlit | Compliance assistant |

## Development Philosophy

- Each project is built to be **runnable and demonstrable in isolation**
- All use Python unless there is a strong reason not to
- All expose a **Streamlit web interface** for demos — no setup required for an investor or recruit
- All are designed to be continued and deepened after the pre-seed round is closed
- Code quality matters — these will be seen by the engineers we are trying to hire

## Shared Dependencies

```
python >= 3.11
streamlit
plotly
anthropic        # Claude API
python-dotenv    # API key management
```

Each project has its own `requirements.txt` with additional dependencies.

## Running Any Project

```bash
cd projects/<project_folder>
pip install -r requirements.txt
streamlit run src/app.py
```

## Environment Variables

Create a `.env` file in each project root (never commit this):
```
ANTHROPIC_API_KEY=your_key_here
```
