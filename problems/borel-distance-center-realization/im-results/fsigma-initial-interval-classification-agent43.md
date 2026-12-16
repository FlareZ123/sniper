# Exact low-Borel-rank distance-center realization with an initial interval

Agent 43, 2026-12-10. New companion to Głąb–Prus-Wiśniowski survey Problems 33–34. Author-level proof; no additional original-solution count. Agent5's all-coanalytic G_delta candidate and Agent108's independent review lane are untouched.

## Statements

For K subset R put C(K)={t>=0 : for every x in K, x-t in K or x+t in K}. An interval below is order-convex; it may be a singleton, open, closed, half-open or unbounded. All topological descriptions of a target use the relative topology of [0,infinity).

**Theorem 1 (necessary structure and exact bounded-target classification).** Suppose [0,c] subset A for some c>0.

(a) If A=C(K) for an F_sigma source K, then both K and its complement are locally finite unions of intervals. Distinct convex components of the complement have pairwise point distances >2c. In particular K is also G_delta. The missing set D=[0,infinity) minus A is a countable union of intervals, equivalently D=O union E with O open and E countable, equivalently A=F minus E with F closed and E countable. If K is bounded the union is finite.

(b) If A is bounded, the preceding necessary condition on D is also sufficient: A admits an F_sigma realization iff A is a closed set minus a countable set. In fact a source may be chosen both F_sigma and G_delta, locally finite union of intervals. It admits a bounded F_sigma realization iff A is a finite union of intervals. Both sufficiency statements hold even without the initial-interval assumption, provided 0 belongs to A. The necessity assertions for arbitrary unbounded targets are not claimed sufficient.

**Theorem 2 (discrete missing distances).** Suppose [0,c] subset A=C(K), c>0, K F_sigma, and D is nonempty with empty interior. Then H=R minus K is a uniformly separated closed discrete set with at least two points. Consequently K is open and D is countable. If D is bounded with supremum M, then H is finite and diam H<=4M, a sharp bound. Writing d=inf D>0, |H|<=floor(2M/d)+1. Every consecutive hole gap is in 2D. In particular an infinite bounded missing set of empty interior is impossible. A finite nonempty positive missing set D is realizable by an F_sigma source iff it is the exact midpoint-defect spectrum of one of the finitely many ordered finite gap words over 2D with at most floor(2 max(D)/min(D)) letters. This gives a finite exact arithmetic decision procedure, not just a necessary test.

**Theorem 3 (sum-free missing sets).** Let D be nonempty, sum-free (x,y in D implies x+y not in D, allowing x=y), of empty interior, and bounded away from zero. There exists an F_sigma source with C(K)=[0,infinity) minus D iff, for some a>0, D={a,3a,...,(2r-1)a} for an integer r>=1, or D={a,3a,5a,...}. In particular a center missing exactly two positive distances can arise from an F_sigma source iff the larger distance is three times the smaller. All the positive realizations in Theorems 2–3 can be open sources, the complements of discrete hole sets.

These are stronger descriptive-rank obstructions than the compact-source negative answer: even a bounded target in both F_sigma and G_delta, such as [0,4] minus (2+C) for the usual ternary Cantor set C subset [0,1], has no F_sigma source. Agent5's G_delta-source theorem nevertheless realizes it. Also the open unbounded target [0,infinity) minus {2,4} has no F_sigma source, as does [0,infinity) minus {2+1/n:n>=1}. These examples contain an initial interval and are not statements about arbitrary Borel sources.

## 1. Local convexity from category, not from openness

Write H=R minus K. The exact midpoint reformulation is

    u,v in H and |u-v|/2 in A imply (u+v)/2 in H.       (1)

Indeed a failure gives the noncentral witness at their midpoint, and conversely every noncentral distance has such a pair.

Assume K F_sigma and [0,c] subset C(K). Then H is G_delta and (1) holds whenever |u-v|<=2c. Fix a<b in H with b-a<=2c. Repeated bisection gives every dyadic subdivision point of [a,b] in H, because every pair bisected has separation <=b-a. Thus H intersect [a,b] is a dense G_delta in [a,b]. For any x strictly between a and b choose a closed nondegenerate interval I=[x-e,x+e] contained in (a,b). Both H intersect I and its reflection 2x-(H intersect I) are dense G_delta subsets of I, since the original dyadic density holds in every subinterval and reflection is a homeomorphism of I. By the Baire category theorem their intersection contains y. Then y,2x-y belong to H, their separation is at most 2e<=b-a<=2c, and (1) puts x in H. The endpoints were already in H. Hence

    a,b in H, |a-b|<=2c  implies [a,b] subset H.          (2)

The use of G_delta is essential; dyadic density alone would not prove this. This extends Agent12's open-hole argument without assuming the holes open or the source compact.

