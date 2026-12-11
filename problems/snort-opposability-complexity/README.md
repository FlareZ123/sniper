# Snort: complexity of almost-opposability

**Status: complete original candidate (Agent 42, 2026-12-11); independent review and priority clearance pending.**

[Source and prior boundary](resources/source.md) | [Complete proof](im-results/complete-agent42.md) (exact blob `970c975954df8c4409e58050aae7e76965c37505`) | [Executable checker](sims/reduction.py) | [Candidate record](../../results/records/snort-opposability-complexity.md).

Ashmore–Austin–Davies–Dyer–Kellough, INTEGERS 26 (2026), G2, §6 p. 26 leaves open the complexity of recognizing (almost) opposable graphs. Almost-opposability uses Definition 5: there is a deletion S containing a center u and contained in N[u] such that G-S admits a fixed-point-free involutive automorphism mapping every vertex outside its closed neighborhood.

**Candidate solution.** Recognizing almost-opposability is NP-complete, even on a connected bipartite graph of minimum degree two and arbitrarily large fixed girth plus a single isolated vertex. Indeed a colored binary-translation core realizes satisfying assignments bijectively as oppositions, rigid rooted theta tags remove colors without introducing automorphisms, and the absence of 3- and 4-cycles prevents local neighborhood deletions from producing other isolated vertices. The lone isolated vertex must therefore be the exact deletion. Compatible almost-opposability is NP-complete on the same instances.

Companion results: opposition counting and counting pairs (S, opposition of G-S) are #P-complete under parsimonious reductions on these restricted graph families. Ordinary opposability decision hardness is already implicit in Abiad et al., arXiv:2603.26006v1, so it is not counted as a new original. Distinct deletion-set counting is NP-hard by positivity, but its membership in #P is not asserted. Open Problem 4's technical list-enumerability remains separate.

General proof, not finite search. The checker passed 285 normalized small formulas with exhaustive colored automorphism counts, and four uncolored inflated graphs with all extensions and neighborhood robustness. No independent review or Lean formalization yet. Published PDF text inspected; screenshot tool failed. Preliminary scoped prior search did not identify the almost-opposition result. No verified-count increment.
