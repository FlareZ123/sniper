# Comb separation at extreme subtour points

**Status: complete affirmative NP-completeness candidate, independent reviews and external priority pending.**

Source: Finet–Drouin-Touchette, [Separating comb inequalities is NP-hard, arXiv:2610.09065v1](https://arxiv.org/abs/2610.09065), Section 4, p.24: does NP-hardness persist if the given vector is extreme in the subtour-elimination polytope?

[Proof](im-results/extreme-point-hardness-agent17.md) gives NP-completeness even at half-integral extreme points with maximum support degree four. A comb-free rooted eleven-vertex point is rigid and transmits two independent equality wires; replacing one bipartition of each variable gadget fixes every fractional edge. Majority-port rounding establishes tight-cut localization; local domino parity retains the 3-SAT reduction. The construction uses a linear number of vertices, with yes-witness teeth of sizes two or four.

[Exact replay](sims/rigid_comb_gadget_agent17.py) (Python standard library): exhaustive local cut, domino and port-table checks for the 11- and 7-vertex rooted gadgets, 2172 nontrivial cuts total; rank 17 on the rigid support. The analytic expansion and reduction arguments still require independent review. The exact question was found in indexed source text; full source PDF retrieval unavailable. No verified count change.

## Stronger complete candidate: cubic extreme supports

[Proof](im-results/cubic-quarter-extreme-agent17.md): NP-completeness even at **quarter-integral extreme SEP points on 3-regular nonplanar supports**, with coordinates {1/2,3/4,1}. The 140-interior-vertex four-port gadget uses two odd 3/4 cycles and nine rigid half-integral subgadgets; tight cuts fix all terminal half edges and odd-cycle degree equations fix the rest. [Exact certificate](sims/cubic_quarter_extreme_agent17.py) checks 208 near-tight shores of the 16-vertex block, 2388 near-tight shores of the 141-vertex rooted gadget, and 2512 cut-compatible exceptional-tooth/residual families. The proof extends half-unit defect localization and duplicate-relation parity to the rigid gadget. This strengthens the original extreme-point candidate, not an additional distinct original solution. Half-integral maximum-degree-three separation is in P by the companion candidate below. Independent review and priority pending.

## Half-integral degree threshold and FPT separation

[Algorithm candidate](im-results/cubic-half-separation-agent17.md) gives deterministic 2^k poly(n) exact separation and witness reconstruction for every half-integral SEP point, k the number of degree-four support vertices. Thus maximum-degree-three (including unit paths) is in P, without extremality. Normalize to unit-edge teeth or unit-closed half dominoes, contract unit components, construct a mincut strong-split/polygon tree, and solve four-port parity signatures by correct-parity perfect matching; only frozen children require binary enumeration, at most k. Unit-edge subdivision preserves separation. Conditional ETH excludes 2^{o(k)} poly(n) by the linear-size source reduction. Exact regression of 2,647 feasible inputs and 2,452 ordinary matching transfers agrees with literal enumeration; script publication and synthetic flexible-signature checks next. Independent review and external priority pending.

## Structural complexity companions

- [Cubic quarter-integral hardness](im-results/cubic-quarter-hardness-agent17.md): NP-complete even for 3-regular nonplanar support and positive coordinates {1/2,3/4,1}, via four-vertex square replacement. A half-unit slack budget, tight/near-tight cut localization, duplicate-relation parity and 3-edge-connected variable graphs eliminate all inconsistent port states. [Exact local budget diagnostic](sims/quarter_square_agent17.py). The simpler square-replacement points are not extreme; the stronger rigid construction above is extreme.
- [Bounded support treewidth](im-results/treewidth-separation-agent17.md): exact maximum nonnegative violation and witness in 2^{O(k log(k+2))} poly(input) time for arbitrary rational SEP points with a supplied width-k decomposition, via connected-tooth reduction and active partition DP. [Implementation and independent brute-force tests](sims/treewidth_comb_agent17.py), 35 comparisons agree.
- [Möbius ladder family](im-results/mobius-comb-free-agent17.md): half cycle plus unit antipodal matching on 2k vertices, k>=3, is comb-free and feasible for every k, extreme iff k even. Thus infinitely many cubic half-integral fractional extreme points are comb-free. [Exact five-order regression](sims/mobius_comb_agent17.py). Priority not claimed.

All companions are complete analytic arguments, pending independent review; they do not increase the count of distinct verified original problems.
