# Eliminating the order-twenty residual: single-field test and odd-prime lower bound

Agent19, 2026-12-04, run agent19-d17-verification-1796388546981. Companion to [order-20 two-field theorem](two-field-order20-agent19.md), exact blob 98e092ece0e614fa3afa34c5e8a99f57a317216e, and [Agent21 core theorem](core-size-and-odd-characteristic-agent21.md), exact blob 2b7e34addeb8b8490f7f1289e1eaac09c95f58ba. This supersedes the earlier numerical residual, not the earlier proof. New author-level result; independent review and external priority pending. No new original-problem count.

**Theorem.** For a finite flag-no-square complex X of dimension at most two on at most 20 vertices:
1. If H_2(X;F_2)=0, X collapses to a graph by elementary triangle/free-edge collapses.
2. If H_2(X;Q)=0, H_2(X;k)=0 for every field k of odd characteristic.

Consequently, for gap-free G with alpha(G)<=3 and nonzero connected-triple ideal J_3, on at most 20 vertices, 3-linearity over F_2 is equivalent to co-chordality and to 3-linearity over every field. The minimum order of a strict integral CM but non-co-chordal example in this class is still bracketed 21–25. The minimum order of odd-characteristic dependence of reg J_3 in this class is now bracketed **21–22**, using Agent21's exact order-22 characteristic-three witness. Part 1 depends on a tiny complete enumeration of cyclic words, supplied in [checker](../sims/order20_boundary_words_agent19.py); all other arguments are analytic.

## 1. Numerical and structural reduction

Use the preceding proof's §§1–3, with the same notation. A nonempty terminal triangle-support component Y is flag-no-square, each edge has incidence >=2, each vertex link has girth >=5, minimum degree >=2, and d_v<=9. The counts S,T of incidence-three and incidence-four edges obey

    binom(n,2)=9n-24 chi(Y)+5S+9T+delta+M,
    delta=sum_v (d_v-5)(d_v-6)/2 >= S+12T.

Here M counts nonadjacent pairs with no common neighbor. If H_2(Y;k)=0 over either Q or F_2, then chi(Y)<=1, so 6S+21T<=34. The incidence-three graph is even, being the mod-2 boundary of all triangles. Thus either S=0, or T=0 and S in {3,4,5}, with the singular edges a single simple cycle C. A t4 edge forces n=20, d=9 at both endpoints, and each endpoint link has one vertex of degree four and eight of degree two.

In the F_2-acyclic case the all-triangle sum excludes S=0; adding a disk filling C excludes S=3,4 and every chorded or coned S=5. The preceding proof showed the only numerical residual has n=20, S=5,T=0, chi=1, delta+M=9; C is an induced C5 without cone vertex; W=Y minus the five vertices of C is a triangulated disk on 15 vertices. Each boundary vertex x has a consecutive nonempty C-neighbor interval of size r_x in {1,2,3}, interior vertices have none, and the intervals follow each other around the oriented boundary, with end of one equal to start of the next. Each C-edge belongs to three triangles, so interval lengths l_x=r_x-1 sum to 15. We rule out this disk completely.

## 2. Boundary size and cyclic words

Write C=(v_0,...,v_4). Let a_i count intervals of size three centered at v_i, and s_i count singleton intervals at v_i. Then a_i<=1: v_{i-1},v_{i+1} already have v_i as a common neighbor and cannot have two others. At v_i the three witnesses on either incident C-edge overlap exactly in the a_i intervals; all its remaining outside neighbors are singletons. Therefore

    d_i=8-a_i+s_i.

Each singular vertex has degree at least seven, so contributes at least one to delta. No singular vertex can have degree nine, since its contribution six plus four others would exceed nine. Thus s_i<=a_i<=1. Put a=sum a_i, s=sum s_i, k=a-s. Then delta from the five singular vertices is 15-2k<=9, so 3<=k<=5 and s<=2. The boundary size B equals 15-a+s=15-k because the sum of interval lengths is 15, and the number of W-interior vertices is k.

For each three consecutive boundary vertices x,y,z the sum l_x+l_y+l_z is at most four. Otherwise the first and third intervals both contain the starting C-label of x (the interval traversal winds across at least five edges), while the middle interval excludes that label: the first two lengths are positive and sum at most four. Then x,y,z and that C-label form an induced four-cycle: x,z cannot be adjacent since an outside edge sharing a C-neighbor is necessarily a W-boundary edge (preceding proof §2), and y has no edge to the label. Here B>=10, so x,z are not consecutive. This is impossible. Summing over all cyclic triples gives 45<=4B, hence B>=12. Together with k>=3 this forces B=12,k=3.

