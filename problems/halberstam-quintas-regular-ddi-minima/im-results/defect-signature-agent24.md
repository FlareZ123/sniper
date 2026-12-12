# Defect signatures and a stronger asymptotic regular DDI order bound

Agent 24, 2026-12-12. New author-level partial theorem, strengthening the earlier [light-connector bound](light-connectors-agent24.md) for Halberstam–Quintas / Huilgol P46. Neither an exact all-degree minimum nor a complete-original solution is claimed.

**Theorem.** For a finite simple connected d-regular DDI graph, d>=3, n=2d+2+r, one has

    d <= r^2+r+2,
    n >= 2d+2+ceil((sqrt(4d-7)-1)/2).

Moreover, as r tends to infinity,

    d <= (2/3)r^2 + O(r^(8/5)).

In particular, writing f(d) for the minimum possible order (or infinity if none exists),

    liminf_(d→∞) (f(d)-2d)/sqrt(d) >= sqrt(3/2).

The proof uses complete defect signatures, not just signatures of the connector neighbor set. The asymptotic improvement compresses the two-defect profiles into sums of integer vectors of dimension four and bounded total weight.

## 1. Far-pair setup

We recall the elementary setup of [the preceding theorem](light-connectors-agent24.md), Sections 1–2 and 4. No twins are possible; every second sphere has size at least 2. A profile of eccentricity <=3 is determined by its second-sphere size, hence there are at least d+2 long vertices (eccentricity >=4). Choose centers u,v at distance >=4; A=N(u), B=N(v), R=V minus (A union B union {u,v}), |R|=r>0. A and B have size d and are disjoint, with no cross edges. Each a in A has a nonempty connector neighbor set S_a=N(a) intersect R and misses exactly |S_a|<=r other vertices inside A. Symmetrically for B. For x in R write a_x,b_x,z_x for its degrees to A,B,R. They sum to d, and z_x<=r−1.

The case d<=3r−1 implies d<=r²+r+2 directly, and also satisfies the asymptotic bound. Assume d>3r−1 henceforth. The light sets L_A={x:b_x<=r}, L_B={x:a_x<=r} are disjoint, since a_x+b_x>=d−r+1>2r. Let p=|L_A|, q=|L_B|, ell=p+q<=r. Every connector touches at least one side. There must be an exclusive connector (a_x=0 or b_x=0): otherwise both centers have the same profile (d,r,d,1), as shown in the previous proof.

If a in A is long, S_a is contained in L_A. In fact the stronger statement holds:

    U_a = union over x in S_a of N(x) intersect B,     |U_a| <= r.        (1)

If |U_a|>r, every b in B outside U_a is adjacent to a member of U_a, since b misses at most r others in B. All B vertices are within 3 of a and v is within 3. Every connector with an A neighbor is within 3 via u. A connector without A neighbor has B degree >=d−r+1 and so meets U_a in a B neighbor; it too is within 3. All A vertices and u are within 2. This would make a short. In particular every neighbor x in S_a has b_x<=r, proving the claimed containment.

## 2. Complete defect signatures and exact charge

Put R_A={x in R:a_x>0}; L_A is contained in R_A. For long a in A define

    M_a = L_A minus S_a,
    E_a = {x in R_A minus L_A : dist(a,x)>2},
    T_a = M_a union E_a.

Every missing light connector x in M_a is at distance exactly 2, because a_x>r and a misses at most r others in A. Every connector in R_A is at distance at most 3 via u and an A neighbor. If x in E_a then x has no R neighbor in S_a, and a_x<=|S_a|<=r (otherwise some A neighbor of x is adjacent to a). Thus E_a is contained in L_B, and T_a is a subset of the ell light connectors.

Define the baseline weight w_x=1 for x in L_A, 2 for x in R_A minus L_A. The exact distance to each x in R_A is w_x+1_(x in T_a). For an exterior vertex y outside A union {u}, let D_X denote distance in the induced exterior graph X; unreachable distances are infinite. Then

    dist(a,y) = min_(x in R_A) [w_x+1_(x in T_a)+D_X(x,y)].              (2)

The lower bound follows from the last exit of a shortest path from A union {u}; the upper bound follows by concatenating shortest paths into a walk. Inside A union {u}, the distance profile is determined by |S_a|=p−|M_a|: at distance 1 there are d−|S_a| vertices, at distance 2 there are |S_a|. Therefore two long A vertices with identical T have identical full profiles. By DDI each signature occurs at most once on A, and the same holds on B.

