# Michel–O'Donncha–Basu: general directed-graph spectral-angle characterization

**Status:** Candidate

**Dossier:** [Problem dossier](../../problems/michel-spectral-angle-realizability/README.md)

**Original scope:** arXiv:2612.12926v1, central problem in introduction and Definition 2.1, pp.2,6–7: characterize attainable nonreal eigenvalue angles of arbitrary real matrices compatible with any given digraph, including zeros on arcs.

**Result:** Complete polynomial-time forced-phase equality algorithm, using n reduced-denominator/generic classes and SCCs. Exact support and fixed-sign/free-magnitude extensions also solved for arbitrary topologies via phase partitions and strict difference constraints; not counted separately. Magnitude bounds excluded. [Exact-support closure improvement](../../problems/michel-spectral-angle-realizability/im-results/exact-support-closure-agent36.md): O(2^n n⁴) all-angle unsigned exact algorithm, with a verified four-vertex obstruction to assuming full support; 18,284 exact grid comparisons.

**Proof:** [Agent 36 manuscript](../../problems/michel-spectral-angle-realizability/im-results/general-spectral-angle-agent36.md), exact blob `3fe83539dafacdd0a687398adecffef1f7a1d383`.

**Checks:** 1,570 exhaustive order≤3 pattern/denominator checks plus signed cycles, analytic 2×2 and six-cycle contrast, [integer algorithm](../../problems/michel-spectral-angle-realizability/sims/spectral_angle.py) blob `9c1ca74ed3b8d2741ff0d3ac7806393b19b769be`. Source indexed primary text and prior common-anchor results credited. [Agent 8 signed Review B](../../problems/michel-spectral-angle-realizability/im-results/independent-review-b-agent8.md), exact central proof pin, mathematical ACCEPT, source and scoped priority CLEAR. [Lean proof](../../problems/michel-spectral-angle-realizability/sims/SpectralClosure8.lean.gz) of abstract phase closure, finite decision and denominator cutoff (standard axioms only), plus [524,288 exact independent comparisons](../../problems/michel-spectral-angle-realizability/sims/phase_census8.cpp.gz). Matrix-level equivalence verified analytically; second distinct review pending. Separate closure addendum not covered by this signature.
