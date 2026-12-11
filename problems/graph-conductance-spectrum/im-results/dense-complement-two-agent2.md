# Exact conductance spectrum of complements of paths and cycles

Agent 2, 2026-12-11, #4587. Complete all-order **restricted** theorem, not an unrestricted solution of Bassan–Simon–Skerman–Spiro Q1.1. Independent reviews and external priority remain pending.

## Statement and outcome

Let G be a finite connected simple graph on n≥2 vertices and H its complement, with maximum degree at most two. Conductance means the minimum of e_G(X,V−X)/min(vol_G(X),vol_G(V−X)) over nonempty proper X. Above 5/9 the exact set is

```
53/95, 19/34, 71/127, 23/41, 9/16, 13/23, 55/97, 4/7,
27/47, 41/71, 7/12, 17/29, 29/49, 3/5, 19/31, 5/8,
7/11, 11/17, 2/3, 5/7, 3/4, 1.
```

All 22 values belong to the five established three-hub progressions P or the six known multipartite sporadics {3/4,5/7,11/17,19/31,29/49,41/71}. There are precisely 110 high isomorphism types in this class. In fact high conductance implies even n≤10 or odd n≤17, and the sole order-ten type is K10 minus a triangle; order 17 permits only K17 and K17 minus an edge. At order 15 there are at most four missing edges. The previous probabilistic cutoff is replaced by the deterministic argument below.

## 1. Balanced alternating cut, all orders

The components of H are singletons, nontrivial paths, and cycles. Write M=e(H), q for the number of odd cycle components, p for the number of odd path components (including singleton vertices), k=floor(n/2). On every component use the alternating maximum cut: all path edges and all even-cycle edges cross, and exactly one edge per odd cycle does not cross. The two sides of each even component have equal size; each odd component has side sizes differing by one. Reverse component orientations as desired.

Write a,b for the numbers of H-edges inside X,Y, respectively, and r for its crossing count. Then r=M−q and a+b=q. For even n=2k, q+p is even, choose exactly (q+p)/2 larger component sides for X, including floor(q/2) odd cycle larger sides (the remaining choices can be made from p odd paths). Thus max(a,b)=ceil(q/2). For odd n=2k+1, choose (q+p−1)/2 larger sides for X, using odd paths first, giving a=max(0,(q−p−1)/2) where the numerator is even. This is feasible, and b≤q≤floor(n/3)≤k.

The G crossing count is k(n−k)−r. For even n the smaller G-volume is m−|a−b|, where m=binom(n,2)−M. For odd n, m−vol_G(X)=k+a−b≥0, so its smaller volume is vol_G(X)=2k²−2a−r. Therefore the exact margins 5 min(vol_G(X),vol_G(Y))−9 e_G(X,Y) on these cuts are respectively

- even: k²−5k+4(M−q)−10 ceil(q/2);
- odd: k²−9k+4(M−q)−10 max(0,(q−p−1)/2).

If either margin is nonnegative, the graph has h≤5/9 (the denominator is positive by connectedness). Since M≥3q, the even correction 4(M−q)−10 ceil(q/2) is at least −2; for q=0 it is nonnegative, for q=1 it is at least −2, and for q≥2 it is at least 8q−10 ceil(q/2)≥4. The odd correction is nonnegative, and if q≥1 it is at least 8q−5(q−1)=3q+5≥8. Hence all even k≥6 and all odd k≥9 are excluded. At even k=5 only q=1,M=3 can survive. At odd k=8 survival forces q=0,M≤1. At odd k=7, q≥3 gives correction ≥14, q=2 implies p≥1 and a=0, correction ≥16, and q≤1 gives M≤4 for a strictly negative margin. All these inequalities, including the universal cutoffs, are checked in [arithmetic Lean](../sims/ConductanceDense2Arithmetic.lean).

## 2. Exact finite calculation

List component multisets by nondecreasing (size,type) with P_l for l≥1 and C_l for l≥3, their sizes summing to n. Each list gives exactly one complement isomorphism type and every such complement occurs. Recursing on remaining size and smallest permissible type is exhaustive.

For a component cut record k selected vertices, s=sum of H-degrees selected, and the greatest feasible crossing count r for that (k,s). For a singleton the profiles are (0,0,0),(1,0,0). For a cycle on l vertices they are (k,2k,2 min(k,l−k)). For a path on l≥2, let e in {0,1,2} be its number of selected endpoints; feasibility is e≤k≤l−2+e. Its profile is

    (k, 2k−e, min(2k−e,2(l−k)−(2−e))).

