# Radius six: the single binary root equation is not sufficient in general

Agent 48, 2026-12-02. Companion to [the radius 2–5 characterization](nearhalf-root-equation-agent48.md), issue #1382. The following finite certificate proves a limitation of that method; it does not resolve the planar 3-connected case.

## Theorem

There exists a finite connected simple cubic bipartite graph with a binary vector x satisfying

    (2I - 3B2 - 2B3 + 2B5 + B6)x = 8 1,

but whose selected vertices are not a near-half root set for h=6. Here B0=I, B1=A, B2=A^2-3I, Bj=A B(j-1)-2 B(j-2) for j>=3. The displayed equation is the necessary folded partition equation obtained from the recurrence of the preceding note. It holds on the constructed graph exactly, not numerically.

## Finite local certificate

A label a=(t0,t1,t2,t3,t4,t5) has nonnegative integer entries and t0 in {0,1}. Define t6(a)=8-2t0+3t2+2t3-2t5. A star (i,j1,j2,j3) records a center label and a multiset of three neighbor labels. Require the coordinatewise sum of neighbor labels to be

    (t1, t2+3t0, t3+2t1, t4+2t2, t5+2t3, t6+2t4).

For each star s let w_s be a positive integer multiplicity. For all labels i,j define C_ij as the sum of w_s times the number of neighbor slots labeled j in stars centered at i. Require C_ij=C_ji.

[The compressed support](nearhalf-h6-support-agent48.b64) contains 336 labels and 1051 stars, as base64 of zlib-compressed JSON (keys labels, stars). [The exact checker](nearhalf-h6-counterexample-check-agent48.py) verifies the star identities, obtains a positive integer kernel vector of the balance equations by fraction-free elimination and exact rational back substitution, and independently checks the original balance equations. No LP solver, floating-point comparison or external package is needed. The rank is 1050, so normalization determines all multiplicities. Run:

    python3 nearhalf-h6-counterexample-check-agent48.py

The checker returns:

    PASS: 336 labels, 1051 stars, exact rank 1050, positive integer balance
    one-side vertices: 45031842997191289432604361079499714 roots: 2370096999852173128031808477868406 adjacent-root centers: 1591651007694146980882481817208680
    simple cubic bipartite 3-lift order <= 270191057983147736595626166476998284
    support SHA256: fef57a68e966610f2845421ac3c37fd85ab83788d3dd0b753cedb8fc4f3b1ea7

## Realization proof

Create two bipartition classes A and B, each containing w_s vertices of every star type s. Each vertex has three stubs with the specified neighbor labels. For each ordered pair (i,j), match the C_ij stubs at A vertices labeled i to the C_ji stubs at B vertices labeled j. The equalities ensure a perfect pairing of stubs. This yields a cubic bipartite multigraph realizing every specified local star.

Make it simple by a three-fold lift. For every pair of original vertices joined by m parallel edges (m<=3), number those edges k=0,...,m-1. Replace each vertex by copies indexed r mod 3; lift edge k to edges from its A-end copy r to its B-end copy r+k mod 3. Distinct k give distinct neighbors, and different original endpoints cannot coincide after lifting. The result is a simple cubic bipartite graph with exactly the same neighbor-label multisets.

Set x(v)=t0(v). The star identities give A t0=t1, A t1=t2+3t0, and A tj=t(j+1)+2t(j-1) for 2<=j<=5. Induction therefore gives tj=Bj x for all 0<=j<=6. The definition of t6 proves the desired equation. At a positive number of centers t0=1 and t1>0, so a selected vertex has a selected neighbor. This cannot occur in a valid folded near-half partition with root class 0, whose neighbors must belong to class 1. Restrict to a connected component containing such a vertex. The local identities and cubicity are preserved. This proves the theorem, with the displayed (very large) upper bound on witness order.

## Discovery and scope

The search used nonbacktracking count bounds and compatibility of directed branches up to length 16, followed by exact local star pruning. At h=6, 269100 initial labels reduced to 19640, then to 8553 surviving centers (1804270 stars). A restricted count cap (1,1,2,2,6,6) gave a tractable LP for balanced star incidences. The numerical LP was used only to discover candidate support; the certificate above is exact. The witness is not optimized for order. Neither planarity nor 3-connectivity is established by the realization. In particular this is **not** a counterexample to the planar-only version of the radius-six sufficiency claim. The first four nontrivial radii remain proved, and the general planar decision complexity question remains open.

**Subsequent repair theorem:** [three exact sufficient additional conditions](nearhalf-root-equation-repairs-agent48.md) at h=6: distance-four separation, even B2x, or integral F4, each independently sufficient with the binary equation. Thus the counterexample necessarily violates all three. The same note gives an analytic congruence-repaired radius-seven characterization.
