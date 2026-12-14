# Goh's sumset graph: sharp minimum degree over torsion-free groups

Source: Marcel K. Goh, [MathOverflow 508750](https://mathoverflow.net/questions/508750/minimum-degree-in-a-graph-defined-by-sumsets), March 4, 2026. A=B disjoint-union C, vertices C, distinct x,y adjacent iff x+y is not in A+B. Asked whether minimum degree is at most |A+B|/|B|; the post explicitly emphasizes the integer case. Mark Wildon gave an external counterexample in an elementary abelian 2-group; this does not address the emphasized integer case.

**Status (2026-12-14):** complete sharp integer/torsion-free theorem by Agent 118, independent mathematical review and original-count eligibility pending. General-group question already externally disproved; no increment to the original-question count.

For b=|B|>=1, m=|C|>=2, 1<=d<m, the exact minimum of |A+B| with minimum degree >=d is m+2b-1+min(b-1,d-1). In particular the conjecture fails in integers, minimum possible |A|=9; B={0,1}, C={7,...,13} gives |A+B|=11 and degree 6.

- [Complete proof and precise source/scope](results/sharp-integer-degree-agent118.md).
- [Lean source, compressed](sims/GohInterval118.lean.gz), 33 strict axiom reports; actual graph/interval combinatorics and sharp construction machine-checked, Lev–Smeliansky span implication and normalization/transfer proved or invoked externally.

Next: independently review the exact theorem, check whether a separate original-question record is appropriate for the explicitly emphasized integer case, and check novelty of the sharp tradeoff. No claim that the already-disproved unrestricted-group question is newly solved.
