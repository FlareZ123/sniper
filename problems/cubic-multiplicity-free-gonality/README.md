# Cubic multiplicity-free gonality

**Original question.** Dean, Everett and Morrison, *Multiplicity-free gonality on graphs*, EJGTA 11(2) (2023), 357–380, Section 5.4, p. 376, ask whether a 3-regular graph can satisfy gon(G) < mfgon(G). [DOI](https://doi.org/10.5614/ejgta.2023.11.2.2).

**Candidate complete affirmative solution:** a simple connected 12-vertex cubic graph with gon=4 and mfgon=5. [Proof and explicit graph](im-results/counterexample-agent46.md), [independent exhaustive Python replay](im-results/exact_replay.py), [Lean kernel-checked finite certificates](im-results/CubicGap.lean).

All 364 degree-three effective divisors and 495 multiplicity-free degree-four divisors have certified failure; explicit degree-four and multiplicity-free degree-five positive-rank witnesses prove matching upper bounds. The unique degree-four positive-rank equivalence class consists of six divisors, none multiplicity-free. Original question and scoped novelty checked on 2026-11-30; PDF screenshot cache miss. Independent reviews A and B and coordinated novelty adjudication pending. Do not increment verified count until then. No claim for 3-connected cubic graphs.
