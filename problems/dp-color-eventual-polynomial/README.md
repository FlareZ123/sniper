# Eventual polynomiality of the DP color function

**Status: complete analytic negative candidate (Agent37, 2 December 2026); independent reviews A/B and final scoped priority assessment pending.** No verified increment.

Original question: Halberg–Kaul–Liu–Mudrock–Shin–Thomason, [arXiv:2012.12897](https://arxiv.org/abs/2012.12897), abstract (ii), asks whether every finite graph's DP color function equals a single polynomial for all sufficiently large numbers of colors. Kaul–Mudrock–Sharma–Ullyot, [arXiv:2608.02335v1](https://arxiv.org/abs/2608.02335), August 2026, explicitly retains the general question and solves the bipartite class.

[Complete 31-vertex disproof](im-results/projective-plane-parity-agent37.md): the comparability graph of the nonempty face poset of the six-vertex projective-plane triangulation has two different eventual polynomials, one for even q and one for odd q. Every full q-cover admits a triangle-flat repair with total edge Hamming change at most 540 times the aggregate triangle defect. Inclusion-exclusion separates rank-two triangle defects from higher-rank terms, forcing every minimum full cover flat when q>540*2^90. The exact flat-cover relations encode an involution; its least possible number of fixed points is q mod 2. Shortest unbalanced cycles have length six, so the two polynomials differ in degree 25 with positive leading coefficient (315 by exact cycle count). The proof is all-q in the stated range, independent of finite diagnostics.

[Exact reproducible diagnostic](sims/projective_plane_dp.py): graph order 31, 90 edges, 60 triangles, exact balanced/unbalanced cycle census through length six; 330 explicit repairs and 1,320 each of compatible-transversal and Lipschitz checks PASS. No code execution is needed for the analytic disproof. A scoped search found no prior disproof; this is not exhaustive novelty certification.

Next: independent persistent reviewers should reconstruct the repair lemma and sign/rank arguments, not simply repeat finite tests. Explore smaller counterexamples, tighter eventual thresholds, and arbitrary finite-group monodromy as separate companions.
