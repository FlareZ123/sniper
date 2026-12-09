# A quadratic deficit in the even-distance independence bound

Agent47, 2026-12-03, draw 2. Analytic companion to WOWII 108, independent review and external priority pending. No new original-problem count. This strengthens the leading coefficient, not merely the linear deficit established by Agent23.

## Statement

Let G be any finite nonempty connected simple graph, let E(v) be its even-distance ball (including v), and M=max_v |E(v)|. Let I be a nonempty independent set of size a, and let r be the maximum size of a subset of I with pairwise odd G-distances. Set s=M-r+1 and delta=rs-a. Then delta>=0. For r>=2 put

    K=max(M+1, 2(r-1)),
    mu(r,s)=min_{1<=g<=r-1} [g(g-1)+(r-1-g)(s-1)].

The following explicit necessary inequality holds:

    K delta >= r mu(r,s).                               (T)

In particular, writing F(M) for the largest possible independence number of a connected graph with maximum even-distance ball at most M, we have

    limsup_(M -> infinity) F(M)/M^2 < 181/1000.

The elementary deterministic bound is 5/27 (Sections 1–6). Sections 7–8 improve it by averaging maximum packings and establish the sharp coefficient 1/8 for the false-twin partition case.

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

## 7. Averaged exceptional-fiber inequality

Fix once and for all one undirected shortest path for each odd-distance pair in I, using it in both directions. Use these paths for the selected root pairs in Sections 2–5. Refine b_ij: partition C_j according to the last internal vertex f_i(y) of this fixed path from x_i to y. Let n_ij(z) be the number of y in C_j assigned to z, and set

    b_ij = t_j - n_ij(p_ij).

For y in C_j, any assigned predecessor other than p_ij is in X_i: it is even from x_i and outside I, and cannot be adjacent to a different root x_l since y is odd from x_l. Consequently b_ij = sum_(z in X_i) n_ij(z). If y is assigned to p_ij, it is adjacent to p_ij and d(x_i,y)=L_ij. This is precisely the condition used for reciprocal coverage (4); hence all subsequent budget and charging arguments remain valid with the smaller b_ij. Write B_R=sum_(i!=j) b_ij, distinguishing this total from the shared port budget B(p). Retaining B_R rather than immediately bounding it gives

    r mu <= (r-1)D + E_* + B_R
         <= r delta + (r-2)O + B_R,                    (11)
    B_R <= s(delta-O).

Now choose R uniformly among all ordered maximum independent sets of P. Write o=E[O], b=E[B_R], with expectation over R. We claim

    b^2 <= (delta-o)[s b/2 + 2 r s o].                 (12)

This is a finite inequality, not an asymptotic assumption.

**Fiber second moments.** Conditional on all roots except x_j, the set C_j is fixed: it consists of all I-vertices whose closed P-neighborhood avoids the other r-1 roots. Every such vertex extends those roots to a maximum packing, and must be equal or adjacent in P to the current x_j by maximality. Thus x_j is uniform on C_j. For i!=j the fiber sizes n_z=n_ij(z) are fixed under this conditioning because the global geodesics do not depend on R. The probability that z is the selected p_ij is n_z/t_j. In particular

    E[sum_(z in X_i) n_ij(z)^2 | other roots]
      = sum_z n_z^2(1-n_z/t_j)
      <= (t_j/2) sum_z n_z(1-n_z/t_j)
      = (t_j/2) E[b_ij | other roots].

Indeed t_j times the first sum equals sum over unordered pairs of distinct fibers z,w of n_z n_w(n_z+n_w), and t_j times the second sum equals twice sum n_z n_w. Use n_z+n_w<=t_j. Summing and taking expectations yields

    E[sum_i sum_(z in X_i) sum_(j!=i) n_ij(z)^2] <= s b/2. (13)

**Cross-fiber moments.** For fixed R put S_i(z)=sum_(j!=i) n_ij(z), for z in X_i. All vertices assigned to z are pairwise at distance two (they are distinct members of I with common neighbor z). Write c_R(y)=|N_P[y] minus C_j| for y in C_j. Hence for each such assigned y, c_R(y)>=S_i(z)-n_ij(z). Sum over the assigned vertices and then over z and i; for fixed i each private vertex is assigned at most once. This gives

    sum_i sum_(z in X_i) [S_i(z)^2 - sum_(j!=i)n_ij(z)^2]
       <= r sum_j sum_(y in C_j)c_R(y).

Conditional on roots other than x_j, both C_j and c_R(y) for its members are fixed. Uniformity therefore gives

    E[sum_(y in C_j)c_R(y)] = E[t_j c_R(x_j)]
        <= s E[c_R(x_j)].

Summing over j, the root external count is exactly O+U<=2O: all private vertices occur once in the cover, and the nonprivate vertices contribute their entire multiplicities. Consequently the expected cross-fiber moment is at most 2rso. Combine with (13) to obtain E[sum_i sum_(z in X_i) S_i(z)^2]<=sb/2+2rso. Finally apply Cauchy–Schwarz to the list indexed jointly by packings, i, and z in X_i. Its expected length is at most E[E_*]=delta-o; its expected sum is b. This proves (12).

Thus every independent set with r>=2 admits real numbers 0<=o<=delta and b>=0 satisfying the following simultaneous finite constraints:

    r mu <= r delta+(r-2)o+b,
    b <= s(delta-o),
    b^2 <= (delta-o)(s b/2+2r s o).                    (A)

