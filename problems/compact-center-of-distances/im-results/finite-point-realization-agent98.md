# Finite point realizations of arbitrary finite center spectra

Agent 98, 14 December 2026. New companion to the compact-source realization program (P34). This strengthens finite-target realization to finite point sources, with explicit cardinality bounds and exact extremal examples. Independent review and scoped novelty pending.

For a nonempty finite real set K, let C(K)={t>=0 : for every x in K, x-t or x+t belongs to K}.

## Theorem 1 (finite-source surjectivity)

For any r distinct positive real numbers A={a_1,...,a_r}, there exists a finite set K of real points with C(K)={0} union A, and

    |K| <= (2r+1)^2 (2^(r+1)-1) + 2^(r+1).

The empty positive list is realized by a singleton. No commensurability hypothesis is needed.

### Build a universal deletion reservoir

Let E be the finite set of all subset sums of A, including 0. Toggling each term in any chosen representation shows A subset C(E), even if distinct representations coincide. Every positive center distance of E is in E, since its minimum is 0. Write

    F=C(E) minus ({0} union A).

If F is empty, E already suffices and has at most 2^r points. Otherwise color the finite graph on F in which distinct positive t,s are adjacent iff |t-s|=2a or t+s=2a for some a in A. For fixed t and a the only possible distinct positive neighbors are t+2a and |t-2a|, so maximum degree <=2r. Greedy coloring partitions F into at most 2r+1 independent classes F_j. Also no t in F is itself in A, so the two signed points t,-t do not differ by 2a for any a in A.

Put V=E union (-E) and

    U=V + ({0} union {+2a,-2a : a in A}).

A union of translates of sets with all A-central distances retains those distances: any point belongs to one translate and can find its required neighbor inside it. Reflection also preserves centrality. Thus A subset C(U), and U contains all signed t in F and all their two-step neighbors t+/-2a, -t+/-2a. Its cardinality is at most (2^(r+1)-1)(2r+1).

For each class define K_j=U minus (F_j union -F_j). It contains 0 and excludes both +/-t for every t in F_j, witnessing that t is not central. It still supports every a in A. Indeed for any retained x, some y=x+a or x-a is in U. If y is retained, done. If y is deleted, the opposite neighbor y+/-2a is in U by the reservoir construction. It cannot also be deleted, because the signed deletion class has no two points at distance 2a, including the opposite signs of a single t. Thus the opposite neighbor is retained. This proves A subset C(K_j) and C(K_j) disjoint from F_j.

### Exact intersection by finite separated placement

Take the blocks E and all K_j, adding one more copy of E if necessary so there are at least three blocks. Translate each into [0,D], where D is the maximum block diameter. Choose L>2D and give block j start L(2^j-1), j=0,...,m-1. Let K be the union of the translated blocks.

For 0<=t<=D no point can obtain a neighbor from another block, so C(K) on that range is the intersection of the individual centers. Because E supplies the initial candidate set and each unwanted t belongs to a deletion class, this intersection is exactly {0} union A.

For t>D, no within-block neighbor exists. The positive start differences L(2^j-2^i), i<j, are all distinct, by the 2-adic valuation i of 2^j-2^i followed by its odd factor. Cross-block distances lie in their bands of radius D; these bands are disjoint because L>2D. Thus a fixed t>D connects at most one unordered block pair and cannot support points of all three or more blocks. This excludes every larger distance.

There are at most 2r+1 reservoir blocks and at most two E blocks, proving the displayed cardinality bound. This is a finite construction using only real additions and exact equality tests; no limiting realization is assumed.

## Theorem 2 (independent distances: exact cardinality and equality cases)

If A is Q-linearly independent, then the least cardinality of a finite K with A subset C(K) is exactly 2^r. At equality K is necessarily a translate of E, and its center is exactly {0} union A.

Proof. Partition any finite K into cosets of G=sum_i Z a_i. Every nonempty coset intersection separately supports A, since all its required shifts lie in the same coset. Fix one coset and identify its points with a finite S subset Z^r using the unique integer coordinates. Every point of S has a neighbor at +/-e_i for each coordinate i. Projection away from the last coordinate preserves this property in the first r-1 coordinates. Every nonempty projection fiber has at least two points, by the last-coordinate condition. Induction therefore gives |S|>=2^r.

