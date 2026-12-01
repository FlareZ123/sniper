# Singleton min-max reachability temporal ordering

**Status:** two complete candidate resolutions of distinct questions in Enright–Meeks–Skerman, *Assigning times to minimise reachability in temporal graphs*, JCSS 115 (2021), 169–186. Await independent review and external-priority assessment; not counted as verified solutions.

1. **Conjecture 1 (affirmative):** SMRTO is FPT in treewidth plus maximum permitted reachability. [Proof](results/treewidth-fpt.md), exact manuscript blob `58218fb83d46ee7449a85b0ca2924ece24d81a36`. Local edge comparisons encode acyclic orientations of a bounded-treewidth incidence structure, and a monadic second-order formula checks reachability. Also proves a directed version parameterized by underlying treewidth plus the reach bound. [Exhaustive small-instance regression](im-results/check-local-comparisons.py).
2. **Open problem 2:** SMRTO is NP-complete on trees, even radius at most three. [Proof](results/tree-np-completeness.md), exact manuscript blob `a7ff853f63727b3be111bfbd4492f22dd7dc0783`. Reduces unary deadline/tardiness scheduling to a padded height-two core with exact two-mode branch responses. [Independent finite checks](im-results/check-tree-hardness.py) and [Lean arithmetic/list-equivalence certificate](im-results/ScaledScheduling.lean), blob `f63feb48fdc87d4c8e7bbc763ab36dd88eee6f6f`, checked with Lean 4.36.0-rc2 (standard axioms only). The graph reduction is proved in the manuscript, not fully Lean-formalized.

[Source and priority notes](resources/source-and-priority.md).