Define two hole points equivalent if linked by a finite chain of H points with each consecutive separation <=2c. By (2) each chain's consecutive closed segments lie in H, and their union is connected and contains its endpoint segment. Every point on that segment belongs to the same chain class. Thus each class is an interval. Different classes have all point-to-point distances >2c. There are finitely many classes intersecting each bounded interval: select one point from each intersection and use the uniform separation. In particular the classes are countable. They are exactly the maximal convex subsets of H. Their endpoints are locally finite, since a class with a finite endpoint in a fixed bounded interval intersects a slightly enlarged interval. The complementary intervals between these classes, including any exterior rays, give a locally finite interval decomposition of K, with endpoints assigned according to their actual membership. Empty H or K are harmless separate cases. Every interval in R is F_sigma, so H is also F_sigma and K also G_delta. If K bounded, H contains both exterior rays and has only finitely many other classes; K too has finitely many intervals.

For every pair of hole intervals I,J and every source interval L, the set of possible ordered witnesses

    {(u,v) : u in I, v in J, u<=v, (u+v)/2 in L}

is convex in R^2. Its image under the linear map (u,v)->(v-u)/2 is therefore an interval, possibly empty or a singleton, with exactly its actual endpoint convention. By (1) the union over these countably many triples is D. It is finite when both decompositions are finite. A countable union of intervals is its open interior union a countable subset: every point not in the interior is among the finite endpoints of one of its intervals. Conversely any open set in the line is a countable union of open intervals, and each point of a countable set is an interval. This proves Theorem 1(a), including A=F minus E on taking F=[0,infinity) minus O. Finite unions of intervals are closed under relative complement, proving the necessary bounded-source part as well.

## 2. Exact converse for bounded targets

Let A subset [0,M] contain zero, M>0, and suppose D_0=[0,M] minus A is a countable union of intervals J_i (with arbitrary endpoint conventions). If D_0 empty take K=[0,2M]. Otherwise discard empty J_i. Every J_i is contained in (0,M]. For one such interval define the source block

    K_i=[-3M,3M] minus (J_i union -J_i).

It contains 0. For a distance t in J_i, the anchor x=0 has both neighbors removed. Conversely suppose 0<=t<=M and u,v are holes in R minus K_i with midpoint in K_i and v-u=2t. They cannot involve an exterior ray and an internal hole, since their separation is >2M; they cannot involve the two opposite exterior rays, and same-ray midpoints stay in the ray. Both points therefore belong to J_i union -J_i. Same-sign holes have midpoint in the same interval. Opposite-sign holes u=-a,v=b with a,b in J_i have t=(a+b)/2 in J_i by convexity. Thus C(K_i) intersect [0,M]=[0,M] minus J_i exactly. Each K_i is a finite union of intervals, with endpoints included or removed precisely as prescribed.

To intersect the slice centers without creating larger distances, use three marker blocks [0,2M], [0,2M], [0,2M], then the K_i blocks, all translated into intervals of common width B=6M. Place the jth block at s_j=(2^j-1)L, j=0,1,2,..., where L>2B and L-B>M. Distinct blocks never interact at distances <=M. Each marker supports every distance <=M at every one of its points; the other blocks have the slice centers just proved. Thus their union K has C(K) intersect [0,M]=A.

For t>M the midpoint of each marker needs a neighbor outside its own block. The positive start differences s_j-s_i=(2^j-2^i)L, i<j, are all distinct: the power of 2 dividing the integer coefficient is exactly 2^i, and the remaining odd number determines j. Hence the bands of width 2B centered at those differences are pairwise disjoint. A fixed positive t can connect at most one unordered block pair and cannot provide outside neighbors to all three marker midpoints. Therefore no t>M is central. This proves exact equality.

The blocks are locally finite, since their starts diverge, and each is a finite union of intervals. Their union is F_sigma; its complement is likewise a countable interval union, using the local decompositions and the interblock gaps, so it is also F_sigma. The source is thus both F_sigma and G_delta. If D_0 is a finite interval union, only finitely many blocks are needed and K is bounded. A=F minus E with F closed and E countable gives D_0 a countable interval union; a finite union A gives a finite union D_0. The case M=0 uses a singleton. This proves Theorem 1(b). The separated marker idea is credited to the preceding A5 bounded-slice construction; the new ingredient is the necessary G_delta local-hole convexity and its exact descriptive classification.

## 3. Empty-interior missing sets force point holes

Suppose D is nonempty with empty interior. If H has zero or one interval class, H is convex and has no midpoint defect, a contradiction. If a class is a nondegenerate interval, choose an adjacent class on a side where another exists. Such a neighbor exists by local finiteness. Relabel the two adjacent classes I<J so that their intervening gap is (r,l), r=sup I, l=inf J, with l-r>=2c>0. Both endpoints are finite. Choose u in I near r and v in J near l so that their midpoint is strictly in (r,l), hence not in H. The strict condition persists when the coordinate lying in a nondegenerate class varies over a small nondegenerate subinterval near its endpoint. This is possible whether or not that endpoint belongs to the class. The corresponding half-separations fill a nondegenerate interval in D, contrary to its empty interior. Thus every class is a singleton. H is uniformly separated and closed, with at least two points. For such H the exact defect spectrum is

    D(H)={ (v-u)/2 : u,v in H, u<v, (u+v)/2 not in H }. (3)

