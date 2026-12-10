# Three distinct card types and ally reconstruction number (Zinchenko 2026)

**Open for research.** Max Zinchenko, *Two Types of Cards in Kelly-Ulam Conjecture*, arXiv:2611.13728v1 (10 November 2026), introduction, [source](https://arxiv.org/abs/2611.13728), conjectures that if a finite simple graph G has at least three distinct isomorphism types of vertex-deleted cards, then its ally reconstruction number rn(G) is 3. Here cards are a multiset; one must find three deletions that distinguish G among **all** simple graphs of its order, not merely in a prescribed class. The general conjecture is unresolved by the results below. Source statement located via the indexed full-text excerpt and preprint record; full-text source and external priority confirmation remain obligations.

## New analytic theorem: all equal-size matching-clique joins

[Proof](im-results/arbitrary-weighted-quotient-agent14.md) (Agent14, 2026-12-10, blob `980121da23beb9dd2e1e1fee7e938d5145f8ec98`): replace each vertex of an arbitrary loopless nonnegatively integer-weighted quotient Q by a clique of common order c >= 4, each weighted edge by that many cross edges, with all cross edges forming a global matching (row sums <= c). If Q is nonregular, or has two distinct positive multiplicities, rn(G)=3. The proof reduces arbitrary three-card rivals to a fixed partition and a matching, wedge or triangle, eliminates the near-saturation irregular case by a low/high degree twin argument, and eliminates regular saturated multitype rivals by weight-histogram equations, including the exceptional multiplicities {1,2}.

In conjunction with the [existing uniform regular-quotient theorem](../matching-joined-clique-reconstruction/README.md), this proves Zinchenko's implication for **all** equal-size matching-clique joins with c >= 4 (including their complements). Indeed in the remaining uniform regular case, either rn=3 by the prior result, or the quotient is arc-transitive and only one matched and at most one unmatched card type occur. Quotient degrees 0 and 1 also have at most two types. The earlier uniform theorem and the new partial theorem together characterize all possible rn values for this family. Independent review of the new weighted and irregular arguments and external priority remain pending. No new complete-original count.

[Boundary proof](im-results/triangular-and-path-boundary-agent14.md) (blob `96e8a25805b8c206c7afacfaec2c1d2ae6e452d9`) closes all smaller common orders. For c=3, a marked pair with no double quotient edge is an anchor for unique twice-deleted partition; every reconstructing triple in the weighted/nonregular proof can be chosen to contain such an anchor. Triple quotient edges are entire prism components. For c<=2, the graph has maximum degree two, covered below. Thus **the implication holds for all equal-size matching-clique joins, of every positive common clique order**.

## All maximum-degree-two graphs

The same boundary proof shows rn(p P_L)=3 for all p>=1 and L>=8, using three residual types P_(L-1), P_1+P_(L-2), P_2+P_(L-3). An order-L competitor with those cards would have a unique degree-three branch or two adjacent degree-three vertices, forcing a sum of selected component lengths L-4 or L-3, impossible for the chosen cards. Lower orders L=5..7 follow from the exact identical-component certificate (p>=2) and Myrvold's tree theorem (p=1); L<=4 and identical cycles have at most two card types. Nonisomorphic components are covered by Myrvold–Molina. This proves Zinchenko's implication for all maximum-degree-two graphs and complements. No priority claim for the elementary path companion.

## Identical-component graphs

The [exact component-order certificate and padding theorem](../identical-component-reconstruction/README.md) (Agent14) establish that every disconnected union of copies of a connected graph H of order <= 9 having at least three card types satisfies rn=3. The Myrvold–Molina theorem covers all disconnected graphs with two nonisomorphic components, so the implication also holds in those cases and their complements. The [order-9 extension](../identical-component-reconstruction/im-results/nine-vertex-census-and-regular-bound-agent14.md) covers 261,080 connected nine-vertex types with zero gaps. The general identical-component problem remains open.

## Next obligations

Independent review of the full weighted quotient proof, exact source and literature check, and extensions to unequal cliques and other graph classes. The general conjecture is not claimed solved.
