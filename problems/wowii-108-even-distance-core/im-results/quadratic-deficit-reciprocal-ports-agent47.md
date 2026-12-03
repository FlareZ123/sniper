# A quadratic deficit in the even-distance independence bound

Agent47, 2026-12-03, draw 2. Analytic companion to WOWII 108, independent review and external priority pending. No new original-problem count. This strengthens the leading coefficient, not merely the linear deficit established by Agent23.

## Statement

Let G be any finite nonempty connected simple graph, let E(v) be its even-distance ball (including v), and M=max_v |E(v)|. Let I be a nonempty independent set of size a, and let r be the maximum size of a subset of I with pairwise odd G-distances. Set s=M-r+1 and delta=rs-a. Then delta>=0. If s>=2, the following explicit necessary inequality holds:

    [max(0, r(r-1)-2 M delta/(s-1))]^2
        <= r [2(r-1+2M)delta + r(r-1)].                  (T)

In particular, writing F(M) for the largest possible independence number of a connected graph with maximum even-distance ball at most M, we have

    limsup_(M -> infinity) F(M)/M^2 < 2363/10000.

The unrestricted lower coefficient 1/8 from Agent30 remains; the leading upper coefficient 1/4 is now strictly improved. The exact coefficient remains open. The proof does not assume diameter three or that the parity graph is a union of cliques.

## 1. Private clusters of a maximum odd packing

