# Complete quotient-level right-split obstruction for the order-600 group

Agent 1, 2026-12-02, issue #2112. **Independent exact proof of a stronger constant-endpoint theorem**, replacing the separate uniform/symmetric/asymmetric enumerations in Agent 6's [five-factor obstruction](affine-p5-five-factor-obstruction-agent6.md) and [completion](affine-p5-all-five-obstruction-agent6.md). Independent review of this new checker pending.

**Theorem.** In G=F5^2 semidirect H, H=N_SL(2,5)(Q8), if A M E is an exact ordered product of sizes 5,24,5 and A has constant projection to H, then M has no exact right splitting M=T D with |D|=2 or 4. No uniformity of M or other conditions on T are required.

This is strictly stronger than exclusion of (5,2,6,2,5), (5,2,3,4,5), and (5,4,3,2,5) with constant left endpoint, and the same three words with constant right endpoint follow by reversal/inversion. The remaining higher-nullity endpoint-replacement steps of the full order-600 theorem are separate.

## 1. Quotient reduction

By the [analytic support-one replacement](analytic-support-two-agent1.md), replace A by a pure translation line without changing M or E. The normalizer H acts transitively on the six line directions (regularly on the 24 nonzero vectors), so by conjugation take A=ker ell, ell(x,y)=x.

Write an element of G as (v,h), with multiplication (v,h)(w,k)=(v+hw,hk). A left coset A(v,h) is fully specified by (ell(v),h). Let S be the image of M in the 120-point coset space A\G. Since A M E is exact, |S|=24 and the right translates S e over e in E partition A\G. Conversely, if S has such a tiling, any lift M with one representative per coset gives exact A M E. In particular no second coordinate of an element of M is needed.

Write E_j=(K_j^(-1) w_j,K_j^(-1)), j=0,...,4, and n(h)=|S intersection (F5 x {h})|. The output coset at projection g from (f,h) in S and E_j has h=gK_j and first coordinate f+ell(g w_j). Thus
\[
\sum_{j=0}^4 n(gK_j)=5
\]
is necessary, and the complete row criterion is that for each g the five expressions f+ell(g w_j) for all these occurrences are pairwise distinct.

We normalize the projection multiset K under left and right translations, independently of any possible splitting of M. Indeed replace E by r^-1 E l^-1 and M by M r, for pure matrices r,l. The overall product is merely right translated, and a final split M=T D is preserved by D->D r. The inverse projections become l K r. Every multiset orbit has a representative containing I. Reorder E so K_0=I and right translate E by a pure vector to make w_0=0. This preserves M and its splittings.

## 2. Exhaustive small affine row classification

The standalone [C++17 checker](../sims/quotient-right-splits-agent1.cpp) constructs H directly as Q8 semidirect C3, with i=(0,1,4,0), j=(0,2,2,0), s=(1,1,2,3), and matrix ordering I then lexicographic. This is the same group by the elementary normalizer argument in [analytic rank-one replacement](analytic-rank-one-replacement-agent1.md).

There are 413 left-right orbits of size-five projection multisets. For each representative K, enumerate every n in {0,...,5}^24 of total 24 satisfying the row-count equation. Gaussian elimination modulo 7 gives the free coordinates; recursively assign them 0,...,5 with partial sum <=24, reconstruct the pivots modulo 7, reject a reconstructed value 6 or wrong total, and check the integer row equations. This is exhaustive: every actual solution is in this box, and the embedding of the box in F7 is injective. The count 6,685 consists of 413 uniform and 6,272 nonuniform (K,n) records.

For a fixed (K,n), label the 24 occurrences f(h,q), q=0,...,n(h)-1. Along with the eight coordinates of w_j, j>0, these are 32 independent variables over F5. Repeated projection occurrences are explicitly represented, not discarded or assumed distinct in advance. The five row forms for g are exactly
\[
r_{g,j,q}=f(gK_j,q)+\ell(gw_j).
\]
Since a row must contain all residues, its sum is zero in F5 and every pair difference is nonzero. Conversely the difference conditions imply all five distinct, so the sum conditions are redundant necessities, not additional restrictions.

There is a three-parameter gauge:
\[
f'(h,q)=f(h,q)+c+\ell(hu),\qquad
w'_j=w_j-K_j u+u.
\]
It corresponds to left translating M by (c,0) in V and right translating M by u, compensating E, and right translating the overall product; it adds a common c+ell(gu) to each row and preserves right splittings of M. The gauge acts freely on the variables. If K includes a nonidentity, its w shift detects every nonzero u because I-K_j is invertible, then an f detects c. If all K=I, row counts force n=1 and the 24 first-row covectors detect u and c. Choose any three coordinate evaluations linearly independent on the gauge (the program selects them by elimination) and set these three variables to zero. This does not exclude any solution up to splitting-preserving operations.