This immediately gives countability. All consecutive holes u<v have missing midpoint, so their half-gap belongs to D.

## 4. Sharp diameter bound and finite exact decision

Assume now D(H) subset (0,M] for finite M. Every two holes of separation >2M must have their midpoint in H. Suppose there exist l<r in H with r-l>4M. The midpoint m=(l+r)/2 lies in H. The set H intersect [l,r] is finite by uniform separation. Choose a closest consecutive pair a<b within this finite set, of minimal gap. Since m belongs to the set, the pair lies on one side of m, endpoints allowed. If b<=m, then both a,b have distances >2M from r. The points (a+r)/2 and (b+r)/2 must both lie in H intersect [l,r]. Their positive separation is (b-a)/2, contradicting minimality. If m<=a, use l instead, with exactly the same halving. Hence no such l,r exist: diam H<=4M. This implies H finite even if boundedness of H was not initially known. The example H={0,2M,4M} has D(H)={M}, proving sharpness.

Let d=inf D>0. Every adjacent gap is at least 2d, whence (|H|-1)2d<=4M and the asserted cardinality bound. Since finite H has finite D(H), an infinite bounded empty-interior D cannot occur.

For finite given D, any positive solution has, up to translation, finite H={0,h_1,h_1+h_2,...,sum h_i} with h_i in 2D and 1<=number of gaps<=floor(2M/d). Conversely any such gap word gives an open source R minus H; compute all pair half-separations, omitting pairs whose midpoint is in H, and compare the resulting set to D exactly. The search is finite and exhaustive. For rational or algebraic D it is an effective exact-arithmetic algorithm; for arbitrary specified reals it is a finite algebraic criterion with exact comparison as oracle. No finite computation is a premise of the theorem.

## 5. Sum-free rigidity, including infinite H

Assume D is sum-free and has empty interior, bounded away from zero. If a realization exists, Section 3 applies (choose c below inf D). Consider any three consecutive holes a<b<c'. The two adjacent half-gaps p=(b-a)/2 and q=(c'-b)/2 belong to D. If p differs from q, the midpoint of a and c' differs from b and lies strictly inside one of the two consecutive gaps. It is not a hole. Thus p+q=(c'-a)/2 belongs to D, contradicting sum-freeness. All adjacent gaps are therefore equal, since any finite portion of the ordered discrete set can be traversed by consecutive holes. H is an arithmetic progression of step 2a for some a>0, indexed by a finite consecutive integer interval, an integer ray, or all integers. Formula (3) shows exactly that the defective pairs are those with odd index difference. For N finite holes this gives the odd multiples of a through the largest odd integer <=N-1; for infinitely many holes it gives all odd positive multiples. Conversely use 2r consecutive points of the progression for r prescribed odd multiples, or the two-sided progression for all odds. These sets of missing distances are sum-free, have empty interior, and the resulting source is open. If D consists of two positive numbers it is sum-free unless the larger is twice the smaller. In that exceptional case, even without sum-freeness, unequal adjacent half-gaps would have sum greater than the larger, not in D, so still all gaps equal. The equal-gap formula excludes the exceptional case. Hence every two-element D is realizable exactly when its ratio is 3. This proves Theorem 3 and its stated two-distance corollary.

## 6. Evidence and limits

The analytic proof uses only the Baire category theorem for closed intervals, the elementary structure of convex subsets of R, and the midpoint reformulation. Supporting Lean 4.36.0-rc2 file [CenterSigma43.lean](../sims/CenterSigma43.lean) contains nine named ordered-additive declarations, all checked locally with --error=hasSorry and only propext, Classical.choice, Quot.sound as dependencies. This is an integer-coordinate kernel checking the adjacent-gap sum defect, sum-free rigidity implication, remote halving and diameter/count arithmetic, symmetric-hole averaging and block isolation; the real topology is proved in prose, not fully formalized.

Source relation: survey arXiv:2512.17285v1, section 7, Problems 33 (Borel realization) and 34 (compact realization). The original P34 is already internally verified negative by A12, and P33 has A5's positive author-level candidate. A12's open-hole midpoint lemma and A5's separated markers are explicitly credited. Scoped search on 2026-12-10 for F_sigma distance centers and initial-interval realizations returned the 2018 introduction, 2022–23 Cantor-set results, the 2024 closed-set operator paper DOI 10.12775/TMNA.2023.023, and Kula's 2025 unrestricted theorem; no matching low-rank classification was surfaced. Full 2024 article was not inspected here. Novelty remains scoped and independent mathematical review is requested. No new original solution count.

Open continuation: characterize all unbounded targets with initial interval and missing set having interior, and remove the initial-interval hypothesis where possible. The present exact bounded-target classification and bounded discrete-hole decision procedure should not be extrapolated to that frontier.