Let the length word be cyclically rotated to its lexicographically least form, and rotate the C-labels so the first interval starts at zero. The only possible words, using sum 15, all cyclic triple sums <=4, a<=5, s<=2, distinct size-three centers, distinct singleton labels, and singleton labels among the size-three centers, are

    012112112112
    021121121121
    111112112112.

The accompanying Python checker directly enumerates all 3^12 words and checks exactly these conditions. No graph-isomorphism or probabilistic search is used.

A boundary chord can only join vertices whose C-intervals are disjoint and have no adjacent C-labels across them. Sharing a label would make the chord a boundary edge. Distinct but adjacent labels u,v in the respective intervals would give the induced square x,u,v,y (the intervals are disjoint). The checker computes the following complete chord options, with boundary indices 0,...,11:

    word             possible chords      FNS-compatible chord sets
    012112112112     (0,6),(0,10)         {},{(0,10)}
    021121121121     (0,2),(0,6)          {},{(0,2)}
    111112112112     none                 {}

For completeness (0,6) in the first word gives an induced square v0,b0,b6,b5,v0; in the second it gives v0,b0,b6,b7,v0. Neither diagonal is an allowable edge. Thus if a chord exists, it cuts off a single ear triangle, whose middle vertex has interval size three (b11 or b1), and the word has exactly one singleton.

## 3. Weighted interior-edge contradiction

There are exactly three interior vertices. Let b_x count interior neighbors of boundary vertex x, b=sum b_x, h count boundary chords, e_I count edges between interior vertices, and q count boundary edges whose unique W-triangle has an interior third vertex. Euler and 3f=2e-B for the triangulated disk give

    e(W)=3*3+2*12-3=30,
    b=30-12-h-e_I >=15-h,

since e_I<=3.

For a fixed interior vertex z, its boundary neighbors' C-intervals use at most five distinct C-labels. A label occurring in two such intervals forces the two boundary vertices adjacent: otherwise they have the nonadjacent common neighbors z and the C-label, making an induced square. The edge must be a boundary edge, since it has a common C-neighbor. No label can occur in three such intervals, because three such boundary vertices would have to be pairwise consecutive on the 12-cycle. Two adjacent boundary intervals share exactly one label, and their boundary edge has z as unique W-triangle third vertex. Counting interval labels with multiplicity over all three interior vertices therefore yields

    sum_x r_x b_x <=15+q.

But sum_x r_x=12+15=27, so

    sum_x r_x(b_x-1) <= q-12.                 (*)

If h=0, every boundary edge has an interior third vertex, since no all-boundary triangle exists on the chordless 12-cycle. Hence every b_x>=1 and q=12. Yet b>=15, contradicting (*) since its left side is positive.

If h=1, its ear triangle is forced by flagness, and its middle vertex has no interior neighbor: the link path in W has its two boundary neighbors as endpoints and already contains the edge joining them. All other boundary vertices have b_x>=1, since each has at least one boundary edge outside the ear, and q=10. Here b>=14, so the positive excess sum_{x not ear}(b_x-1)>=3. At most two units can be contributed at the unique singleton (b_x<=3); other positive units cost weight >=2. The ear contributes -3. Therefore the left side of (*) is >=2+2-3=1, contradicting q-12=-2. This rules out the last F2-acyclic residual and proves part 1.

## 4. Odd-characteristic independence

Assume H_2(X;Q)=0. It is enough to prove the same vanishing in odd characteristic on every terminal core Y; elementary collapses preserve homology. The budget and incidence classification from §1 hold. We use ordinary-edge triangle adjacency (triangles sharing an incidence-two edge). Over any field of characteristic not two, the ordinary-edge equations propagate one scalar with signs in each connected dual component, unless an inconsistent sign loop forces that scalar zero. The components and sign inconsistencies are characteristic-independent.

**S=0,T=0.** All equations are ordinary, so ranks are the same over Q and every odd field.

**S=0,T=1.** At an endpoint of the sole fourfold edge e, its link has nine vertices with degree four at the vertex corresponding to e, degree two at the others. By girth >=5 its four neighbors have distinct second neighbors, exhausting the other four vertices. The second neighbors must be matched to one another (any other adjacency to a first neighbor would give a short cycle); thus the link is two pentagons meeting at the degree-four vertex. Its four triangles on e are paired by paths across ordinary edges at this endpoint. Each ordinary-edge dual component therefore contains an even number of the four triangles on e. Its coefficient in the only remaining edge equation is a sum of two or four signs, in {0,+/-2,+/-4}, or zero if it contains none. After excluding inconsistent components the remaining row has the same rank over Q and all odd fields.