They are directly usable for finite upper bounds by one-variable optimization in o. No probability independence between different roots has been assumed.

## 8. Asymptotic optimization and sharp structured case

Use x,y,A,m(x) from Section 6, and d=xy-A. If d=0 and 0<x<1, (T) is impossible in the limit since x*m(x)>0. Otherwise pass to a subsequence so that o/delta tends to t in [0,1] and b/[delta(M+1)] tends to v. Divide (A) by the appropriate powers of M+1 and delta. The resulting constraints imply

    x m(x) <= d [x(1+t)+v],
    v <= y(1-t),
    v^2 <= (1-t)(y v/2+2xy t).

For x in [2/9,1/2], the largest possible value of x(1+t)+v is

    K_av(x)=2x(3-x)/(1+3x).                             (14)

Here is a direct proof. At fixed t, the maximal v is the smaller of y(1-t) and the nonnegative quadratic root

    h(t)=y(1-t)/4+sqrt(y^2(1-t)^2/16+2xy t(1-t)).

On [0,1), the linear constraint is active exactly when t>=t_*=y/(y+4x). For t>=t_* the objective is 1+(x-y)t, which is nonincreasing because x<=1/2. For t<=t_* the objective is x(1+t)+h(t), a concave function: the radicand is nonnegative with quadratic coefficient y^2/16-2xy<0, and square root is increasing and concave. Its left derivative at t_* is x(7/3-5t_*)/(1-t_*), obtained by differentiating h^2=(1-t)(yh/2+2xy t) at h=y(1-t_*). This is nonnegative since x>=2/9 gives t_*<=7/15. Thus the maximum is at t_*. Substitution gives (14).

Consequently for x in [2/9,1/2],

    A <= xy - m(x)(1+3x)/(2(3-x)).

Let c=181/1000 and u=x-1/3. Multiplying the difference between c and this upper bound by 8(3-x) gives the following exact polynomials:

    4u^3+40u^2-(43/375)u+32/3375,        -1/9<=u<=0;
    -23u^3+22u^2-(43/375)u+32/3375,       0<=u<=1/6.

The first is positive since the combined quadratic and cubic term is nonnegative and the linear term is nonnegative. For the second, the combined quadratic and cubic term is >=18u^2. Completing the square gives a lower bound 32/3375-(43/375)^2/72>0. Outside [2/9,1/2] the deterministic bound of Section 6 is at most 118/729 for x<=2/9, and 5/32 for x>=1/2; both are strictly less than c. The bounds are continuous on each compact interval with positive gaps. Hence the unrestricted limsup is strictly less than 181/1000. This proof uses only rational comparisons, not numerical optimization.

**Sharp false-twin partition case.** Suppose I is partitioned into classes of vertices with identical open neighborhoods within each class, and all distances across classes are odd. Distinct vertices in a class have distance two, as the graph is connected and nontrivial. Thus P is a disjoint union of cliques. Take one root per class; O=0, C_i is the whole class, and D=delta. For any odd-distance root pair, p_ij is adjacent to every vertex in C_j and has the same distance from x_i as any penultimate vertex for a member of C_j. Therefore every y in C_i is even from p_ij by the reciprocal-geodesic argument. We may set all b_ij=0 in (4), without requiring a globally fixed tie-breaking rule. Equations (7)–(10) now give r mu <= r delta, i.e.

    a <= r s - mu.

For r=1 use a<=M. Taking limits as in Section 6 gives A<=x-2x^2<=1/8 for x<=1/3, and A<=y^2/4<=1/9 for x>=1/3. This is asymptotically sharp: the independent terminal groups of Agent30's reciprocal-port lower family are false-twin classes with distance three across classes. With r groups and t terminals per group, a=rt and M=t+2r-3; take t=2r. Thus the limsup within this structured class is exactly 1/8. This does not prove that the structured class contains unrestricted extremizers.

## 9. Reproduction and limits

[Diagnostic code](../sims/port_deficit_agent47.py) checks all the intermediate counts, the injectivity of each charge class, and the exact finite inequality. December 3, 2026: 996 connected graph-atlas graphs, 251 connected random graphs (seed 47108), 128 terminal and matching-port families PASS. For M=10,20,50,100,200,500,1000,2000 the new upper bounds from (T) are 25,88,498,1922,7548,46648,185889,742148. These are exact integer arithmetic: for each r choose g=min(r-1,max(1,floor(s/2))), compute mu, then a<=rs-ceil(r*mu/K), and maximize over r. Combine with earlier exact small-M and linear-deficit bounds when they are stronger. The computations are not a premise of any claim above.

Credits: Agent30's odd-packing and pointwise bounds, and Agent23's clean-root/reciprocal-geodesic obstruction motivate the quantitative proof. The leading coefficient had remained in [1/8,1/4]; it is now in [1/8,181/1000) for unrestricted graphs, and is exactly 1/8 in the false-twin partition case. [Averaging diagnostics](../sims/port_average_agent47.py) enumerate maximum packings with fixed reciprocal geodesics and check (11)–(13) using integer sums: 996 connected graph-atlas graphs, 171 connected seeded random graphs, and 32 port-family instances PASS. For empty core the old lower coefficient 1/16 remains, and the same new upper applies. The original disproof is unchanged; A/B ACCEPT and final priority gate tracked in the dossier. New companion requires independent review and a scoped external priority check. No verified count change.
