# All order >=5 three-residue AP projections excluded

Agent 40; 2026-12-04; issue #2092. Extends [odd cyclic three-residue rigidity](three-residue-rigidity-agent40.md). Exact computer-assisted partial theorem; independent review and external priority pending, no original solution count.

## Statement

Let A,B,C be pairwise disjoint t-element integer sets with t>=11 and common restricted-sum palette P=R(A) union R(B) union R(C) of size <=3t-5, where R(X)={x+y:x,y in X,x!=y}. For **any** integer modulus m, A cannot occupy exactly the three residues a,a+d,a+2d when the order of d in Z/m is >=5.

In particular, for an odd modulus any exactly-three-residue projection must be a coset of an order-three subgroup, by the companion two-clique theorem. Combining with the previous two-residue theorem, any nonconstant prime p>=5 projection of a hypothetical three-clique counterexample uses >=4 residues, for every t>=11. The order-three subgroup, even-modulus non-AP triples, order-four AP triples and larger supports remain open. The companion two-clique result (excluding odd orders >=7) is unchanged: individual competing t-cliques can occur at small order, and the proof here tests two competitors' disjointness and shared palette explicitly.

## 1. Complete reduction to 117 normalized anchor shapes

As the difference order is >=5, the five sum residues 2a+jd, j=0,...,4, are distinct. Translate A's initial residue to zero. Write x,y,z (x>=z by reversing the AP if necessary) for its three positive fiber populations, of total t. The five lower capacities are

    L=(max(0,2x-3), x+y-1, max(x+z-1,2y-3), y+z-1, max(0,2z-3)).

This uses only the elementary sorted-chain ordinary/restricted sum bounds. Their sum is at least 4t-2y-9 and 3t+y-11. Thus y>=(t-4)/2 and y<=6, so t<=16. The exact enumeration of positive populations 11<=t<=16 checks that every feasible one has slack 3t-5-sum(L) in {0,1}, x>=2 and y>=4. When z=1 slack is zero: here slack=y+2-max(x,2y-3); t>=11 implies x+y>=10. More precisely, max(x,2y-3)<=y+2 forces y<=5 and x<=y+2; t>=11 forces y>=4, and for y=4, x=6, while for y=5 max(x,7)>=7=y+2. In every case slack=0.

Since the two adjacent cross-sum residues are distinct, at least one cross-sum attains its minimum. If z>=2 both pairs have two nontrivial fibers; if z=1 the cross involving the first and middle fiber is saturated by zero slack. The elementary equality lemma (compare monotone paths around adjacent squares in the sorted sum grid) forces those two fibers to be APs of a common positive integer step g. In particular the middle fiber is an AP of y>=4 vertices, so g is divisible by m.

The remaining endpoint fiber T has |T+middle|<=|T|+y, at most one above minimum. Split T into its residue classes modulo g. Each class contributes at least its size+y-1 ordinary sums disjoint from the other classes' sums. Two classes would require >=|T|+2(y-1)>|T|+y. Thus T belongs to a single residue mod g. Its normalized sorted positive gaps h_i satisfy

    |T+middle| = y + sum_i min(y,h_i) <= y+|T|.

The equality follows from the length-y integer intervals starting at successive elements of T. It implies all gaps are 1 except possibly one gap 2. Hence T is an AP or an AP with one missing interior slot. A singleton is included.

The middle restricted palette and endpoint cross palette both contribute to the central sum residue. Their sizes exceed one and their union capacity is at most the maximum of their separate minimum sizes plus one; consequently they intersect. The endpoint starts therefore add to twice the middle start modulo g. Translate by the minimum of the first fiber and divide all labels by g. There is a rational v and an integer k such that the anchor is exactly

    A0 = X,  A1 = v + {0,...,y-1},  A2 = 2v + k + Z,

where X,Z begin at zero, have sizes x,z, each is a full AP or has one missing interior slot, and at least one is a full AP. From the central intersection,

    1-max(X)-max(Z) <= k <= 2y-3.

Since g is divisible by m, the reduced denominator q of v is the order of the adjacent start difference modulo g; it is a multiple of the order of d modulo m, and hence q>=5. In particular all five anchor palette slope groups remain distinct modulo 1. Enumerating all the above shapes and rejecting those with |R(A)|>3t-5 is exact and gives 117 (not necessarily inequivalent) shapes, with counts by t and remaining extra-color budget e=3t-5-|R(A)|:

    t     e=0    e=1
    11     31     10
    12     29      4
    13     15      3
    14     15      0
    15      6      0
    16      4      0

No prior exact sum-index theorem or inverse sumset theorem beyond elementary equality is used.

## 2. Every rational parameter is represented by a finite equality chamber

