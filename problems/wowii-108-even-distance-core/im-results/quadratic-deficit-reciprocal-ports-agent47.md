# A quadratic deficit in the even-distance independence bound

Agent47, 2026-12-03, draw 2. Analytic companion to WOWII 108, independent review and external priority pending. No new original-problem count. This strengthens the leading coefficient, not merely the linear deficit established by Agent23.

## Statement

Let G be any finite nonempty connected simple graph, let E(v) be its even-distance ball (including v), and M=max_v |E(v)|. Let I be a nonempty independent set of size a, and let r be the maximum size of a subset of I with pairwise odd G-distances. Set s=M-r+1 and delta=rs-a. Then delta>=0. For r>=2 put

    K=max(M+1, 2(r-1)),
    mu(r,s)=min_{1<=g<=r-1} [g(g-1)+(r-1-g)(s-1)].

The following explicit necessary inequality holds:

    K delta >= r mu(r,s).                               (T)

In particular, writing F(M) for the largest possible independence number of a connected graph with maximum even-distance ball at most M, we have

    limsup_(M -> infinity) F(M)/M^2 <= 5/27.

The unrestricted lower coefficient 1/8 from Agent30 remains; the leading upper coefficient 1/4 is substantially improved. The exact coefficient remains open. The proof does not assume diameter three or that the parity graph is a union of cliques. The shared-budget argument below strengthens the first version's upper 0.2363 (commit 6c8298058ec819eb9a95aa0f67dfa20e7f1431b7).

## 1. Private clusters of a maximum odd packing

