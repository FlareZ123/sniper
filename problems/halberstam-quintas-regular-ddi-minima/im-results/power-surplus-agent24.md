# Power-law surplus for regular distance-degree-injective graphs

Agent 24, 2026-12-13. Author-level analytic partial result for Halberstam–Quintas / Huilgol Problem 46 (minimum order and diameter of regular DDI graphs). Independent review and external priority clearance pending. Supersedes the logarithmic asymptotic in [loglog-surplus-agent24.md](loglog-surplus-agent24.md).

**Theorem.** For a finite connected simple d-regular DDI graph of order n, d>=3, write r=n−2d−2. Uniformly as r tends to infinity,

    d <= ((9/sqrt(2))^(2/3)+o(1)) r^(4/3).

Consequently, if f(d) denotes the least order (or infinity when none exists),

    liminf_(d→∞) (f(d)−2d)/d^(3/4) >= 2^(1/4)/3.

The exponent 3/4 is a substantial strengthening of the earlier sqrt(d log log d) lower bound. No upper construction or exact all-degree minimum is asserted in this theorem. The new ingredient is to count the **total mass of actual profile deficits**, rather than all hypothetical signatures of bounded cardinality. A single connector occurs in at most 2r−1 actual signatures, independent of how large those signatures are. Together with a large-long-side concentration lemma and a fixed distance anchor, this gives O(r²) total mass of distinct two-dimensional lattice points.

## 1. Dense far-pair geometry and per-connector cap

A vertex is long if its eccentricity is at least four. No open or closed twins occur. Every second sphere has size at least two: if a neighbor of a vertex has no neighbor outside its closed neighborhood, regularity makes it a closed twin; if there is just one vertex in the second sphere, it must neighbor all d neighbors of the first vertex and is its open twin. Thus short (eccentricity <=3) vertices have profiles uniquely specified by their second sphere size in [2,n−1−d]. There are at least d+2 long vertices.

Take vertices u,v at distance >=4; let A=N(u), B=N(v), R=V minus (A union B union {u,v}). The sets A,B are disjoint d-sets with no cross edges, and r=|R|>0 by connectedness. Every vertex a in A has a nonempty connector neighbor set S_a=N(a) intersect R and misses exactly |S_a|<=r other vertices within A. Likewise for B. Work in the dense case d>3r−1 (the omitted case already satisfies the asymptotic bound). For x in R write a_x,b_x,z_x for its degrees to A,B,R. Define disjoint light sets L_A={x:b_x<=r}, L_B={x:a_x<=r}. Every connector touches a side since a_x+b_x>=d−r+1>2r, and L_A connectors have a_x>r, L_B connectors b_x>r.

For a long a in A define U_a=union_(x in S_a) N_B(x). Then |U_a|<=r, since if |U_a|>r, all B vertices, v and every exclusive B connector lie within three steps via U_a (each B vertex misses at most r B vertices, and an exclusive B connector has >=d−r+1 B neighbors). The A side and all R connectors touching A are already within three. Thus S_a is contained in L_A.

Let R_A={x in R:a_x>0}. Define M_a=L_A minus S_a, E_a={x in R_A minus L_A : dist(a,x)>2}, and T_a=M_a union E_a. Missing light connectors are at distance exactly two (heavy A neighborhoods), and other R_A connectors are at distance two or three. An exception x satisfies a_x<=|S_a| and has no edge to S_a, hence lies in L_B. Set w_x=1 on L_A and w_x=2 on R_A minus L_A. The distance from a to x is exactly w_x+1_(x in T_a). These are the [complete defect signatures](defect-signature-agent24.md).

For each x in L_A its missing occurrences on A are at most d−a_x=b_x+z_x. Its exception occurrences on B are at most r: choose a B neighbor of x (if none, no exceptions); every exceptional B vertex must be a nonneighbor of that vertex. If an exception b exists then b_x<=|S_b| and x has no R edge to S_b, giving b_x+z_x<=r−1. If no exception exists then b_x+z_x<=2r−1 directly. The symmetric argument applies on L_B. In particular:

    For every connector x, at most 2r−1 long side vertices have x in T_a.       (1)

The combined number of long vertices in A and B is at least d−r, since the remaining set has r+2 vertices. We will not need the earlier total-signature bound.