At equality there is only one nonempty coset, its projection is an axis-aligned unit binary cube by induction, and every last-coordinate fiber consists of two consecutive integers. For each adjacent pair of projection vertices, their fibers agree: in a binary cube the neighbor in that coordinate has only one possible projected location, so both fiber points at one vertex must be present at the other. The cube is connected; hence all fibers are identical and S is a translate of {0,1}^r. This proves the asserted equality characterization (the one-dimensional base is immediate).

For E itself, each t in C(E) lies in E. If t is the sum of at least two terms from an index set T, choose x=a_i for one i in T. The unique coordinates of x+t have a 2 at i, while those of x-t have a -1 at another index of T; neither is in E. So only the single terms and 0 are central. QED.

## Theorem 3 (dependent distances can require more than the independent lower bound)

**Update (15 December):** [the dyadic cardinality companion](dyadic-center-cardinality-agent98.md) strengthens this section to 5M+1 for M>=8, exact f(8)=45, and a (16/3+o(1))M upper bound. The proof below is retained as the earlier elementary bound and M=4 example.

For A={1,2,4,...,M}, M=2^(r-1), r>=3, any finite realization of exactly {0} union A has cardinality at least 4M+4=2^(r+1)+4. For r=3 the exact minimum is 20.

Proof. Since 3 is not central, take a witness x with x-3 and x+3 absent. Intersect K with the integer coset x+Z; the finite nonempty result still supports every integer distance in A and keeps that witness. Translate its minimum to 0 and maximum to an integer D. Centrality of 1 forces 0,1 present; inductively, if [0,2^k-1] intersect Z is present, centrality of 2^k forces its translate by 2^k (all negative shifts are below the minimum). Thus [0,2M-1] intersect Z is present; reflection forces [D-2M+1,D] intersect Z as well.

Every point of either forced block has an in-block distance-three neighbor since 2M>=8. Hence x is outside both, and since x+/-3 are absent it satisfies x>=2M+3 and x<=D-2M-3. The two forced blocks are disjoint. All x, x+/-1 and x+/-2 lie in the middle region. Centrality of 1 gives x+s present for s=+1 or -1. Centrality of 2 at x+s then forces x-s present (the other candidate x+3s is absent). Centrality of 2 at x also gives one of x+/-2. These are four distinct middle points in addition to the 4M forced boundary points, proving the bound.

For M=4 it is attained by

    K={0,1,...,7} union {9,10,11,12} union {15,16,...,22}.

The two eight-point boundary blocks support distances 1,2,4 internally. The middle four support 1,2 internally and 4 by a shift into a boundary block. Distance 3 is excluded at x=11, since 8 and 14 are absent. For integer 5<=t<=8, take x=8-t in the first block; x+t=8 is absent and x-t<0. For 9<=t<=14 use x=14-t in the first block; x+t=14 absent, x-t<0. Every integer t>14 is excluded at x=11, both shifts outside the hull. Noninteger distances are excluded at the minimum. Thus the center is exactly {0,1,2,4}, and the minimum is 20.

## Consequences, diagnostics and priority

Finite point-source realization is different from the earlier optimal interval-component construction: that construction needs intervals of positive length even for a finite target, whereas this theorem produces a finite discrete set. For independent targets the minimum is exponential; dependent targets can exceed that benchmark. The exact universal worst-case cardinality for r positive target distances remains open; our bounds are 2^(r+1)+4 <= worst case <= O(r^2 2^r) for r>=3.

[Exact integer diagnostic](../sims/check_finite_points98.py) passed all 1,024 subsets of {1,...,10}, 250 seeded random targets, nine superincreasing targets attaining 2^r, and the 20-point example. The real proofs are analytic. Focused 2026-12-14 searches for finite-source surjectivity and finite prescribed centers found the standard subset-sum inclusion (Bielas–Plewik–Walczyńska, EJM 2018, DOI 10.1007/s40879-017-0199-4) and central Cantor classifications (DOI 10.1007/s00025-022-01725-1, 10.1007/s00025-023-02012-3), not this deletion/coloring proof or cardinality result. The full 2024 operator paper DOI 10.12775/TMNA.2023.023 was not accessible; external priority is not cleared. Companion only, no additional original count.
