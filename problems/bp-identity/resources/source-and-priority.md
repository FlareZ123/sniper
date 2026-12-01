# Source and scoped priority

Kévin Perrot, Sylvain Sené, Léah Tapin, *Foundations of block-parallel automata networks*, Theoretical Computer Science 1058 (December 2025), 115572, DOI [10.1016/j.tcs.2025.115572](https://doi.org/10.1016/j.tcs.2025.115572), [arXiv:2503.04591v2 HTML](https://arxiv.org/html/2503.04591v2).

Section 4.2 defines BP-Identity as asking whether the full step map fixes all configurations; Open Problem 8 asks for its completeness class between coNP-hardness and PSPACE. Theorem 9 adds ModP-hardness. The subsequent discussion explicitly identifies the difficulty of isolating the initial configuration and later testing the result when arbitrary auxiliary states are allowed. The same problem appeared as Open Problem 11 in *Complexity of Boolean Automata Networks Under Block-Parallel Update Modes*, SAND 2024, LIPIcs 292, 19:1–19:19, DOI [10.4230/LIPIcs.SAND.2024.19](https://doi.org/10.4230/LIPIcs.SAND.2024.19).

Accessed the arXiv v2 HTML and journal metadata on 2026-12-01. Scoped searches for BP-Identity plus PSPACE-complete/PSPACE-hard, block-parallel identity PSPACE, and recent solutions surfaced the original open question and its existing lower bounds, not a later solution. This is not exhaustive novelty clearance. The repository portfolio had no entry for the problem at the time of registration.

The new manuscript does not rely on external reversible-machine completeness theorems: it directly constructs a polynomial-space recursive reversible TQBF evaluator with polynomial-time gate indexing and uses classical TQBF PSPACE-completeness.
