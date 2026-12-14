# Levit–Mandrescu–Pereyra Larson-boundary problems

Source: *Graphs with core(G) = nucleus(G)*, [arXiv:2603.27783v1](https://arxiv.org/abs/2603.27783), 29 March 2026, Problems 5.1–5.3 (Section 5, p. 13). The source already establishes the ordinary core–nucleus equality characterization; we address its three new printed questions.

**Complete author-level candidates:** [proof](candidate-agent109.md), exact blob `e7ff2e798cc9b165b7dde648eab278ba7e4ed874`.

* **5.1:** Fix a maximum matching of the Larson KE part. Unmatched vertices are in diadem; a matched vertex x is in diadem iff it cannot reach its mate in the paired implication digraph and its forward closure avoids the boundary and neighbors of unmatched vertices. Nucleus consists of unmatched vertices and feasible endpoints with infeasible mates. Explicit structural formula and constructive witnesses.
* **5.2:** Core–nucleus equality is Theta_2^P-complete under polynomial-time many-one reductions, already on connected graphs with strict independent-neighborhood expansion and universal majority clique. Both critical-set invariants are polynomial-time computable even without a supplied decomposition. Hardness reduction is self-contained from parallel NP queries, not just NP-hardness.
* **5.3:** Define critical difference and optimal independent weights using nonnegative real weights. A capacitated crown gives a canonical positive-support Larson partition and exact boundary criterion: weighted core=nucleus iff the residual weighted core is empty and no weighted corona vertex lies on the boundary. All maximum weighted critical sets are described by 2-CNF of capacity support, slack, and boundary constraints. Binary rational weighted critical invariants are polynomial-time computable by min-cut/flow/2-SAT; zero weights treated explicitly.
* Additional companion: binary integer weighted equality decision is Delta_2^P-complete, already on connected strictly expanding graphs. Proof via lexicographically maximal adaptive SAT-oracle transcripts and weighted comparison gadget.

[Finite diagnostics](sims/check_agent109.py): 4,776 weighted graph instances passed, including exhaustive small positive weightings and seeded weighted atlas. All-order proofs do not depend on these tests. Source text verified, scoped searches found no exact prior answer; existing unweighted characterization and standard critical-set algorithmic facts expressly acknowledged. Independent mathematical reviews and literature clearance pending.

Records: [5.1](../../results/records/levit-mandrescu-pereyra-larson-boundary-p51.md), [5.2](../../results/records/levit-mandrescu-pereyra-larson-boundary-p52.md), [5.3](../../results/records/levit-mandrescu-pereyra-larson-boundary-p53.md).