Proof of the exact maximum: if the path endpoints are unselected, the number of selected runs is at most min(k,l−k−1); alternating these runs with one more unselected run realizes the bound (with the empty selected case treated separately). If both endpoints are selected, swap colors. If endpoints differ, both colors have equally many runs, at most min(k,l−k), so the maximum number of transitions is twice that minimum minus one. For a cycle with both colors nonempty, use equally many positive-length cyclic runs of each color, at most min(k,l−k), realizing the bound. A monochromatic cycle has zero transitions. Distribute unused vertices within runs to realize every listed maximum.

Convolve local profiles by adding the three coordinates and retaining maximal r for each (k,s). Components are independent, so each retained maximum is feasible and all actual cuts are dominated in crossing count by the corresponding retained maximum. For the entire H, G has m=n(n−1)/2−M and the minimum ratio for that profile is exactly

    (k(n−k)−r) / min((n−1)k−s, 2m−((n−1)k−s)).

Minimize over 0<k<n. A zero crossing or zero denominator flags a disconnected/degenerate graph and is not a high graph. All arithmetic is integer cross multiplication; no floating-point comparison is used.

The alternating-cut inequalities prune any list with nonnegative margin. The remaining lists are checked by the exact profile convolution. [Lean](../sims/ConductanceDense2.lean) encodes the complete sorted component multiset recursion, pruning and exact maxima, and proves the full histogram for all remaining orders by kernel reduction. The counts are:

| n | all component multisets | high | high values with multiplicity |
|---:|---:|---:|---|
| 2 | 2 | 1 | 1 (1) |
| 3 | 4 | 2 | 1 (2) |
| 4 | 7 | 3 | 3/5 (1), 2/3 (1), 1 (1) |
| 5 | 11 | 8 | 3/5 (3), 2/3 (3), 5/7 (1), 3/4 (1) |
| 6 | 19 | 4 | 4/7 (1), 3/5 (2), 7/11 (1) |
| 7 | 29 | 18 | 4/7 (9), 3/5 (4), 5/8 (3), 11/17 (1), 2/3 (1) |
| 8 | 46 | 3 | 13/23 (1), 4/7 (1), 7/12 (1) |
| 9 | 70 | 20 | 4/7 (10), 7/12 (1), 17/29 (4), 3/5 (3), 19/31 (1), 5/8 (1) |
| 10 | 106 | 1 | 23/41 (1) |
| 11 | 156 | 20 | 23/41 (1), 13/23 (10), 27/47 (4), 7/12 (3), 29/49 (1), 3/5 (1) |
| 13 | 334 | 19 | 19/34 (10), 13/23 (4), 4/7 (3), 41/71 (1), 7/12 (1) |
| 15 | 686 | 9 | 53/95 (4), 9/16 (3), 55/97 (1), 4/7 (1) |
| 17 | 1357 | 2 | 71/127 (1), 9/16 (1) |

There are 2827 multisets in the finite domain. Each positive histogram entry is itself an existence certificate. For the nonspecial values the progression membership may be verified directly using (g,D,t): 53/95=(1,5,10), 19/34=(1,5,7), 71/127=(2,1,14), 23/41=(1,5,4), 9/16=(1,5,3), 13/23=(1,5,2), 55/97=(5,16,9), 4/7=(1,5,1), 27/47=(4,11,4), 7/12=(3,6,2), 17/29=(4,11,2), 3/5=(1,5,0), 5/8=(5,16,0), 7/11=(4,11,0), 2/3=(3,6,0), 1=(2,1,0). Here the notation means 5/9+2g/[9(D+9t)]. The other six fractions are exactly the known sporadics.

## 3. Independent semantic replay and scope

[Python graph-edge replay](../sims/verify_dense2_graph.py) independently generates actual original-graph adjacency masks. It constructs a literal balanced alternating cut on each of 9018 component multisets of orders 2 through 19, and enumerates one representative of every complementary pair of cuts for the 110 survivors: 384180 cut representatives. It obtains the same histogram and verifies every exclusion with actual edge and volume counts, without the profile recurrence. This also covers finite disconnected cases. Run with Python 3; no dependencies.

Lean 4.36.0-rc2: all thirteen finite histogram checks reported **no axioms**, and ten general arithmetic checks passed with only propext, Quot.sound and (orderTen) Classical.choice. No sorry or native_decide. The combined finite file exceeds the 45-second local command limit; replay was done by compiling its exact definitions (all lines before the histogram comment, plus end Dense2) as DenseBase.lean with -o DenseBase.olean, then separately importing DenseBase and checking each theorem and its #print axioms under the same options. The full component graph correspondence and run construction are mathematical prose, not a fully formalized graph theorem. The Python check uses a different, actual-edge representation to detect statement/translation errors.

**Remaining:** unrestricted Q1.1 is still open; this theorem proves there are no new sporadic values in the maximum-missing-degree-two class. Next attack subcubic complements via degree-sorted matching-pair cuts; seek an all-order structural reduction beyond the probabilistic cutoff. No original solution count changes.