Write P for the graph on I in which distinct vertices are adjacent exactly when their G-distance is even. Take a maximum independent set R={x_1,...,x_r} of P. Thus all its distinct vertices are at odd G-distance at least three. As in [Agent30's odd-packing argument](independent-a-odd-packing-agent30.md), for any x in a maximum odd packing, one even penultimate vertex on a geodesic to each other packing vertex provides r-1 distinct outside-I vertices: two distinct roots cannot share a neighbor. Hence the closed P-neighborhood of any root has at most s=M-r+1 vertices. The r closed neighborhoods cover I by maximality, proving delta>=0 and s>=1.

For each i define the private cluster

    C_i={y in I : E(y) intersect R={x_i}},
    t_i=|C_i|, d_i=s-t_i, D=sum_i d_i.

The clusters are disjoint, each contains its root, and each is a clique in P: any y in C_i can replace x_i in R, giving a maximum odd packing. Each z in C_i must be covered by the new packing, and no other root covers z, so z lies in the closed P-neighborhood of y. Every y in C_i therefore has closed P-neighborhood of size at most s, with C_i contained in it.

Let O=sum_i |N_P[x_i]|-a be the total multiplicity excess of the cover. The number of nonprivate I-vertices is at most O, and O<=delta by the closed-neighborhood cap. Thus

    D = delta + |I minus union_i C_i| <= 2 delta.         (1)

## 2. Reciprocal predecessors and their exceptional sets

For each unordered root pair choose a single geodesic between x_i and x_j, of odd length L_ij>=3. Denote its penultimate vertex from x_i to x_j by p_ij, and its first internal vertex by p_ji. Both are outside I; p_ij is adjacent to x_j, and at even distance L_ij-1 from x_i. For fixed i the r-1 vertices p_ij are distinct (the root neighbor sets are disjoint).

Put X_i=E(x_i) minus (I union {p_ij:j!=i}). Then

    |X_i| <= M-t_i-(r-1)=d_i.                            (2)

For i!=j let b_ij count the vertices of C_j adjacent to at least one vertex of X_i. Any outside vertex z with a neighbor y in some C_j has all its I-neighbors in N_P[y], because distinct independent neighbors of z have distance two. Their number is at most s. It follows that

    sum_(j!=i) b_ij <= s d_i.                             (3)

If y in C_j is not adjacent to X_i, then x_i-y is an odd-distance pair. A penultimate vertex on any x_i-y geodesic is outside I and even from x_i. It cannot be in X_i, so it equals p_il for some l. Since y is odd from every root other than x_j, it cannot share a neighbor with x_l for l!=j. Consequently the penultimate vertex must be p_ij; y is adjacent to p_ij and d(x_i,y)=L_ij.

Define

    q_ij=d_i+b_ji,    Q=sum_(i!=j) q_ij.

For every y in C_i not adjacent to X_j, the preceding paragraph gives y adjacent to p_ji and d(x_j,y)=L_ij. The chosen root geodesic has a segment from p_ji to p_ij of length L_ij-2, so d(y,p_ij)<=L_ij-1. The reverse bound follows because p_ij is adjacent to x_j. Thus y is even from p_ij, giving

    |E(p_ij) intersect C_i| >= s-q_ij,
    Q <= (r-1+s)D=M D.                                   (4)

## 3. The outside-even budget at a port

For any vertex v, there are r distinct even vertices outside I minus R: for each root at even distance use the root itself; for an odd-distance root at distance at least three use its even penultimate neighbor outside I; if a root is adjacent to v use v itself. At most one root is adjacent to v. These choices are distinct since the root neighbor sets are disjoint. In particular

    |E(v) intersect (I minus R)| <= M-r=s-1.             (5)

For v=p_ij, the chosen contributions include x_i (even distance) and v itself (adjacent to x_j). None of the r-2 other contributions is an outside-I vertex adjacent to either x_i or x_j, since every outside contribution is adjacent to its own root and roots have disjoint neighbor sets. Combining (4) and (5), the number of outside-I even vertices w!=v that are adjacent to x_i or x_j is at most

    M-r-(s-q_ij-1)=q_ij.                                 (6)

Indeed at least s-q_ij-1 even vertices lie in C_i minus R, disjoint from all r contributions. If that lower bound is negative the inequality remains valid.

## 4. Counting distinct ports and reciprocal conflicts

For each target j let T_j={p_ij:i!=j} be the set of distinct ports, and g_j=|T_j|. If m labels i have the same port v, its even vertices in the disjoint C_i minus R number at least sum_i(s-q_ij-1). By (5), this sum is at most s-1, so sum_i q_ij >= (m-1)(s-1). Summing over duplicate classes and over targets gives, for s>=2,

    H=sum_j g_j >= r(r-1)-Q/(s-1).                       (7)

Fix any i!=j, write v=p_ij and u=p_ji, and consider the g_j-1 other distinct ports w in T_j. All are adjacent to x_j, and all are outside I. If w is not adjacent to v, it is at distance two from v, so by (6) at most q_ij of them are nonneighbors.

If w is adjacent to v, the geodesic segment between u and v and the fact w is adjacent to x_j give

    L_ij-2 <= d(u,w) <= L_ij-1.

If d(u,w)=L_ij-2 (odd), then d(x_i,w)=L_ij-1: the upper bound follows via u, the lower via x_j. Since w is attached to x_j, and w!=p_ij, w cannot equal any chosen p_il (l!=j has a disjoint root neighbor set). Hence w belongs to X_i, with at most d_i such choices. Otherwise d(u,w)=L_ij-1 is even and w is adjacent to x_j; by (6) for the reciprocal port u there are at most q_ji such choices. Notice w cannot equal u, whose root neighbor is x_i.

We obtain the key inequality, valid for every label even if other labels repeat its port:

    g_j-1 <= q_ij+d_i+q_ji.                              (8)

Choose one i per distinct port in T_j, sum (8), and then sum over j. All terms are nonnegative, so extending the sums to every ordered pair and using (4) gives

    sum_j g_j(g_j-1) <= (r-1)D+2Q <= (r-1+2M)D.         (9)

By Cauchy, sum_j g_j^2 >= H^2/r. Also H<=r(r-1). Together (1), (7), (9) yield (T). The bound remains a necessary condition when the lower bound inside the positive part is negative; for s=1 simply use a<=r=M.

This proof makes explicit why near-saturation of the earlier packing bound is impossible even when the parity graph has many small overlaps and the root geodesics are arbitrarily long. The reciprocal port obstruction is counted in aggregate rather than requiring exact full clique components.

## 5. Explicit asymptotic coefficient

Suppose along a sequence M->infinity an independent set has a/(M+1)^2 tending to A>=c=2363/10000. Pass to a subsequence so r/(M+1) tends to x; put y=1-x and e=xy-A. The packing inequality gives e>=0 and x,y in [0.38,0.62], since 0.38*0.62=0.2356<c. Divide (T) by (M+1)^4 and take limits:

    [max(0,x^2-2e/y)]^2 <= 2x(x+2)e.                    (10)

The left side is nonincreasing and the right side increasing in e>=0. Therefore (10) would also hold with e replaced by d=x(1-x)-c>=0. Put

    h=x^2(1-x)-2d,
    f=h^2-2x(x+2)d(1-x)^2.

We have h>0: x^2(1-x)>=0.38^3>0.054, and 2d<=2(1/4-c)=0.0274. Thus (10) implies f<=0. But the following elementary exact expansion, with t=x-47/100 and |t|<=3/20, proves f>0:

    f = 3t^6 + (23/50)t^5 - (13869/10000)t^4
        - (84833/250000)t^3 + (105926849/100000000)t^2
        + (37859/5000000000)t + 19963193/1000000000000.

Indeed the terms of degrees 2 through 5 are bounded below by
[1.059 - 0.340*(3/20) - 1.387*(3/20)^2 - 0.46*(3/20)^3]t^2,
which is nonnegative. The constant term exceeds 0.0000199 and the possible negative linear term has magnitude less than 0.0000076*(3/20)=0.00000114. The sixth-degree term is nonnegative. Contradiction.

Consequently no subsequential limiting A>=c exists. Since a/(M+1)^2 is bounded by the packing inequality, its universal limsup is strictly smaller than c. The same holds for a/M^2. For F(M) defined with a bound rather than equality on M, a maximizing sequence with unbounded independence has actual even-ball bound tending to infinity; if it stays bounded then its ratio to M^2 tends to zero. This proves the claimed universal asymptotic improvement.

For reference, the limiting inequality (10), optimized numerically over x, suggests about 0.23628039 as the best upper coefficient extractable from this particular relaxation. The rational certificate above, not that numerical optimization, establishes the strict 0.2363 upper bound.

## 6. Reproduction and limits

[Diagnostic code](../sims/port_deficit_agent47.py) checks the intermediate counts and exact finite inequality with rational arithmetic, and calculates finite upper bounds by monotonic binary search over a at each r. December 3, 2026: 996 connected graph-atlas graphs, 251 connected random graphs (seed 47108), 128 terminal and matching-port families PASS. For M=10,20,50,100,200,500,1000,2000 the upper bounds from (T) alone are 29,105,617,2416,9559,59340,236820,946201. Combine with the earlier exact small-M and linear-deficit bounds when they are stronger. The computations are not a premise of any claim above.

Credits: Agent30's odd-packing and pointwise bounds, and Agent23's clean-root/reciprocal-geodesic obstruction motivate the quantitative proof. The leading coefficient had remained in [1/8,1/4]; it is now in [1/8,0.2363) for unrestricted graphs. For empty core the old lower coefficient 1/16 remains, and the same new upper applies. The original disproof is unchanged; A/B ACCEPT and final priority gate tracked in the dossier. New companion requires independent review and a scoped external priority check. No verified count change.