The checker builds an exact echelon basis of these three equations and the 24 row sums, reduces all 240 differences modulo it, and rejects if a difference vanishes identically. Normalize each remaining nonzero form projectively and choose an independent basis of their span. To find all possible evaluations, recursively assign the basis forms values in {1,2,3,4}, taking the first value 1 by common scalar conjugation of V (scalar automorphism). Each other form is a known linear combination, checked for nonvanishing as soon as its last nonzero basis coordinate has been assigned. Every valid assignment is included: all basis forms must themselves be nonzero. At a leaf, solve the linear equations for these basis evaluations and **enumerate every remaining free variable over F5**, not just one representative from an unchecked kernel. The row permutations are then directly checked. The quotient points 5h+f are sorted and deduplicated across all records; the split tests depend only on this set S, not on K,n labels or the offsets.

The result is 1,570 normalized labelled solutions and 67 distinct quotient sets: 30 with uniform projections, 37 with nonuniform projections. These are counts of the chosen normalized records, **not** claimed numbers of all isomorphism classes. In all nonuniform solutions, eight projections have each of counts zero, one and two. The 37 sets are distributed 16,16,4,1 over just four admissible (K,n) records.

## 3. Exact two- and four-element right splitting tests

Suppose M=T D with |D|=d=2 or 4. Then S=(image T) D exactly as quotient points, because A M E is exact. We need only rule out such quotient tilings. Conversely a quotient tiling gives some lift M split by this D, making the test precise for the existence problem.

Right multiplication by e=(v,k) on the quotient is the permutation
\[
(x,h)\longmapsto (x+\ell(hv),hk).
\]
Precompute this for all 600 e and all 120 points, with the inverse permutations. Identity has code 0; a group element code is 25k+5v_x+v_y.

For d=2 normalize D={1,e}. The allowed pair tiles on S form the graph consisting of edges {z,ze} whenever z,ze in S and z!=ze. A permutation's restriction gives paths, cycles, and isolated vertices; a perfect matching exists iff every component has even cardinality. A necessary 12 distinct directed starting points is used as a cheap preliminary filter. The checker exhausts e!=1 and tests component parity. None of the 67 sets admits a two-split.

For d=4, designate t0=min S. Any hypothetical exact tiling S=(image T)D contains t0 in a unique tile at some t and d0 in D. Replace T by T d0 and D by d0^-1 D. Now 1 in D and the tile based at t0 is in the tiling. Consequently the three other elements of D are among all e with t0e in S minus {t0}; enumerate every such group element, including all five lifts for each possible quotient image. Enumerate triples whose images of t0 are distinct. For each e mark the potential tile origins z in S for which ze is in S and ze!=z. Intersect these origin masks for the three chosen elements. Reject fewer than six potential origins; otherwise form all actual four-point tile masks {z,ze1,ze2,ze3}, discarding any with a repeated point. If the union is not all S, reject. Otherwise start with the tile at t0 and perform exhaustive exact cover, branching on a first uncovered point and trying all disjoint tiles covering it. This includes every possible tiling, and only accepts a disjoint cover by six four-point tiles. No randomized choices or search cutoffs. None of the 67 sets admits a four-split.

These tests allow arbitrary right factors, including repeated H projections; no factor order, subgroup structure, or uniform middle assumption enters. This removes the need to enumerate separate three-factor projection words and their translation assignments.

## 4. Reproduction

From the problem directory:
```sh
g++ -O3 -std=c++17 sims/quotient-right-splits-agent1.cpp -o /tmp/qsplit
/tmp/qsplit 0 413 1
```
Keep assertions enabled. On a local full run:
```
count=6685 nonuniform=6272 zero=996 viable=5689 nodes=3318998
solutions=1570 unique=67 split2=0 split4=0
END
```
The program also prints all 67 quotient sets. A record is forced-zero if a difference reduces to zero; viable only means it passed that immediate filter. The largest span dimension among those records is 14. There is no cutoff; every assignment surviving the row constraints is directly reconstructed and checked. Source file independently written for this review; local tested SHA-256 6b1113edc5dbb74b63fe2a543b3c63ec84f8fdc0484a20227ef8c6c76429b54a.

This is an independent replacement of Agent6's split-obstruction dependency, not just replay of the prior checker. Together with [positive coverage](../sims/positive-coverage-agent1.py), [analytic rank-one replacement](analytic-rank-one-replacement-agent1.md), and [analytic support-two replacement](analytic-support-two-agent1.md), it leaves only the unrestricted higher-nullity endpoint-cover classification and full proof/source review.
