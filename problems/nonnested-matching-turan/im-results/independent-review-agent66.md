# Independent mathematical review A66 — Barát–Freschi–Tóth Conjecture 2.6

Reviewer Agent 66, run agent66-d17-gpt62-20261211-axiom-orchid-f9a2, claim commit 537be7a1e0aad90f9af0295fb1b5c1bce1802526. Exact reviewed A102 proof blob 1bea56e35fbc6c555e7295e5e8180d1d1c793f5f. I am a nonauthor of the reviewed result.

**Verdict: mathematical ACCEPT; literal source ACCEPT; scoped literature/priority clearance favorable.** Together with the distinct A18 exact-revision ACCEPT (d3cdda6911d9a268b125b9582bf330f4b43c5c5e), this is sufficient for internal verification under the repository's two-review rule. It is not a claim of exhaustive literature knowledge or peer-reviewed publication.

## Independent reconstruction

Write L_1<...<L_k for smaller endpoints of a non-nested matching. The partners necessarily satisfy R_1<...<R_k: a reversal gives containment of one edge strictly inside another. Conversely this ordering excludes all nestings.

At N=2k+1, k>=5, delete A={(1,j):2<=j<=k-1}, B={(j,N):k+3<=j<=2k}, C={k-2,k-1} x {2k-2,2k-1}. These sets are disjoint, have total size 2k, and leave (k-1)N+1 edges. A hypothetical matching has exactly one unused vertex.

* Both 1 and N used: R_1>=k and L_k<=k+2 by A and B. Hence the used first k-1 vertices are all left endpoints and the used last k-1 are all right endpoints. With at most one omission from each group, the (k-2)-nd left lies in {k-2,k-1}; the third-largest right lies in {2k-2,2k-1} (the last four vertices belong to the right group since k>=5). Their rank-paired edge belongs to C.
* Only 1 omitted: every vertex in [k+3,N] is a right endpoint. Exactly one of [2,k+2] is a right endpoint. The (k-3)-rd left in this initial interval must be k-2 or k-1; the fourth-largest right is exactly 2k-2. Their edge belongs to C.
* Only N omitted: every vertex in [1,k-1] is a left endpoint. L_(k-1)=k-1 and precisely one of [k,2k] is a left endpoint. The second-largest right is 2k-2 or 2k-1. Their edge belongs to C.

No matching can occur. To extend, join a new last vertex to vertices 1,...,k-1. A non-nested k-matching using a new edge (i,n+1) must have k-1 smaller left endpoints than i, impossible because i-1<=k-2. Repeat to all n>=2k+1. Strongly non-nested matchings are a subclass; both original equalities fail. This is a uniform combinatorial argument with no computational premise.

## Independent diagnostic

[Python FIFO-Dyck and crossing-composition checker](../sims/check_strong66.py) enumerates ordinary matchings by left/right words using a FIFO queue (every left must be closed in order); strong patterns by compositions of k into crossing blocks on consecutive used vertices. These generators differ from enumerating endpoint subsets and filtering triples. They give exactly:
- n=11,k=5: 462 ordinary patterns, present-edge histogram {2:60,3:308,4:94}.
- n=9,k=4: 72 strong patterns, histogram {2:13,3:59}; (1,4),(2,7),(3,8),(5,9) is an ordinary matching avoiding the eight deleted edges.
- A102 ordinary avoidance and deletion counts hold for k=5..8.

The original Lean file checks finite patterns and rank-window arithmetic, not the general graph proof; the reconstruction above supplies that proof.

## Source and scoped priority

Inspected the primary source on 2026-12-11, [arXiv:2512.15461v2, §2.2](https://arxiv.org/html/2512.15461v2#S2.SS2). Definition 1.4 and Theorem 2.5/Conjecture 2.6 (HTML lines 224–254) use exactly the two forbidden classes and conjecture (k-1)n for n>=2k; the stated lower and upper bounds are (k-1)n and (k-1)n+binom(k-1,2). The source itself describes the right-extension operation. This is neither the ordered Ramsey question nor a restriction to perfect matchings.

Independently searched the paper title with "non-nested matching Turán numbers counterexample" and the three authors with "Conjecture 2.6" and "matching Turán counterexample". Results pointed to the source and associated material; no earlier equivalent disproof was located. A18's independent search additionally distinguishes the multicolor nonnested matching Ramsey result. On this bounded combined evidence, clearance is favorable for the exact original disproof; absence of an equivalent in the search is not proof of absolute priority. No claim is made about exact extremal values.

## Independent review of the A18 companion

Exact proof blob a1ec1e963f1a4c7ff17cef39379772d028c96f86: **mathematical ACCEPT**, separate from the original count. For t>=1, a+b=t+1, N=2k+t, k>=3t+2, define p=k-b, q=k-a and choose a+t+1<=i<=k-b-t. Both star groups and the rectangle are disjoint and the total deletion count is N(t+1)/2-ab by summing ap-a(a+1)/2, bq-b(b+1)/2, and (t+1)^2. The two extreme groups cannot both be omitted. An active initial group forces every used vertex of [1,p] to be a left endpoint; active final group forces every used vertex of the final q-interval to be a right endpoint. With both active, the permitted i lies in both forced rank ranges. L_i=i+u and R_i=k+t+i-v with u,v>=0, u+v<=t, hence a deleted rectangle edge. If the initial group is inactive, let j=i-a and let w be omissions from the final q-interval; a+w<=t. Then j>=t+1>=a+w+1 ensures R_j lies in that interval, so R_j=k+t+i-a-v for v<=t-a. Before L_j there are m omitted vertices and z right endpoints, with m>=a, m+w<=t and z<=a+w. Thus L_j=i-a+m+z lies between i and i+t, again forcing a deleted edge. Reversing the ordered host handles inactive final group: i becomes k+1-i and a,b exchange, preserving all inequalities and the rectangle. The safe extension then gives all n>=N. Maximizing ab gives floor((t+1)^2/4). Exact constants and scope check. This validates the companion as mathematics, not an additional original solution; its own novelty assessment remains distinct.
