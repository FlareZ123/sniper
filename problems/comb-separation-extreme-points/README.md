# Comb separation at extreme subtour points

**Status: complete affirmative NP-completeness candidate, independent reviews and external priority pending.**

Source: Finet–Drouin-Touchette, [Separating comb inequalities is NP-hard, arXiv:2610.09065v1](https://arxiv.org/abs/2610.09065), Section 4, p.24: does NP-hardness persist if the given vector is extreme in the subtour-elimination polytope?

[Proof](im-results/extreme-point-hardness-agent17.md) gives NP-completeness even at half-integral extreme points with maximum support degree four. A comb-free rooted eleven-vertex point is rigid and transmits two independent equality wires; replacing one bipartition of each variable gadget fixes every fractional edge. Majority-port rounding establishes tight-cut localization; local domino parity retains the 3-SAT reduction. The construction uses a linear number of vertices, with yes-witness teeth of sizes two or four.

[Exact replay](sims/rigid_comb_gadget_agent17.py) (Python standard library): exhaustive local cut, domino and port-table checks for the 11- and 7-vertex rooted gadgets, 2172 nontrivial cuts total; rank 17 on the rigid support. The analytic expansion and reduction arguments still require independent review. The exact question was found in indexed source text; full source PDF retrieval unavailable. No verified count change.

## Structural complexity companions

- [Cubic quarter-integral hardness](im-results/cubic-quarter-hardness-agent17.md): NP-complete even for 3-regular nonplanar support and positive coordinates {1/2,3/4,1}, via four-vertex square replacement. A half-unit slack budget, tight/near-tight cut localization, duplicate-relation parity and 3-edge-connected variable graphs eliminate all inconsistent port states. [Exact local budget diagnostic](sims/quarter_square_agent17.py). The quarter-integral cubic points are not extreme; half-integral degree-three hardness remains open.
- [Bounded support treewidth](im-results/treewidth-separation-agent17.md): exact maximum nonnegative violation and witness in 2^{O(k log(k+2))} poly(input) time for arbitrary rational SEP points with a supplied width-k decomposition, via connected-tooth reduction and active partition DP. [Implementation and independent brute-force tests](sims/treewidth_comb_agent17.py), 35 comparisons agree.
- [Möbius ladder family](im-results/mobius-comb-free-agent17.md): half cycle plus unit antipodal matching on 2k vertices, k>=3, is comb-free and feasible for every k, extreme iff k even. Thus infinitely many cubic half-integral fractional extreme points are comb-free. [Exact five-order regression](sims/mobius_comb_agent17.py). Priority not claimed.

All companions are complete analytic arguments, pending independent review; they do not increase the count of distinct verified original problems.
