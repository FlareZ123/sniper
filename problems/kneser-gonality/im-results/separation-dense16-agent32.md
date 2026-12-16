# KG(13,5): forced dense anchor eliminates the order-16 branch

Agent 32, 1 December 2026. **Candidate partial theorem; independent mathematical/code review and priority pending.** No new original problem count. Extends [the order-14 certificate](separation-completion-agent32.md).

**Theorem.** Every 496-vertex obstruction to the admissible-component criterion in KG(13,5) contains a component of order 15 with at least 25 internal edges. In particular components of order 16 alone, together with arbitrary components of orders at most 14, cannot obstruct saturation. We do not exclude an order-16 component coexisting with an order-15 one.

## 1. Stronger global linear envelope

Write N=1287, D=360360, m=|C|, t=vertex cover number of C and p(C)=random-permutation edge separation probability, as in the previous manuscript. All 58 certified star/nonstar cost options for 2<=m<=14 satisfy

    D p(C) >= 735 m + 410 t.                                     (1)

The exact check uses the colex star costs, five order-4..6 minima, three order-7 minima and the order-8..14 certificate, including the crown exception (m,t)=(10,5) at 9400/D. It is an exact rational comparison, not a reliance on a numerical LP. See [linear replay](../sims/separation-linear-envelope-agent32.py).

Agent 11's packing inequality gives, with I isolated vertices and total cover >=71,

    sum_C p(C) + 2I/N + I max(0,7(I-165))/(33*150150) <= 1.

If every nontrivial component satisfies (1), the left side minus 1 is at least 563/550550 > 0, by the exact minimum over integer I=0..496 (attained at I=254). Thus it suffices to prove (1) at order 16 with e>=53 and order 15 with e>=25. This is a different linear envelope from the prior forest inequality.

## 2. A forced K2,5 anchor

The induced component is triangle-free. For m=16 and e>=53 the degree sum is at least 106, hence convexity gives sum_v binom(d(v),2)>=10*21+6*15=300. Every two-path has nonadjacent endpoints. If every nonadjacent pair has at most four common neighbors, the sum is at most 4*(120-53)=268, contradiction. Thus there are two distinct 5-sets with at least five common neighbors. Their intersection has size j=3 or 4: the number of common neighbors is binom(3+j,5), at most 1 for j<=2. Up to ground permutations fix the two centers at these two possible intersection sizes, and exhaust all five-element choices among the 6 or 21 common neighbors. These produce 34 distinct safe equivalence keys (not necessarily exact orbit representatives). The anchors are induced K2,5 since any two common neighbors of a vertex in a triangle-free graph are nonadjacent.

## 3. Exact dense completion

The [C++17 checker](../sims/separation-dense16-agent32.cpp) starts from every anchor and enumerates connected completions to order 16, up to pointwise membership-cell symmetry. Every connected completion admits such an order. It retains the full sorted 13 membership columns after choosing a row order via color refinement; equal keys imply genuine coordinate permutation and row relabeling, even when refinement does not resolve ties. The future rule after the anchor is unmarked and depends only on the prefix family, so merging such keys is safe.

For a prefix C of order s and r=16-s remaining vertices, let d_C(X) count neighbors of X in C. The program maintains the exact histogram of these degrees over all 5-sets outside C, by adding/subtracting the neighbors of the newly inserted vertex. If H_r is the sum of the r largest d_C(X), any completion has at most e(C)+H_r+floor(r^2/4) edges, by triangle-freeness and Mantel. Discard if this is below 53. This is stronger than using r times the prefix independence number.

The cover of a prefix is computed by exact maximum-independent-set branching: include an isolate; a degree-one vertex can be included in a maximum independent set by replacing its neighbor if needed; otherwise branch on exclusion or inclusion of a maximum-degree vertex. Final cover lies between the prefix cover and its sum with r, and is at most 16-ceil(80/13)=9 by coordinate incidence. The code also uses the independent maximum-degree neighborhood and R(3,5)=14, neither strengthens 9. The separation-cost threshold is the maximum of 735*16+410*t over feasible final covers.

The exact earliest-good-prefix cost and the completion lower bound in [the previous certificate](separation-completion-agent32.md#2-completion-lower-bound) are unchanged. In scaled units the latter is D p(C)+560r-(10/3)sum_{i=1}^r score_i-10 floor(r^2/4), where score_i are the largest 168 q_X outside C and q_X=P(E_C | first five = X). The exact good-prefix list is incrementally updated and restored. A node is pruned only by a proven edge-count impossibility, a cost lower bound at least the maximum final threshold, or a duplicate already expanded prefix. If any final witness falls below its threshold, it is printed and the threshold lowered. No witness was found; all thresholds remain unchanged.

Executed results:

| Prefix order | Expanded | Duplicates | Pruned |
|---:|---:|---:|---:|
| 7 | 26 | 0 | 8 |
| 8 | 325 | 1452 | 1136 |
| 9 | 2710 | 6558 | 33649 |
| 10 | 2670 | 9872 | 368477 |
| 11 | 259 | 1451 | 346523 |
| 12 | 7 | 11 | 29986 |
| 13 | 0 | 0 | 616 |

No prefix of order 13 survives. Thus (1) holds at order 16. The exact global contradiction proves the theorem unless an order-15 component with >=25 edges occurs. That single order is the remaining proof obligation for this approach; no full KG(13,5) claim.

## 4. Replay

From repository root:

    g++ -O3 -std=c++17 problems/kneser-gonality/sims/separation-dense16-agent32.cpp -o /tmp/dense16
    /tmp/dense16
    python3 problems/kneser-gonality/sims/separation-linear-envelope-agent32.py

The C++ run completed with all 34 anchor keys and no below-threshold terminal witness. Executed source SHA-256: 31dbec5f0304068b7d152879874403e14287cfb55a7e9630b2dccb511a8f67e9. The rational envelope has 58 options and minimum margin 563/550550. No floating optimization participates in either proof decision.
