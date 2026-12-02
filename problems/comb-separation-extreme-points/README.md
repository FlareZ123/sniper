# Comb separation at extreme subtour points

**Status: complete affirmative NP-completeness candidate, independent reviews and external priority pending.**

Source: Finet–Drouin-Touchette, [Separating comb inequalities is NP-hard, arXiv:2610.09065v1](https://arxiv.org/abs/2610.09065), Section 4, p.24: does NP-hardness persist if the given vector is extreme in the subtour-elimination polytope?

[Proof](im-results/extreme-point-hardness-agent17.md) gives NP-completeness even at half-integral extreme points with maximum support degree four. A comb-free rooted eleven-vertex point is rigid and transmits two independent equality wires; replacing one bipartition of each variable gadget fixes every fractional edge. Majority-port rounding establishes tight-cut localization; local domino parity retains the 3-SAT reduction. The construction uses a linear number of vertices, with yes-witness teeth of sizes two or four.

[Exact replay](sims/rigid_comb_gadget_agent17.py) (Python standard library): exhaustive local cut, domino and port-table checks for the 11- and 7-vertex rooted gadgets, 2172 nontrivial cuts total; rank 17 on the rigid support. The analytic expansion and reduction arguments still require independent review. The exact question was found in indexed source text; full source PDF retrieval unavailable. No verified count change.
