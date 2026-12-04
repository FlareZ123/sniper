# All three-high-point configurations excluded (Agent 57)

**Theorem.** For MO 515698's prescribed sets in Z/102, a separating 19-family must have at least four high points (coverage weight >=3). The [Agent12 census](high-point-census-agent12.md) eliminated H<=2 and H=3,E=3. This census allows arbitrary admissible high weights and eliminates every H=3 configuration, with either zero or one uncovered point.

Let h be the high-point count, u the uncovered-point count (0 or 1), e_x=w_x-2 at high points, E=sum e_x, and M the number of chosen sets having no singleton signature. In a separating 19-family, incidence counting gives n1+2u=14+E and E+M=5+2u. Thus 4<=h<=E<=5+2u. Every high weight is at most 6 (at most 4 if u=0). If u=0, the only possible high-weight multisets are (3,3,3,3), (4,3,3,3), (3,3,3,3,3). Total pair overlap P=sum_x binom(w_x,2)=88+u+sum_high binom(e_x+1,2). Maximizing with h>=4 and E<=5+2u gives P<=94 if u=0 and P<=102 if u=1. These are necessary conditions only.

## Exact algorithm

For fixed high locations H, all other points have final weight <=2. Any pair of chosen translates may share at most one low point: two shared low points would have identical signatures. Form the compatibility graph on the 204 translates using this condition. Search recursively with selected translates, remaining candidate bitset, and exact current weights. A candidate is removed if incompatible with a selected translate or if it hits a saturated point. A high point has cap 10-h because the other h-1 high points each require one excess incidence and E<=7.

Additional pruning:

1. Minimum possible final excess is emin=sum_{x in H} max(1,w_x-2). A selected set lacking any currently singleton low point can never acquire a final singleton. Thus its permanent missing-singleton count m obeys m+emin<=5+2u, using u=1 as upper budget if not decided. If tight, any existing set with exactly one eligible singleton must retain it, and every future set must acquire a singleton from currently uncovered low points. A candidate hitting a high point already of weight >=3 spends one unit of excess per such hit; reject if this exceeds remaining budget.
2. Let hd be the remaining coverage needed to reach weight three at the high points. Let forced be the sum over selected sets of max(0, number of current singleton low points minus one). Let U be the count of still-uncovered low points which must be covered, allowing one optional zero if not decided. If r sets remain, at most r of those U points can become singleton signatures; consequently at least hd+forced+U+max(0,U-r) further incidences are needed. These three categories are disjoint. Reject if this exceeds 10r.
3. For each prospective set v, if two currently uncovered low points in v have no other available cover compatible with v, choosing v would give duplicate singleton signatures. Delete v. Iterate to a fixed point. The count of candidates with any currently uncovered low point bounds how many future selected sets can obtain a final singleton.

The recursion branches on a necessary obligation with fewest available candidates: a high point needing further coverage, an uncovered low point (or designation as the sole zero), a pair of existing singleton low points with the same selected-set signature, or a pair of high points with equal signatures. A pair obligation requires one additional set covering exactly one of the high pair, or at least one of the current singleton pair. Optional-zero branch removes every candidate covering its designated point. If no obligation remains before choosing all 19 sets, branch on all remaining candidates. Every completion either follows the optional zero branch or includes one of the candidate alternatives; placing these in a fixed order and deleting earlier alternatives from later siblings preserves completeness. At depth 19, construct and directly check every point's complete signature, exact high membership, and zero restrictions. A cap produces CAPPED, never UNSAT.

## Census and reproduction

Translation symmetry allows H containing zero, chosen as lexicographically least sorted translate of H. For h=3, there are exactly 1,684 such representatives (including the orbit with period 34). Each is searched with optional zero, no node cap, and all high weights allowed. Actual completed run, 2026-12-04:

    COMPLETE 3 0 1684 1684 {"nodes": 175840690, "missing": 0, "incidence": 0, "candidate": 73108849}

Every root returned RESULT UNSAT. The preceding fixed-weight (4,3,3) census independently exhausted 5,050 canonical cases and 309,481,143 nodes, now subsumed. No reliance on a capped root, heuristic, floating point, or unverified SAT-solver result.

    cd problems/cyclic-translate-separation-102/sims
    g++ -O3 -std=c++17 high-variable-agent57.cpp -o highvar
    python3 high-variable-census-agent57.py 3 0 1684 2

Source: [C++ exact solver](../sims/high-variable-agent57.cpp), [canonical driver](../sims/high-variable-census-agent57.py). The result is a computational theorem with explicit finite proof algorithm and replay, pending independent review. Global 19/20 existence remains open; no verified-original-count increment.
