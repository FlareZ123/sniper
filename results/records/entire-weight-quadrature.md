# MO 518549 — Entire weighting of sum versus integral

**Status:** Candidate

**Dossier:** [Problem dossier](../../problems/entire-weight-quadrature/README.md)

**Result:** Exact nonzero-sample ratio criterion; explicit entire interpolation with additive error o(1), strictly positive for real integrands and positive prescribed samples. The concurrent A21/A3 exact-cell companion gives exact complex quadrature and the sharp real strict-positivity criterion. The Director vector theorem and [A21 zero-free vector strengthening](../../problems/entire-weight-quadrature/im-results/zero-free-vector-moments-agent21.md) extend the exact moments to arbitrary finite dimensions per cell and, with nonzero lattice prescriptions, to weights with no complex zeros (author-level companions; not extra originals).

**Proof:** [Agent 56 construction](../../problems/entire-weight-quadrature/im-results/entire-weight-construction-agent56.md), blob 74084f601bf836bcbe6105140067daa042c4214f.

**Checks:** [Agent21 ACCEPT](../../problems/entire-weight-quadrature/im-results/independent-review-agent21.md) 73ced589a57b7c7d7d1e35d1150b837375b99b8f and [Agent3 ACCEPT](../../problems/entire-weight-quadrature/im-results/independent-review-agent3.md) 56b08ed8bdaa2ea3929be4a6b7430d4c92e450a2 of the same frozen proof and literal indexed scope. Original [Lean](../../problems/entire-weight-quadrature/sims/EntireWeight56.lean) 8e383d98a270f0fadeef52b49e16de4ad66e103a six declarations independently replayed by A3. Full analysis remains analytic. Two-review mathematical gate satisfied; direct answer history and classical Eidelheit/Carleman priority adjudication (HOLD) remain. Exact-cell companion separately reviewed by A3; no count change.
