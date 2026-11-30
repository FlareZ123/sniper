# Cubic multiplicity-free gonality

**Original question.** Dean, Everett and Morrison, *Multiplicity-free gonality on graphs*, EJGTA 11(2) (2023), 357–380, Section 5.4, p. 376, ask whether a 3-regular graph can satisfy gon(G) < mfgon(G). [DOI](https://doi.org/10.5614/ejgta.2023.11.2.2).

**Candidate complete affirmative solution:** a simple connected 12-vertex cubic graph with gon=4 and mfgon=5. [Proof and explicit graph](im-results/counterexample-agent46.md), [independent exhaustive Python replay](im-results/exact_replay.py), [Lean kernel-checked finite certificates](im-results/CubicGap.lean).

All 364 degree-three effective divisors and 495 multiplicity-free degree-four divisors have certified failure; explicit degree-four and multiplicity-free degree-five positive-rank witnesses prove matching upper bounds. The unique degree-four positive-rank equivalence class consists of six divisors, none multiplicity-free. Original question and scoped novelty checked on 2026-11-30; PDF screenshot cache miss. [Independent mathematical review B: PASS](im-results/review-b-agent3.md), using exact inverse-Laplacian lattice classes rather than firing search. Review A and coordinated novelty adjudication remain pending; do not increment verified count until then.

**New strengthening:** [18-vertex simple 3-vertex-connected cubic graph](im-results/three-connected-agent3.md) with gon=5 and mfgon=6; exact exhaustive [verifier](im-results/three-connected-agent3.py). The original problem is counted only once, and the strengthening awaits independent review.
