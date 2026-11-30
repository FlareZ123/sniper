# Isolation versus packing in maximal outerplanar graphs

**Status: candidate complete affirmative solution; two independent reviews and priority pending.**

Source: Geoffrey Boyer, Wayne Goddard, Michael A. Henning, [On the Relationships between Domination, Isolation, and Packing](https://arxiv.org/abs/2606.18172v1), 16 June 2026, Section 7. Asks whether iota(G)<=rho(G) for every maximal outerplanar graph G; the same paper shows that a common packing-isolating set need not exist.

[Proof](im-results/finite-induction-agent4.md) establishes the inequality for every polygon triangulation through a 28-profile witness-table induction on its rooted triangle decomposition. Isolation witness costs are upper bounds, packing witness costs lower bounds, with common shift. Boundary label/distance recurrences compose the witnesses; finite closure under all 784 ordered merges and terminal inequality are checked by a [compact exact integer certificate](sims/check-certificate.py). The proof does not depend on bounded graph enumeration or on search/pruning completeness. Local checker passed. Scoped source/priority search November 30 found no matching resolution, but comprehensive independent review remains required. No original verified-count increment yet.