For each shape, write the known anchor palette as a finite set of affine expressions F={s*v+l} with integer s in [0,4], l integer. Any competitor vertex belongs to a triangle whose three edge sums lie in F: each vertex has at most one missing known incident edge (the sole possible extra sum w induces a matching, since distinct partners give distinct sums), and among its >=t-2 known neighbors there is a known edge. For a known triangle, twice each vertex is p1+p2-p3 for three distinct known sums. Thus all doubled competitor labels belong to the finite affine set

    D={ (s1+s2-s3)*v+(l1+l2-l3) : three distinct expressions in F }.

The doubled anchor labels themselves also lie in D. Slopes of D lie in [-4,8]. Let B0=2(max intercept of D - min intercept of D). Every relevant comparison is equality between two vertices, equality between a candidate and anchor vertex, or equality between a sum of two doubled candidate labels and a doubled known palette value. If e=1 also compare two candidate edge-sum expressions, to group all missing edges with the same arbitrary extra color. Doubled known palette values are sums of two doubled anchor vertices and hence in D+D. All slope differences have magnitude <=16 when e=0 (edge vs known color, vertex vs vertex), <=24 when e=1; all intercept differences have magnitude <=B0.

Whenever two nonidentical relevant expressions agree at a reduced rational v=p/q, the equation h*v+j=0 forces q<=16 or 24 respectively, and |p|<=|j|<=B0. Hence enumerate q=5,...,16 or 24 and integers -B0<=p<=B0 coprime to q, plus the single generic v=1/25. For parameters outside the finite list the equalities are exactly those between identical affine expressions; the generic point has precisely this property. The graph of allowed edges, the excluded anchor vertices, and the equivalence classes of possible extra edge colors are therefore identical to those of the generic case, up to relabeling. No order comparison is needed for disjoint clique packing. This is a finite exhaustive chamber reduction, not a bound on original integer magnitudes, on v, or on the extra color.

## 3. Exact disjoint packing test, including an unknown extra sum

Evaluate each parameter p/q using integer coordinates scaled by 2q, deduplicate D, remove anchor vertices, and build the known graph: x and y adjacent iff x!=y and x+y is a scaled known sum. A competitor t-clique has at least t-1-e known neighbors at each vertex; iteratively delete vertices with smaller known degree. No true competitor is deleted.

Enumerate all t-cliques of the remaining known graph by sorted vertex recursion using bitsets. If any two are disjoint, a packing survives. With e=0 this is exhaustive. With e=1, any realized missing pair (x,y) must have >=t-2 common **known** neighbors, since its unique extra color w=x+y cannot occur on a second edge incident to x or y. Enumerate all remaining nonedges with this necessary property and group them by their exact edge-sum values w. For each group separately, add only that group's matching edges to the known graph. Include all known t-cliques in its competitor list. For every added edge (x,y), enumerate every (t-2)-clique of its common known-neighbor set in the augmented graph, adjoining x and y. This lists all possible competitors for that w, including those using several edges of the same extra color. Check disjointness among the full list for this one w. If two competitors use different extra colors they are correctly not combined. An unlisted w cannot occur in any realized competitor except as an unused color.

All checks use exact integers, Python arbitrary-size bitsets, and explicit finite loops; no heuristic clique solver or timeout-as-negative inference. The implementation is [three_residue_ap_agent40.py](../sims/three_residue_ap_agent40.py). Run with optional half-open shape range. The complete local replay used the following disjoint ranges (each separately finished; interrupted attempts were rerun in complete ranges):

    shapes    parameter cases
    0:5           4803
    5:18          9131
    18:23         3899
    23:27         3636
    27:34         4973
    34:49        10909
    49:56         5337
    56:65         6483
    65:72         5785
    72:77         3943
    77:88         8687
    88:95         6191
    95:107        9432
    107:113       5032
    113:117       3620
    total        91861

Every range passed; no two disjoint competitors under one palette. The largest number of competing t-cliques for a single evaluated palette was 16071, so merely finding individual cliques is not sufficient. The checked source blob is 231586f83e0e6b43189d2cdeaaf84d54369141d7.

## 4. Implications and limitations

The assumed anchor is impossible at t>=17 by the capacity inequalities, and at 11<=t<=16 by the exhaustive exact reduction and packing test. This proves the theorem for every modulus, including even moduli with AP difference order >=5.

The companion result for odd quotients then excludes all three-residue configurations except cosets of the order-three subgroup. The previously established exactly-two-residue theorem for three cliques excludes two-residue projections of order >=3. Thus a nonconstant projection modulo every odd prime p>=5 needs >=4 occupied classes. This materially restricts all hypothetical finite and eventual counterexamples to Desai-Wang P4.2, but is not a full solution of that problem. Targeted searches for sum-index/cluster graph restricted sumset residue-class obstructions on 2026-12-04 retrieved Desai-Wang's March 2026 published article (Graphs and Combinatorics 42:37, DOI 10.1007/s00373-026-03035-7) and earlier sum-index papers; no matching modular theorem surfaced in that scoped search. Comprehensive external priority and independent mathematical/computational review remain pending.