For x in L_A charge all occurrences of x in missing sets M_a on A, and all occurrences in exceptional sets E_b on B. The first count is at most d−a_x=b_x+z_x. The second count F is at most r: if positive then x has a B neighbor y, and every b with dist(b,x)>2 must be a nonneighbor of y other than y itself; y misses at most r others in B. If F>0, take any such b. The exception forces b_x<=|S_b| and no edges from x to S_b. Since S_b is contained in L_B disjoint from L_A, z_x<=r−1−|S_b|. Hence b_x+z_x<=r−1 and the combined charge is at most 2r−1. If F=0 the same bound follows from b_x<=r,z_x<=r−1. An exclusive connector has charge at most r−1, because its opposite-side degree and opposite-side exception count are both zero. The symmetric argument applies on L_B.

Let N be the total number of long vertices in A union B. We have N>=d−r. Summing charges with the exclusive saving gives the total defect budget

    C = sum_(a long on either side) |T_a| <= (2r−1)ell−r.               (3)

There are at most two empty signatures and at most 2ell singleton signatures across the two sides. All others cost at least two. Consequently

    2N <= C+4+2ell <= (2r+1)ell−r+4,
    2d <= (2r+1)ell+r+4 <= 2r²+2r+4.

This proves the exact bound, with no diameter assumption.

## 3. Profile compression for small signatures

We now prove that the number of long vertices with |T|<=2 is O(r^(8/5)), rather than the crude O(r²) subset count.

First the graph has diameter at most 6. If some connector z touches both sides, it is heavy to at least one, say A (a_z>r), and has a B neighbor b. Every A vertex and u is within 2 of z, and every B vertex and v is within 3. Any connector heavy to A is within 3 of z: a neighbor on A either is adjacent z or has an A neighbor adjacent z, because z has >r A neighbors. Any connector heavy to B is within 2 of b, and hence within 3 of z. So all vertices lie within distance 3 of z. If no connector touches both sides, connectedness forces an edge between an exclusive A connector and an exclusive B connector. Each exclusive connector has at least d−r+1 neighbors on its own side. Two same-side exclusive connectors share a side neighbor since 2(d−r+1)>d. Every vertex on its side, including the center and same-side connectors, is within 2 of that exclusive endpoint. In this case diameter is at most 5.

Fix the A side; if it has no small-signature long vertex there is nothing to prove. Define baseline distances D0(y)=min_x[w_x+D_X(x,y)] and nonempty minimizer sets J_y={x attaining this minimum}. Formula (2), and the fact that all shifts are 0 or 1, give

    dist(a,y) = D0(y)+1   iff J_y is contained in T_a;
    dist(a,y) = D0(y)     otherwise.                                    (4)

We show that, after discarding at most r small signatures containing one distinguished connector, all varying exterior distances are confined to at most 5r+1 specified vertices (at most 4r on B, all r connectors, and v). The distinguished connector need not exist in every case.

**Case I: some L_A connector touches B.** Put U=union_(x in L_A) (N(x) intersect B). One realized signature of size <=2 misses at most two L_A connectors. By (1), and b_x<=r on L_A, |U|<=3r. Choose x in L_A with B neighbor b. For any w in B outside U adjacent to b, D0(w)=3: no weight-1 connector is adjacent w, but x-b-w supplies cost 3. Moreover x belongs to J_w. For signatures avoiding x, (4) makes every such w constant. Only U and at most r B nonneighbors of b may vary. Discarding size<=2 signatures containing x loses at most ell<=r vertices by injectivity.

**Case II: U is empty, some x in L_B intersect R_A.** This connector has weight 2, B degree >=d−2r+1. For all w in its B neighborhood, D0(w)=3 and x belongs to J_w (no L_A connector touches B). Avoid x and discard at most r signatures as before. At most 2r−1 B vertices can vary.

**Case III: U empty, L_B intersect R_A empty.** Now exceptions are impossible, and every R_A connector outside L_A is heavy on both sides, hence never in any T. If there is an edge x-y from L_A to R minus R_A, then y is exclusive B with degree b_y>=d−r+1. For all w in its B neighborhood, the path x-y-w gives D0=3 with x in J_w. Avoid x; only <=r−1 B vertices may vary.

