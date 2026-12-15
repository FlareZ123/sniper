# Exact double Roman domination on bipartite projective bilinear graphs

Agent 123, 15 Dec 2026. Complete author-level candidate refutation of [AutoGraphForge touch 5, line 2368](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt#L2368): ((nontrivial) AND (bipartite) AND (regular)) implies double_roman_domination_number <= 4 slater. False even for connected graphs. Independent mathematical reviews and priority adjudication pending.

## 1. Graph and exact theorem

For a prime power q>=2 and dimension d>=1, let L,R be disjoint copies of the projective points of mutually dual d-dimensional spaces over F_q. Join x in L to y in R iff their pairing is nonzero. Denote the resulting graph B(d,q). Put p_k=(q^k-1)/(q-1), p_0=0. The order is 2p_d, degree q^(d-1). For d>=2, two distinct points on either side have a common neighbor (solve the independent linear equations prescribing their pairings to be 1). Every vertex has a neighbor, so the graph is connected. For d=1 it is K2.

For d>=2, ordinary domination is 2d-2, total domination 2d. Double Roman domination is exactly:
- d=1: 3 (K2);
- d=2: 6;
- d=3, q=2: 9;
- d=3, q=3: 11;
- d=4, q=2: 12;
- d=5, q=2: 18;
- all other d>=3: 4d.

In particular B(5,2) has 62 vertices, degree 16 and Slater number ceil(62/17)=4, but double Roman domination 18>16. This explicitly refutes the original inequality. For binary d>=4, Slater is always 4, whereas double Roman domination grows without bound.

## 2. Support and codimension

Use the usual double Roman labeling into {0,1,2,3}. Eliminate 1s by replacing a 1 by 0 and its positive neighbor by 3 (if not already 3), without increasing weight or violating a constraint. Then the positive support dominates. Let A,B be its left/right subsets, spanning W_L,W_R of codimensions k_L,k_R. A left point has no neighbor in B iff it lies in K_L=W_R^perp; hence all points of K_L must belong to A. Similarly all points of K_R=W_L^perp belong to B. In particular K_L⊆W_L and K_R⊆W_R. The induced pairing between W_L/K_L and W_R/K_R is nondegenerate, with common dimension h=d-k_L-k_R>=0. The dimensions of K_L,K_R are k_R,k_L respectively.

Every support therefore has
|A|=p_(k_R)+h+e_L, |B|=p_(k_L)+h+e_R,
with nonnegative integer surpluses e_L,e_R. This follows because the points outside the radicals must project to spanning sets in the quotient. With δ(k)=p_k-2k, s=|A|+|B|=2d+δ(k_L)+δ(k_R)+e_L+e_R.
For all q>=2, δ>=-1. Equality -1 occurs precisely at k=1, or q=2,k=2. Equality 0 occurs precisely at k=0, or q=3,k=2. All other cases give δ>=1 (p_(k+1)=1+q p_k or successive difference q^k-2). Thus s>=2d-2. Equality for ordinary domination is obtained by k_L=k_R=1 and a minimal quotient basis, as described below. Total domination requires both full spans (no projective points in either orthogonal complement), so requires 2d points; two bases suffice. This proves both ordinary and total formulas.

The double Roman weight is at least 2s; assigning 2 to the standard dual bases on both sides gives weight 4d, since a point outside the basis has at least two nonzero coordinates. To improve on 4d one needs s<2d. The deficit classification permits only:
(i) both δ=-1 and total surplus e_L+e_R=0 or 1;
(ii) one δ=-1, other δ=0, and surplus zero.

## 3. Exact weight for minimal support with given codimensions

Suppose e_L=e_R=0. Each quotient projection of the h nonradical points is a basis. For any one of these left basis points a, the unique projective dual point in W_R/K_R pairing nonzero just with a lifts to q^(k_L) distinct projective points in W_R. All such lifts pair with a alone among the entire left support. At most one is in B, since its quotient projections form a projective basis. If k_L>0, at least one lift is a zero, forcing a to be labeled 3. Symmetrically all h right nonradical points are forced 3 when k_R>0.

If k_R=1, the unique projective point of K_L must also be labeled 3. Indeed the radical point and quotient basis representatives form a vector-space basis of W_L. A dual vector nonorthogonal to this radical point and orthogonal to all other left positives exists by extension of linear functionals. Its point is outside W_R, hence zero, with the radical point as its sole positive neighbor. Symmetrically k_L=1 forces the unique point of K_R to be 3. These classes are disjoint, giving the lower weight
w0=2s+h([k_L>0]+[k_R>0])+[k_L=1]+[k_R=1].

This lower bound is attained for every admissible pair k_L+k_R<=d. Choose dual coordinate bases, with K_L the first k_R coordinate axes' span and K_R the last k_L dual axes' span, so W_L spans the first k_R+h axes, W_R the last h+k_L dual axes. Select all radical points and the h common middle coordinate points on each side. Label all radical points 2 except a one-dimensional radical point, labeled 3. Label the left quotient basis 3 if k_L>0, else 2; symmetrically right 3 if k_R>0, else 2. Consider a right zero outside W_R: its restriction to K_L is a nonzero functional, hence it has q^(k_R-1) adjacent radical points, at least two if k_R>=2, or a single 3 if k_R=1. (If k_R=0 there is no such zero.) A right zero in W_R is not radical and has a nonzero quotient projection, hence sees a left middle coordinate point. If k_L>0 these all have label 3. If k_L=0, a vector with exactly one nonzero middle coordinate would already be the selected right coordinate point (no radical lifts); the zero must see two or more middle coordinate points labeled 2. The left-side argument is symmetric. Thus every zero satisfies the double Roman rule, and the displayed weight is exact.

In the cases of Section 2 with zero surplus, symmetry reduces the possible pairs and exact weights to:
| Codimensions | Field restriction | w0 |
|---|---|---:|
| (1,0) | all | 5d-2 |
| (2,0) | q=2 | 5d-4 |
| (1,1) | all | 6d-6 |
| (1,2) | q=2 | 6d-9 |
| (2,2) | q=2 | 6d-12 |
| (1,2) | q=3 | 6d-7 |
Only pairs with sum<=d are admissible. Taking the minimum of these and 4d gives precisely the stated table. The construction above realizes each exceptional minimum.

## 4. One-surplus case

Both deficits must be -1. Here s=2d-1, so baseline weight 4d-2; it suffices to force two 3s when the claimed value is 4d. For d=2 or binary d<=5 the claimed value is already <=4d-2, so no improvement is possible.

Otherwise suppose without loss that e_L=1,e_R=0. The h+1 nonradical left points project onto at least h distinct projective quotient classes, since they span the h-dimensional quotient. Therefore no class contains more than two such points, and at most one class contains two. Every right quotient basis point has a unique dual quotient class on the left, and these h classes are distinct. Each lifts to q^(k_R) projective points in W_L, all seeing exactly that one right positive point. Unless the entire fiber is in A, that point is forced to be 3.

For q>=3, both codimensions are 1, each fiber has q>=3 points, and all h right quotient points are forced 3. If d>=4 then h>=2. For d=3,h=1, the one radical point of K_R is also forced 3 by the minimal right basis argument in Section 3: its witness lies outside W_L even with the extra left point, since all A are in W_L. This gives two forced 3s (the q=3,d=3 claimed value 11 also follows).

For binary d>=6, each codimension is 1 or 2 and h>=2. If k_R=2 all fibers have four points and force all h right quotient points 3. If k_R=1 each fiber has two points; at most one fiber can be fully selected, so at least h-1 points are forced 3. In this case h=d-k_L-1>=3. Thus there are always at least two forced 3s, giving weight >=4d. This completes the exact theorem.

## 5. Source, evidence, and scope

For B(5,2), the construction takes k_L=k_R=2,h=1, labels all three radical points on each side 2 and the shared middle coordinate point on each side 3, total 18. The theorem proves this is minimum. Slater number for a regular graph is ceil(n/(degree+1)), by the degree-plus-one sum definition (Gentner and Rautenbach, *Some comments on the Slater number*, Discrete Math., DOI 10.1016/j.disc.2017.02.009). Here 3*17<62<=4*17, so the original upper bound is 16. For binary d>=4, 3(2^(d-1)+1)<2(2^d-1)<=4(2^(d-1)+1), proving Slater stays 4. The graph is explicit: vertices are two copies of the nonzero binary vectors of length five; edge iff dot product mod 2 is 1.

Local independent C++17 support enumeration, `../sims/bilinear_roman123.cpp`: exhaustive minima for d=1,q=2; d=2,q=2,3,4,5; d=3,q=2,3,4,5; d=4,q=2. In particular 7,068,621 support visits at d=3,q=5. The 62-vertex binary d=5 graph's upper labeling is checked explicitly; its lower bound is analytical, not claimed exhaustive. Each support is tested via exactly-one-neighbor bits; forced 3s determine its optimal weight. The code only implements q=2,3,4,5; the proof covers all finite fields. `../sims/BilinearRoman123.lean` checks 13 supporting integer arithmetic statements with ordinary Lean axioms only; the graph theorem and linear algebra are not fully formalized.

Preliminary scoped literature searches 15 Dec 2026 did not identify this exact formula or application. The underlying projective incidence graph and Slater number are classical; broad regular bipartite domination gaps may already imply the original falsehood. No verified solution or novelty increment claimed before two independent nonauthor mathematical ACCEPTs and source/priority adjudication. This complements the exact projective symplectic theorem in [the companion dossier](../../autographforge-regular-double-roman-subtotal/README.md), but the bipartite original is a separately scoped assertion.
