# Person 4 Script — Bridge Between Theory and Practice (Slides 15–21)

## Slide 15 — Infrastructure vs. Service Layers
- **Infrastructure layer (Adapters, Resource Manager)** guarantees connectivity, protocol handling, and runtime control across heterogeneous systems.
- **Service layer (Parser, Discovery)** transforms raw descriptions into semantic knowledge, then discovers services by capability—not by endpoint string matching.
- The separation is strategic: infrastructure handles *delivery mechanics*, while service logic handles *meaning*, which is why semantic platforms scale better than syntactic integrations.

## Slide 16 — Walking Through the 5-Step Lifecycle
- Step 1–2: A user goal is captured, then parsed into formal semantic structures that machines can reason over.
- Step 3–4: Discovery identifies capability-compatible candidates, and mediation resolves vocabulary/schema mismatch between requester and provider.
- Step 5: Execution invokes the selected service, proving the pipeline can move from intent to action with minimal hardcoded glue.

## Slide 18 — WSMT (IDE) vs. WSMX Reference Implementation (SEE)
- **WSMT** is the design-time workbench: engineers model ontologies, goals, and mediators with semantic precision.
- **WSMX RI (SEE)** is the run-time engine: it executes discovery, mediation, and invocation in live service environments.
- Together they form a model-to-execution lifecycle, where semantic intent authored in WSMT is operationalized by WSMX RI.

## Slide 19 — WSML Editor vs. WSMT
- **WSML Editor** is optimized for focused authoring of WSML axioms, concepts, and rules.
- **WSMT** provides broader lifecycle support, combining modeling, project context, and integration of multiple semantic artifacts.
- In practice: WSML Editor maximizes authoring speed; WSMT maximizes end-to-end semantic engineering productivity.

## Slide 20 — WSMT vs. WSMX RI vs. WSML Editor (Practical Comparison)
- **WSMT = semantic design studio**, **WSMX RI = semantic execution engine**, **WSML Editor = semantic language specialist tool**.
- This toolchain outperforms syntactic-only stacks because semantics enable automatic discovery, dynamic mediation, and adaptive substitution.
- The net benefit is enterprise-grade interoperability with lower integration brittleness and less manual API glue code.