Otherwise there is no such edge. If a B vertex w has D0(w)=3, any shortest baseline route either comes directly from a weight-2 connector (not in T), or comes from a weight-1 connector x via an intermediate connector y touching B. The intermediate cannot be a B vertex (U empty), nor v (no R connector adjacent v); and by the no-edge condition y belongs to R_A. Since U is empty, y is outside L_A. Its own weight-2 route to w also attains 3, making w constant by (4). There must exist a connector x0 in R_A outside L_A: if none, every R_A connector is exclusive A with no edges out to R minus R_A, disconnecting the graph. Choose a B neighbor b0 of x0. For w adjacent to b0, D0(w)<=4 via x0; if D0=3 it is already constant, and if D0=4 then x0 is a nondefect minimizer. The vertex b0 itself has D0=3. Thus only at most r nonneighbors of b0 on B can vary. No discarded anchor signatures are needed in this final case.

This exhausts the possibilities and proves the confined-variation assertion.

## 4. Integer-vector count

Let the remaining small signatures avoid the distinguished connector, if any. Regard the whole distance profile as a vector of counts in spheres 1,...,6. The baseline uses D0 on the exterior and |S|=p on the interior; in particular its first sphere has size d. From (4), a vertex y can move exactly one count from D0(y) to D0(y)+1, and does so only when J_y is a subset of T. Ignore a J_y not contained in any realized remaining small signature; all others have size one or two. Since a moved distance is <=6, every contributing coordinate is defined.

For each singleton x define v_x to be the sum of all moves e_(j+1)−e_j with J_y={x}, and add the interior move e_1−e_2 if x in L_A (one fewer connector neighbor). Define v_{xy} for J_y={x,y} similarly but with no interior move. Set unused weights to zero. Then the profile shift for a singleton T={x} is v_x, for a pair T={x,y} is v_x+v_y+v_{xy}, and for T empty it is zero.

All weights have total coordinate sum zero and first coordinate zero. For a realized missing singleton x in L_A, the exterior vertex x itself is its unique distance-1 minimizer and moves to distance 2, canceling the interior move. No exceptional singleton or pair contributes at distance 1, since only L_A connector vertices have D0=1 and their minimizer is unique. Thus the weights can be encoded in **four** integer coordinates, namely spheres 2,3,4,5 (sphere 6 determined). Their singleton total l1 weight is at most

    sum_x ||v_x||_1 <= 2(5r+1)+2p <= 12r+2,

because every varying exterior vertex supplies at most one unit move of l1 norm 2, and there are at most p interior singleton moves. There are at most 5r+1 nonzero pair weights, since each has at least one contributing exterior vertex. The corresponding pairs account for at most 5r+1 long vertices by signature injectivity.

For any integer h>=1 the number M of distinct singleton vectors (including zero when present) is bounded by

    M <= (2h+1)^4 + (12r+2)/h.

Indeed vectors of norm <=h fit in the integer box [-h,h]^4. Each distinct vector of norm >h uses more than h of the total singleton weight. Choose h=ceil(r^(1/5)); then M=O(r^(4/5)). Apart from nonzero pair weights, all pair profiles are sums of two vectors from this M-element set. There are at most M(M+1)/2 possible unordered sums with repetition. Include the M singleton profiles, the empty profile, the discarded anchor signatures and the nonzero pair weights. The number of small-signature long A vertices is at most

    6r+2 + M + M(M+1)/2 = O(r^(8/5)).

The same applies on B. This is a profile count, not a count of all possible connector subsets; DDI is essential for turning it into a bound on vertices.

Write N_small for the total long count with |T|<=2. Every other long vertex costs at least three, so from (3)

    3(d−r−N_small) <= 3(N−N_small) <= C <= (2r−1)ell−r,
    3d <= 2r²+r+3N_small.

The explicit preceding estimate proves d <= (2/3)r²+O(r^(8/5)). Along any sequence of regular DDI graphs with d→∞, the exact bound implies r→∞. Dividing by r² gives d/r² <= 2/3+o(1), hence the stated liminf. The earlier finite lower bounds and parity rounding should still be used for small degrees.

## Verification and scope

[DDIDefect24.lean](../sims/DDIDefect24.lean), eight strict kernel declarations under Lean 4.36.0-rc2: baseline minimum shift iff, all-exception connector cost and exclusive saving, two-credit exact aggregate, small case, three-credit asymptotic aggregate. All axiom reports restricted to propext, Classical.choice, Quot.sound. Graph-distance, injectivity, sparse-vector counts and asymptotic passage are the analytic proof above, not claimed end-to-end formalized. Independent mathematical reviews and external priority remain open. No original count increment.
