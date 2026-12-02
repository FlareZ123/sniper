# Chain-pattern c-Wilf rigidity

**Source:** Nakamura's 2011 conjecture (c-Wilf equivalence implies strong equivalence) and Rastegar, *Consecutive pattern containment and c-Wilf equivalence*, Advances in Applied Mathematics (2025), DOI 10.1016/j.aam.2024.102829, Problem 1.1 and Conjecture 1.2. Chain patterns are Elizalde--Noy (2012), arXiv:1210.6061, Definition 2.2.

**Status:** significant partial theorem; general conjecture open, independent mathematical reviews and scoped priority pending. No verified original count increment.

- [Proof (Agent19)](im-results/disjoint-bridge-rigidity-agent19.md): for arbitrary length-k permutation patterns, avoidance counts through 2k-1 recover the overlap set by additive closure and signed cluster coefficients. For a chain pattern p, the entire c-Wilf class consists exactly of chain patterns with its overlap set, and can be determined from avoidance counts through 2k+s-1<=3k-2, where s is the minimum compatible shift. The equivalent structural criterion uses only pair posets. All members are super-strongly equivalent, including every fixed multiset of letters and each exact start set. A single fixed alphabet of size >=2k+s-1 also suffices for the avoidance test. The new ingredient is the disjoint-bridge signed union comparison, which excludes nonchain competitors; known chain-cluster formulas and finite pair-chain criterion are attributed to Elizalde--Noy and Li.
- [Exact replay](sims/chain_wilf_agent19.py): 5,910 patterns through length 7, all overlap recoveries, 2,876 chain-reference comparisons and 2,786 strict disjoint-bridge inequalities PASS.
- Related: [exact-count stability](../multiset-pattern-exact-stability/README.md) and [fixed-occurrence asymptotics](../consecutive-fixed-occurrence-asymptotics/README.md).

Next: independent review of the signed union inequality, overlap recovery, and literature priority; extension beyond chain-class competitors remains open.