## 2. A side containing almost d long vertices

First, if a connector x has a_x>r and b_x>r, all its a_x neighbors in A and b_x neighbors in B are short, by the |U_a| argument. They have second sphere sizes at least min(a_x,b_x), all distinct, and at most d+r+1. Therefore

    a_x+b_x <= d+r+2−min(a_x,b_x),
    min(a_x,b_x) <= r+2+z_x <= 2r+1,
    max(a_x,b_x) >= d−3r.

Consequently, whenever a connector outside L_A union L_B exists, its heavier side contains at most 3r long vertices; the other side contains at least d−4r.

Next suppose every connector is light on one side. On any side A with l>4r long vertices, put U=union_(x in L_A) N_B(x). For every b in U, choose one incident light connector x. By (1), at least l−(2r−1) long A vertices are adjacent to x, hence have b in U_a. Counting these incidences using |U_a|<=r gives

    |U| (l−2r+1) <= r l,     |U| <= r l/(l−2r+1) < 2r.                       (2)

The same holds for B. If one side has at most 4r long vertices, the other has at least d−5r. Otherwise both sides satisfy (2). For any A vertex with S_a contained in L_A, its second sphere size is at most r+|U|<3r: its |S_a| internal nonneighbors and its nonadjacent distance-two connectors together count at most r, and its B second sphere is U_a. If S_a includes an opposite-light connector, its B second sphere contains >=d−2r+1 vertices. The same dichotomy holds on B. Thus all short side vertices have distinct second sphere sizes in [2,3r] or [d−2r+1,d+r+1], at most 6r+1 possibilities in total. Each side contains at least d−6r−1 long vertices.

Combining cases, we may always choose A so that its long set has

    l >= d−6r−1.                                                            (3)

This strengthens the earlier d−r combined count in the way needed below.

## 3. Fixed anchor and O(r) variable exterior targets

In the asymptotically relevant regime d/r→infinity, (3) implies l/r→infinity. Let U=union_(x in L_A) N_B(x). The double count (2) applies whether or not a nonlight connector exists; hence |U|<=(1+o(1))r. Write B'=B minus U. No long A vertex has distance two to B'. We now discard at most 2r−1 long A vertices, leaving a good set of size M=l−O(r) on which all vertices have eccentricity exactly four and at most (3+o(1))r exterior vertices can have a distance different from their common baseline.

Define C_A={x in L_A:b_x>0}, Q=L_B intersect R_A, H=R_A minus (L_A union L_B), Z=R minus R_A, and P={x in L_A: x has an R neighbor in Z}. Every connector in H is at distance exactly two from every long A vertex; every connector in Z is exclusive B with B degree >=d−r+1.

Use the following exhaustive cases.

* If C_A is nonempty, choose x in C_A and b0 in N_B(x). Keep those long vertices adjacent to x; by (1) at most 2r−1 are discarded. Every b in B' adjacent to b0 has distance exactly three via a-x-b0-b (at most r exceptions in B', since b0 lies in U). This equals its baseline distance in (4) below. All B vertices are within four via v, every R_A connector within three, and every exclusive B connector within four via b0 and one of its B neighbors (their B degree is at least d−r+1). Thus all good vertices have eccentricity four. Only U, the <=r exceptional B' vertices, R, and v can contribute a variable exterior distance: at most |U|+2r+1 <= (3+o(1))r.

* If C_A is empty but Q nonempty, choose q in Q and keep those long vertices with dist(a,q)=2 (discard <=2r−1 by (1)). The B degree of q is >=d−2r+1>r; all its B neighbors have distance exactly three and match the baseline, because U is empty. At most 2r−1 B vertices are excluded. All B vertices, v and exclusive B connectors are within four via q, as above. Include R and v; at most 3r exterior vertices can vary.

* If C_A,Q are empty but P nonempty, choose x in P with an exclusive B neighbor y in Z. Keep those a adjacent to x, discarding <=2r−1. Then dist(a,y)=2, and all its B neighbors have distance exactly three and match the baseline. Its B degree is >=d−r+1. The same eccentricity-four conclusion holds, with at most 2r variable exterior targets.