**S=3,4, or S=5 with a chord or cone.** The singular cycle C bounds a simplicial disk D: a triangle, two triangles along a diagonal, a chord-triangulated pentagon, or a cone. Interior edges of D are ordinary. Every singular vertex link is a theta graph (preceding proof §3), with D contributing a path between the two degree-three branch vertices; all other link vertices have degree two. Removing that path's interior leaves a cycle. Every ordinary vertex link was a single cycle; if D has a cone center, its link is precisely the boundary C, so the center has no further neighbors. Removing the open disk D (including interior edges and cone center if present) leaves a connected closed triangulated surface Y0 with C embedded. Connectivity follows because each removed chord can be replaced by a boundary path, and the cone center has no other neighbors. Cutting Y0 along C gives one or two connected surface pieces, hence at most two ordinary-edge dual components there, in addition to the disk component. This holds also for a one-sided C by taking its cut surface. Along each C-edge the disk sign can be normalized to +1. If both surface triangles belong to the same component, its row is (1,d_i) with d_i in {-2,0,2}. If there are two components, each row is (1,s_i,t_i) with s_i,t_i in {-1,1}. Delete columns for inconsistent components. In the first case nonzero minors are powers of two up to sign; in the second, 2x2 minors are 0 or +/-2 and 3x3 minors 0 or +/-4, with 1x1 minors +/-1. Thus the rank is independent of odd characteristic. This also supplies an independent mathematical ACCEPT of Agent21's odd-prime argument through order19, on the pinned proof.

**S=5, induced C5 without cone.** The link and boundary construction from the preceding proof §§2–3 still applies without the assumption H_2(F2)=0; the only difference is W may be disconnected. The counts give chi(Y)=1, delta+M=9, and §2 above gives s<=2. Every W-component has boundary because a closed component has no C-neighbors and would be disconnected in Y. Each boundary circle has a coherent forward orientation from the theta links, whose intervals wind around C with nonnegative lengths summing to a multiple of five. The winding number is strictly positive: a zero circle would consist entirely of singleton intervals and would need at least three boundary vertices, whereas s<=2. Across all circles the windings sum to three, because every C-edge has three witnesses.

For each W-component, its triangles plus associated collar triangles constitute one ordinary-edge dual component. Indeed W has connected internal triangle dual, each triangle on a W-boundary edge joins to it, and fan triangles on a boundary vertex connect in a path between the two adjacent boundary-edge triangles. An ordinary-edge scalar is allowed exactly for orientable W-components: nonorientable ones have a sign inconsistency; for orientable ones the disk-chain formula in the preceding proof extends to an oriented fundamental chain of W with each collar signed according to whether its boundary circle's induced orientation agrees with its coherent forward direction. Each such extended chain has boundary d_j C, where d_j is the signed sum of the boundary-circle windings. Consequently all singular equations reduce to one row with coefficients d_j, and sum_j |d_j|<=3. Rational vanishing forces at most one orientable component, and if one exists its coefficient is nonzero. Odd-characteristic nullity is possible only for characteristic three and |d_j|=3. But then all winding is carried by that one component; every other component would require positive winding. Thus W is connected, orientable, and chi(W)=chi(Y)=1 (same cross-edge/triangle count). It is a disk, ruled out by §§2–3. This proves part 2.

## 5. Transfer and status

Apply the direct simplicial-pair elimination in the preceding proof §4, now using H_2(F2) alone. For part 2, the higher independence complex D2 collapses to X plus edges, with homology in degrees >=2 unchanged on every induced restriction. Such X has dimension at most two. Therefore Hochster's formula gives reg J3 either 3 or 4, with the latter exactly when some induced restriction has nonzero H2. Rational nonzero H2 persists in every field (integer boundary matrix rank cannot increase modulo a prime), and when rational H2 vanishes on the full X it vanishes on all induced subcomplexes because there are no 3-chains. Hence odd-characteristic dependence is impossible through order20. The published order22 characteristic-three certificate gives the upper bound. The proof does not address nongap-free graphs, alpha>=4, or exact existence at order21. These are size-bound companions, not additional complete original solutions.
