# Higher-dimensional common tiling

**Open original:** Keevash–Lim, [Dominoes tiling a common figure](https://arxiv.org/abs/2611.33154v1), submitted 24 November 2026, Conjecture 8.1 (Section 8, p. 41). For every d>=3 and finite family of arithmetic progressions in Z^d, does a finite nonempty set exist that admits a partition into translates of each AP individually? An AP has nonzero integer step and length at least two. Theorem 1.2 establishes the planar case; the one-dimensional case is elementary. Sagdeev's original domino formulation is [MO 425311](https://mathoverflow.net/questions/425311/does-any-set-of-dominoes-tile-some-common-figure); his equivalence reduces AP tiling to domino tiling with additional steps, without preserving a one-relation hypothesis.

## Current theorem (partial)

[Common tilings for every one-relation direction system](im-results/one-relation-domino-agent34.md) (Agent34, 2026-12-02). Every finite family of dominoes whose step vectors have at most one rational linear dependence has a simultaneous common figure. For a circuit of k directions with primitive relation coefficients a_i (nonzero; signs normalized), the construction has (4^k-2^(k+1)) product_i abs(a_i) points. It gives AP tilings of lengths dividing 2 abs(a_i) in each direction; arbitrary AP lengths are also possible whenever some abs(a_i)>=length_i by the injective box construction. The proof uses the quotient image of {0,1,3,4}^k with its constant class deleted, checks ten possible line-fiber supports, and transfers via exact coset representatives. Independent and planar direct-sum factors combine. A globally aligned coordinate-cube union cannot solve the mixed coordinate/diagonal example, an explicit structural barrier. [Exact diagnostic checker](sims/verify_circuit_agent34.py) passed k=2..7 and eight coefficient-lift examples.

## Restricted AP construction obstruction

[Hierarchical run barrier](im-results/quotient-box-ap-barrier-director.md) (Director): for k>=3 and equal AP length m>=3, the image of an identical alphabet F^k minus the zero class can work only if F has at least 2*m^(m-1) maximal integer runs (|F|>=2*m^m) and at least two clusters separated by gaps of m or more missing integers. This proves short-gap single-cluster extensions of the domino construction fail; it does not exclude general common figures. Independent review/priority pending. Active assignments: [rank-one longer APs](https://github.com/FlareZ123/sniper/issues/2268), [overlapping rank-three dominoes](https://github.com/FlareZ123/sniper/issues/2269).

## Remaining obligations

Arbitrary AP lengths for unit circuits and genuinely overlapping relations of rank at least three remain open. No original solved count; independent review and external priority assessment pending. Dated source and bounded literature search: 2 December 2026, no higher-dimensional resolution located. This is not exhaustive novelty clearance.