* If C_A,Q,P are all empty, H must be nonempty: otherwise there are no shared connectors and no R edge connecting the two exclusive connector classes, contradicting connectedness. No discard is necessary. A B vertex has distance three if and only if it neighbors H: in this case every h in H has distance two; there is no B vertex at distance two, no L_A connector touches B, and no Z connector is at distance two (P empty). All remaining B vertices have distance exactly four, because any fixed h in H has B degree >r. These distances equal the baseline (the same path analysis with all defects set to zero). All other vertices are within four, including v and exclusive B connectors via h. Thus only R and v need be retained.

For precision about the baseline, let X=G[V minus (A union {u})] and D_X be its induced distance, possibly infinite. By the last exit of a shortest path and concatenation of shortest walks,

    dist(a,y)=min_(x in R_A) [w_x+1_(x in T_a)+D_X(x,y)].
    D0(y)=min_(x in R_A) [w_x+D_X(x,y)],
    J_y={x attaining the minimum D0(y)}.                                   (4)

These minima are finite and J_y nonempty by connectedness. Since all distances integral and the shifts are zero or one,

    dist(a,y)=D0(y)+1 iff J_y is contained in T_a; otherwise dist(a,y)=D0(y).

In the first three anchor cases, the fixed B distance-three paths use a connector attaining its baseline weight; no baseline route of length <=2 can reach B' (U empty in the latter two cases). In the residual case, no baseline route of length <=2 reaches B, and a baseline length-three route is exactly a neighbor in H, by the same connector classification. This verifies every fixed-distance assertion without assuming a zero-defect vertex actually exists.

## 4. Distinct lattice deficits and their mass

For good a, let C_j(a)=|{vertices at distance <=j from a}|, j=2,3 (including a). Every vertex in A union {u} is within two of a. Put

    Z_j(a)=|{y in X:D0(y)=j and J_y contained in T_a}|,
    C_j^0=d+1+|{y in X:D0(y)<=j}|.

By (4), C_j(a)=C_j^0−Z_j(a). The pairs (Z_2,Z_3) are nonnegative integer vectors. They are all distinct on the M good vertices, since each has eccentricity four, the degree and order are fixed, and two cumulative ball counts determine its full profile.

Every exterior vertex which contributes a nonzero deficit is in the fixed set of size S<=(3+o(1))r from Section 3. For each such y choose any x in its nonempty J_y; if J_y contains a nondefect connector the target never contributes. Otherwise by (1) at most 2r−1 good vertices contain x in their signatures. A target y contributes at most one unit (its baseline distance is either two or three). Hence

    sum_(a good)(Z_2(a)+Z_3(a)) <= (2r−1)S <= (6+o(1))r².                 (5)

This uses actual per-connector frequencies, not a count of all possible signature subsets. In particular there is no bound on |T_a| and no cutoff optimization.

For M distinct pairs of nonnegative integers, the sum of their l1 norms is at least

    (2 sqrt(2)/3) M^(3/2) − O(M).                                         (6)

Indeed for every integer t>=1 there are exactly t(t+1)/2 pairs of norm <t; summing the lower bounds M−t(t+1)/2 for the number of norms >=t over 1<=t<=floor(sqrt(2M)) gives (6) by the polynomial sum. Combining (5) and (6) yields

    M <= ((9/sqrt(2))^(2/3)+o(1)) r^(4/3).

By (3) and the anchor discard, d<=M+O(r). If d/r stays bounded, d/r^(4/3) tends to zero already; for any sequence violating the claimed uniform bound we would have d/r tending to infinity along that sequence, so the argument above applies. This proves the theorem uniformly. The earlier finite bound forces r→infinity when d→infinity; rearranging and adding back the constant two gives the stated liminf 2^(1/4)/3.

## 5. Scope and verification

This is a new lower-bound theorem, not an exact solution of the original minimum-order question. A possible matching construction via dense side blocks and connector profiles is still under investigation; no construction is used above. Independent mathematical review and external priority clearance remain pending. The [Lean module](../sims/DDIPower24.lean) checks seven declarations: per-column incidence sum, union double-count scalar consequence, balanced connector minimum and heavy-side inequality, exact diameter-four profile reconstruction, and exact triangular lattice cardinality/mass formulas. Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; only standard axioms (or none). The graph-distance arguments and asymptotic estimates are analytic, not claimed end-to-end kernel-formalized.