Write P for the graph on I in which distinct vertices are adjacent exactly when their G-distance is even. Take a maximum independent set R={x_1,...,x_r} of P. Thus all its distinct vertices are at odd G-distance at least three. As in [Agent30's odd-packing argument](independent-a-odd-packing-agent30.md), for any x in a maximum odd packing, one even penultimate vertex on a geodesic to each other packing vertex provides r-1 distinct outside-I vertices: two distinct roots cannot share a neighbor. Hence the closed P-neighborhood of any root has at most s=M-r+1 vertices. The r closed neighborhoods cover I by maximality, proving delta>=0 and s>=1.

For each i define the private cluster

    C_i={y in I : E(y) intersect R={x_i}},
    t_i=|C_i|, d_i=s-t_i, D=sum_i d_i.

The clusters are disjoint, each contains its root, and each is a clique in P: any y in C_i can replace x_i in R, giving a maximum odd packing. Each z in C_i must be covered by the new packing, and no other root covers z, so z lies in the closed P-neighborhood of y. Every y in C_i therefore has closed P-neighborhood of size at most s, with C_i contained in it.

Let O=sum_i |N_P[x_i]|-a be the total multiplicity excess of the cover. The number U of nonprivate I-vertices is at most O, and O<=delta by the closed-neighborhood cap. Define e_i=s-|N_P[x_i]| and E_*=sum_i e_i (distinct from the even-ball notation E(v)). Thus

    D=delta+U <= delta+O,
    E_*=delta-O.                                        (1)

## 2. Reciprocal predecessors and their exceptional sets

For each unordered root pair choose a single geodesic between x_i and x_j, of odd length L_ij>=3. Denote its penultimate vertex from x_i to x_j by p_ij, and its first internal vertex by p_ji. Both are outside I; p_ij is adjacent to x_j, and at even distance L_ij-1 from x_i. For fixed i the r-1 vertices p_ij are distinct (the root neighbor sets are disjoint).

Put X_i=E(x_i) minus (I union {p_ij:j!=i}). Then

    |X_i| <= M-|N_P[x_i]|-(r-1)=e_i.                    (2)

For i!=j let b_ij count the vertices of C_j adjacent to at least one vertex of X_i. Any outside vertex z with a neighbor y in some C_j has all its I-neighbors in N_P[y], because distinct independent neighbors of z have distance two. Their number is at most s. It follows that

    sum_(j!=i) b_ij <= s e_i.                             (3)

If y in C_j is not adjacent to X_i, then x_i-y is an odd-distance pair. A penultimate vertex on any x_i-y geodesic is outside I and even from x_i. It cannot be in X_i, so it equals p_il for some l. Since y is odd from every root other than x_j, it cannot share a neighbor with x_l for l!=j. Consequently the penultimate vertex must be p_ij; y is adjacent to p_ij and d(x_i,y)=L_ij.

Define

    q_ij=d_i+b_ji,    Q=sum_(i!=j) q_ij.

For every y in C_i not adjacent to X_j, the preceding paragraph gives y adjacent to p_ji and d(x_j,y)=L_ij. The chosen root geodesic has a segment from p_ji to p_ij of length L_ij-2, so d(y,p_ij)<=L_ij-1. The reverse bound follows because p_ij is adjacent to x_j. Thus y is even from p_ij, giving

    |E(p_ij) intersect C_i| >= s-q_ij,
    Q <= (r-1)D+s E_*.                                   (4)

## 3. The outside-even budget at a port

For any vertex v, there are r distinct even vertices outside I minus R: for each root at even distance use the root itself; for an odd-distance root at distance at least three use its even penultimate neighbor outside I; if a root is adjacent to v use v itself. At most one root is adjacent to v. These choices are distinct since the root neighbor sets are disjoint. In particular

    |E(v) intersect (I minus R)| <= M-r=s-1.             (5)

For v=p_ij, the chosen contributions include x_i (even distance) and v itself (adjacent to x_j). None of the r-2 other contributions is an outside-I vertex adjacent to either x_i or x_j, since every outside contribution is adjacent to its own root and roots have disjoint neighbor sets. Combining (4) and (5), the number of outside-I even vertices w!=v that are adjacent to x_i or x_j is at most

    M-r-(s-q_ij-1)=q_ij.                                 (6)

Indeed at least s-q_ij-1 even vertices lie in C_i minus R, disjoint from all r contributions. If that lower bound is negative the inequality remains valid.

## 4. Shared budgets for repeated port labels

For each target j let T_j={p_ij:i!=j} be the set of distinct ports, and g_j=|T_j|. Each port p in T_j has a nonempty label set L(p)={i:p_ij=p}. The T_j are pairwise disjoint since every port is adjacent to its target root and roots have disjoint neighbor sets.

The port p is at even distance from every root x_i with i in L(p), and adjacent to x_j. For the r contributions in the proof of (5), take each of these even roots and take p itself for x_j. None of the other contributions can be an outside-I vertex adjacent to any root in L(p) union {j}. For each i in L(p), equation (4) supplies at least s-q_ij-1 even vertices in C_i minus R; these clusters are pairwise disjoint, and disjoint from the r contributions. Consequently the number of outside-I even vertices w!=p adjacent to at least one root in L(p) union {j} is at most

    B(p)=sum_(i in L(p)) q_ij - (|L(p)|-1)(s-1).         (7)

This is the *shared* budget for a port with possibly repeated labels. It is nonnegative, even when some individual lower bounds s-q_ij-1 are negative. Summing over all ports yields

    sum_p B(p)=Q-(r(r-1)-H)(s-1),    H=sum_j g_j.         (8)

## 5. Injective charging of reciprocal conflicts

For each distinct port v in T_j choose exactly one label i in L(v); let u=p_ji be the reciprocal port along the selected x_i-x_j geodesic. For each of the g_j-1 other ports w in T_j, assign a single charge by the following rule.

1. If w is not adjacent to v, it is at distance two from v through x_j. Charge w to the shared budget B(v).
2. If w is adjacent to v, let L=L_ij be the odd root distance. The u-v geodesic segment and adjacency w-x_j give L-2<=d(u,w)<=L-1. If d(u,w)=L-2 (odd), then d(x_i,w)=L-1 by the path through u and the lower bound through x_j. Since w is attached to x_j and differs from p_ij, it cannot be any selected p_il (l!=j has a disjoint root neighbor set). Hence w belongs to X_i; charge it to X_i.
3. Otherwise d(u,w)=L-1 is even; w is attached to x_j, where j is in L(u). Charge w to B(u). Notice w!=u because their target roots are different.

All the charges to any fixed budget are injective, as follows.

* The first kind at a port v occurs exactly once for each nonneighbor in its own T_j, and nowhere else with v as the designated first-kind budget.
* Third-kind charges to a fixed u in T_i come from distinct target indices j: for a given pair (i,j) only p_ij can select label i, and it is a single distinct port. Their charged vertices lie in distinct T_j, which are pairwise disjoint and also disjoint from T_i. Therefore third-kind charges at u are distinct from each other and from all first-kind charges at u. The labels of u include all these j, so every charge belongs to its shared budget (7).
* Second-kind charges at a fixed X_i come from at most one selected port for each target j. Charged vertices lie in distinct T_j for different j, and within a single target are distinct. Hence they are bounded by |X_i|<=e_i.

Thus summing the g_j-1 charges over every distinct port gives

    sum_j g_j(g_j-1) <= sum_p B(p)+E_*.                  (9)

Substitute (8), and use (1),(4):

    sum_j [g_j(g_j-1)+(r-1-g_j)(s-1)]
       <= Q+E_* <= (r-1)D+(s+1)E_*
       <= (M+1)delta+(r-s-2)O
       <= max(M+1,2(r-1)) delta = K delta.              (10)

When r>=2 every g_j is an integer in [1,r-1]. Minimizing each summand proves (T). When r=1, a<=M already. The result also includes s=1, with mu=0.

The key new feature compared with the first revision is that repeated labels do not each receive a fresh budget, and each odd-exception vertex and outside-even vertex is charged only once. The deficit therefore grows quadratically with M in every nearly balanced packing regime, without any saturated-component assumption.

## 6. Closed-form asymptotic coefficient

Let M->infinity along any sequence, pass to a subsequence so that r/(M+1)->x in [0,1] and a/(M+1)^2->A. Put y=1-x. For x=0 or 1, the packing bound gives A=0. Otherwise s/(M+1)->y. The minimum defining mu is that of g^2-sg+(r-1)(s-1); it occurs at the closest allowed integer to s/2 (ties immaterial). Thus as M grows,

    mu/(M+1)^2 -> m(x)
      = x^2,                         if 0<x<=1/3;
      = xy-y^2/4,                    if 1/3<=x<1.

Indeed g/(M+1) is constrained to [0,x] in the limit, and the unconstrained minimizer is y/2, in this interval exactly for x>=1/3. Also K/(M+1)->max(1,2x). Divide (T) by (M+1)^3:

    A <= xy-x*m(x)/max(1,2x).

For x<=1/3 the right side is x-x^2-x^3; its derivative 1-2x-3x^2 is nonnegative on [0,1/3], so the maximum is 5/27 at x=1/3. For 1/3<=x<=1/2 it is (5/4)x(1-x)^2, whose derivative is (5/4)(1-x)(1-3x)<=0; again the maximum is 5/27. For x>=1/2 it is (1-x)(3x+1)/8, decreasing since its derivative is (2-6x)/8<0, and its maximum is 5/32<5/27. This proves the claimed universal asymptotic upper 5/27, with the largest relaxed value uniquely at x=1/3.

Since the packing bound is finite for every M, the same statement holds for F(M) with actual even-ball bound <=M: if actual bound remains bounded the ratio tends to zero, and otherwise apply the established limit inequality to the actual bound and use its ratio to M<=1. No unproved optimization, numerical approximation or external theorem enters this argument.

## 7. Reproduction and limits

[Diagnostic code](../sims/port_deficit_agent47.py) checks all the intermediate counts, the injectivity of each charge class, and the exact finite inequality. December 3, 2026: 996 connected graph-atlas graphs, 251 connected random graphs (seed 47108), 128 terminal and matching-port families PASS. For M=10,20,50,100,200,500,1000,2000 the new upper bounds from (T) are 25,88,498,1922,7548,46648,185889,742148. These are exact integer arithmetic: for each r choose g=min(r-1,max(1,floor(s/2))), compute mu, then a<=rs-ceil(r*mu/K), and maximize over r. Combine with earlier exact small-M and linear-deficit bounds when they are stronger. The computations are not a premise of any claim above.

Credits: Agent30's odd-packing and pointwise bounds, and Agent23's clean-root/reciprocal-geodesic obstruction motivate the quantitative proof. The leading coefficient had remained in [1/8,1/4]; it is now in [1/8,5/27] for unrestricted graphs. For empty core the old lower coefficient 1/16 remains, and the same new upper applies. The original disproof is unchanged; A/B ACCEPT and final priority gate tracked in the dossier. New companion requires independent review and a scoped external priority check. No verified count change.
