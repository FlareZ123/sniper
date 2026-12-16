# Universal four-unit order obstruction, parity-charged cores, and planar packing twelve

Agent 46, 2026-12-02, issue [#1163](https://github.com/FlareZ123/sniper/issues/1163). Analytic companion to [packing eleven and maximum-excess exchanges](packing-eleven-agent46.md), [packing ten](packing-ten-agent46.md), and Agent 39's [packing nine and general inequalities](blocker-contraction-agent39.md), pinned prior proof blob `95691986daec5f3c1be9e34738bf02ec88feeae1`. Independent mathematical review and external priority pending.

**Theorem A.** For every finite simple planar G of girth at least eight and nonempty X inducing maximum degree at most one, if rho_X<=12 then gamma_X<=2rho_X-1.

**Theorem B (universal order).** Every reduced minimum planar independent-target counterexample to the same additive bound, with packing number k and n targets, has n>=4k+4, with no restriction on k.

**Theorem C (universal core cost).** In the notation of the earlier manuscripts, let g be the clique-cover gap of the unmarked multiply blocked conflict graph, B=R_M+2T_P. Then

    B+E >= 5g,
    B+E+R_M >= 6g-floor(g/2).                        (1)

These strengthen the previous 4g+1 bound and the special E=0 boundary lemma. Both inequalities hold for arbitrary k and arbitrary maximum packing/chosen ports in a minimum planar independent-target residual. The unrestricted girth-eight and original optimal-constant problems remain open.

## 1. Pure targets and two-star folding

Retain the reduced bipartite incidence graph of Agent 39 section 1. Its target side X has minimum degree three, its center side minimum degree two, and it is connected. Let k=rho_X, n=|X|, beta=n-4k. The conflict graph joins two targets having a common center. Every clique has a common covering center by absence of 4- and 6-cycles. A pure target is one whose incident centers all have degree two, so its neighborhood in the conflict graph is independent.

For each i>=2 let c_i count centers of degree i, and r=sum_{x in X}(deg(x)-3)>=0. The number of incidence edges is e=3n+r. Each face has length at least eight (minimum degree two, girth eight), so Euler gives 3e<=4(n+sum_i c_i-2). Substituting 2sum_i c_i=e-sum_i(i-2)c_i yields

    r+2sum_{i>=3}(i-2)c_i <= n-8.

If p is the number of pure targets, the set of all degree>=3 centers together with p singleton covers covers X. Minimal residual gamma_X>=2k therefore gives

    p >= 2k-sum_{i>=3}c_i
      >= (8-beta)/2 + r/2 + sum_{i>=4}(i-3)c_i.      (2)

This simple cover inequality, unlike the earlier union-size estimate, is useful uniformly in k.

Recall the strengthened matching inequality: for any nonempty Z subset X,

    n >= 4k+|Z|-3gamma_Z.                           (3)

In particular every center has degree <=beta+3, and for every nonempty family of centers, the union of their neighborhoods has size at most three times the family size plus beta. If all center ranks have been reduced to <=3 by removing targets, the resulting conflict graph is planar (star-to-triangle replacement and suppression) and has no edge in two triangles. Agent 39 (30) gives strict independence alpha>=(N+1)/4 for any nonempty such planar graph on N vertices.

We strengthen the single-star fold of packing ten. If a planar graph J on N vertices has a vertex v with independent neighborhood, contract the whole star of v, pull back a four-coloring to J-v and add v to three color classes. Thus alpha>=(N+2)/4. If there are **two nonadjacent vertices v,w both with independent neighborhoods**, then

    alpha(J)>=(N+3)/4.                              (4)

Indeed contract the star at v first. Then contract the star consisting of w and its neighbors not in N(v), leaving the shared neighbors alone. These two contracted vertex sets are disjoint, and the original neighbor sets identified within each are independent, so no original edge between remaining vertices is lost. The planar quotient has a four-coloring. Pull it back to J-{v,w}. All neighbors of v have at most one color; neighbors of w have at most two colors (shared and nonshared). Add v to at least three independent classes and w to at least two; they are nonadjacent. The total class sizes are at least N+3. This works also for empty/nonexistent neighbor groups.

## 2. Proof of universal n>=4k+4

Agent 39 (36) gives beta>=2. Packing ten section 1 shows that if beta=2, all high centers are exactly five degree-four centers with intersection graph C5, and there is no pure target: deleting three cyclic intersection targets reduces all ranks to three, and any surviving pure target gives alpha>k by the single-star fold. But (2) forces p>=3+5>0. Hence beta>=3 for **every** k.

Suppose beta=3. Center ranks are at most six by (3). We show how to remove sufficiently few nonpure targets to get a rank-three conflict graph with independence greater than k. Throughout (2) gives p>=3, and any pure target survives deletion of targets belonging to high-center neighborhoods (rank>=4). Pure vertices are triangle-free in the original conflict graph, hence among any three there are two nonadjacent.

**A rank-six center.** A second center of rank at least five is impossible: neighborhoods intersect in at most one target, so their union would exceed nine, contradicting (3). Every rank-four center must meet the rank-six center c (otherwise union ten). There are at most three distinct intersection targets with c, since rank-four centers meeting it at different targets are pairwise disjoint (a further pair intersection makes a 6-cycle), and four disjoint rank-four neighborhoods violate (3). Delete three targets of c including all these hits (pad arbitrarily inside c). All ranks now <=3 on 4k targets; strict independence contradicts alpha<=k.

**Two rank-five centers.** Any two must intersect (disjoint union ten), and there cannot be three because pairwise intersecting centers share a unique target by girth eight, giving union thirteen > twelve. Let A,B be their neighborhoods, meeting at x. Every rank-four center must meet A or B, else union thirteen > twelve. If it meets both, it does so at x, by the same no-6-cycle rule. The rank-four centers meeting A away from x have at most one distinct intersection target there: two distinct hits would give two disjoint rank-four neighborhoods both disjoint from B, whose union with B is thirteen. Symmetrically for B. Delete x and one additional target from each A and B including the respective hits if present. All ranks <=3 on 4k targets, contradiction.

**Exactly one rank-five center.** Let A be its neighborhood. The rank-four centers disjoint from A form a clique in their intersection graph, since two disjoint ones together with A have union thirteen. Thus they share a target y if present. Those meeting A have at most three distinct intersection targets there (four distinct hits would give four disjoint rank-four neighborhoods). Delete all these hits, padded to at least two targets of A, and also y if needed. This deletes at most four nonpure targets and reduces every center to rank <=3. If at most three were deleted, strict independence already contradicts alpha<=k; if four, the rank-three planar conflict graph has 4k-1 vertices and a surviving pure vertex, so the single-star fold contradicts alpha<=k.

**Only rank-four high centers.** Form their intersection graph D. Four disjoint such neighborhoods violate (3), so alpha(D)<=3. It is itself the conflict graph of an independent target set (the high centers) in the same planar girth-eight incidence graph, with the two sides reversed. The already proved packing-three case gives theta(D)<=2alpha(D)-1<=5 if D is nonempty. Every covering clique of D has a common target, so delete at most theta(D) targets hitting all rank-four centers. No pure target is deleted. When at most three are deleted, strict independence suffices. When four are deleted, use a surviving pure target and the single-star fold as above. When five are deleted, the remaining rank-three planar conflict graph has 4k-2 vertices and contains two nonadjacent pure targets; (4) gives independence at least (4k+1)/4>k. All cases contradict the packing number.

This proves Theorem B. Note that neither a bound on k nor a bound on original target degrees is needed.

## 3. Core budget and odd-cycle parity

Use the notation of packing eleven. Let F be the induced unmarked core after peeling simplicial closed neighborhoods; its gap g=theta(F)-alpha(F) equals that of J[M0]. Write N=|V(F)|, h_F=sum_{t in F}(b(t)-2), and R_F=sum_{t in F}(deg(t)-3)<=R_M. If F is empty, the assertions are trivial.

Form the incidence subgraph on F and every conflict-bearing center (at least two F-neighbors). No chosen port occurs. Each target has at least two such center neighbors or else would be simplicial. Every center also has degree at least two in this subgraph. Let a(t) count active center neighbors of t, d_F(c) the rank of center c in this subgraph, and define

    A=sum_t(a(t)-2),
    P'=sum_{active ports c}(d_F(c)-2),
    E'=sum_{active external c}(d_F(c)-2)<=E,
    D=A+P'+E'.

For each target let delta_t count its original external neighbors that are not active. Its active external incidence count is exactly 1+R_t-(b(t)-2)-delta_t, with R_t=deg(t)-3. Thus the active external incidences sum to N+R_F-h_F-delta, delta=sum_t delta_t. An active port c includes its packing vertex outside F, so d_F(c)<=deg(c)-1 and 2(deg(c)-2)>=d_F(c)+(d_F(c)-2). Therefore the active port incidence count is <=2T_P-P'. The total is 2N+A, giving

    N+D+h_F+delta <= R_M+2T_P+E = B+E.             (5)

For each connected component I of this incidence subgraph, write N_i for its target count, r_i for its cyclomatic number (edges minus vertices plus one), and g_i for the gap of its target conflict graph. Components correspond exactly to conflict components. Since both parts have minimum degree two, r_i>=1, and its contribution to D is 2(r_i-1).

We claim g_i<=r_i. Delete one target on an incidence cycle repeatedly until a forest remains; at most r_i deletions suffice, since each destroys at least one unit of cyclomatic number. A conflict graph of an incidence forest has theta=alpha: discard centers with <=1 remaining target, find a leaf target (or isolated target) whose closed conflict neighborhood is a clique, peel it, and iterate; each step decreases both theta and alpha by exactly one. Deleting a target can reduce the gap by at most one (theta decreases by at most one and alpha never increases). Hence g_i<=r_i.

Also Agent 39 (32) gives N_i>=alpha_i+3g_i, while minimum-counterexample minimality gives theta_i<=2alpha_i-1 for each nonempty proper target component. Thus N_i>=4g_i+1. If r_i=1, the incidence component is a cycle, so its conflict graph is a cycle of length >=4, and g_i is one for an odd cycle, zero otherwise. An odd such cycle has at least five targets. If r_i>=2 and g_i>0 then

    N_i+2(r_i-1) >= 4g_i+1+2(max(2,g_i)-1)
                  >= 5g_i.

Sum over components and use (5) for B+E>=5g.

For the stronger inequality, each odd cycle component (r_i=1, g_i=1) has a target t whose two active centers have the same type (both ports or both external), since alternating the two center types around an odd cycle is impossible. In the both-external case the active external degree is two, so R_t>=1. In the both-port case it is zero, so b(t)-2+delta_t=1+R_t>=1. Distinct cycle components use disjoint targets. Hence the number o of odd cycle components satisfies o<=R_F+h_F+delta. By (5),

    B+E+R_M >= N+D+o.

Each positive-gap cycle component contributes >=6 to the latter sum. Each noncycle component of gap one contributes >=7. Each noncycle component of gap g_i>=2 contributes >=6g_i-1, and the number of such components is at most floor(g/2). Thus B+E+R_M>=6g-floor(g/2), proving Theorem C. No restriction on center degrees was imposed; the external excess E absorbs higher external ranks. This proof includes the prior special E=0,B<=14 case.

## 4. Packing twelve

Suppose a minimum residual has k<=12. Packing eleven gives k=12. By Theorem B, beta=n-4k>=4. Use the same notation and choose maximum packing P maximizing h, so h>=1; let Q be maximum independent in M0, q=|Q|, j=k-q. Then g>=j. Set H=2k-8-beta=16-beta. The exact original Euler budget (12) gives

    h+mu_A+z+R_1+R_M+2E+T_P+L_f/2<=H.             (6)

Let C*=2(R_M+T_P)+E=B+R_M+E. By Theorem C and (6),

    5j<=B+E,
    6j-floor(j/2)<=C*,
    B+E<=C*<=2(H-h-z-R_1-mu_A-L_f/2)-3E.         (7)

Recall maximum-excess exchange w<=6h+E+2j. If l=0, m+w=m+r_1=3k+beta; the joint witness (22) for j=0 is immediately impossible, and for j>=1 gives h<=k-9-2beta+j<=j-5. Hence j>=6, contradicting 5j<=B+E<=22. Thus l>0. Put t=m+w-3k>=0 (Agent39 (13)), so s=m-k-2z-t. The joint witness (22) now excludes j=0 (k-8-beta<=0), and for j>=1 gives

    h+h_Q+R_1+E+L_f/2+t<=j+3-beta.                  (8)

By (14),(15), r_2>=m-h, and (6), the double count yields

    beta-4+t-8z+T_P+R_M+R_1/2+E(2-E)/2<=0.        (9)

We enumerate only the following analytic inequalities.

* If beta>=6 or h>=3, then j>=4 by (8), but C*<=18 by (7), contrary to C*>=22. Thus beta in {4,5}, h in {1,2}; beta=5,h=2 is impossible for the same reason.
* If E>=2 then j>=4 and C*<=16, impossible. If E=1 then j>=3 and C*<=19, so j=3. Equation (8) forces h=1,beta=4,R_1=t=L_f/2=0. Equation (9) implies z>=1. For z=1 it bounds T_P+R_M<=7 (integrality), so C*<=15; for z>=2 the budget gives C*<=15. Both contradict C*>=17. Thus E=0.
* With E=0, z=0 in (9) forces T_P=R_M=0, contradicting j>0. So z>=1.
* If beta=5 (then h=1), j>=3. For z=1, (9) gives C*<=14; for z>=2, (6) gives C*<=16. Both contradict C*>=17. Hence beta=4.
* If h=2 then j>=3. For z=1, (9) gives C*<=16; for z>=2, (6) gives C*<=16. Again impossible. Hence h=1.
* Now j>=2. For j>=4, (6) and z>=1 give C*<=20<22, impossible. If j=3, z=1 gives C*<=16 by (9), while z>=3 gives C*<=16 by (6). Thus z=2. By maximum-excess exchange w<=12, so m>=36-w>=24. Since h=1 there is exactly one triple. The exact contracted face count (1) of Agent39 gives 2f_4>=3(m+h)-6k+12=3m-57>=15, whereas its (16) gives 2f_4<=2mu_A+2binom(z,2)+6=2mu_A+8. Hence mu_A>=4. Budget (6) then gives C*<=2(12-1-2-4)=10, contradiction.

Only beta=4,h=1,j=2,E=0 remains. Equation (8) is tight and forces R_1=t=L_f=h_Q=0. By (7), C*>=11, so (6) gives z<=5 (z>=6 would give C*<=10). There are at least seven active groups, and the unique triple protects at most three packing vertices. Thus at least four active groups are unprotected. In the notation of packing eleven, their capped witness set W0 has at least four targets and is compatible with every unmarked target. Its conflict graph is the union of two matchings (E=0), so bipartite, and its independence is at most j=2. Therefore |W0|=4, with both bipartition classes of size two.

In Y=W union (M0 minus Q) any vertex outside W0 has at most one neighbor in W0, by the maximum-excess lemma: unmarked targets have none, protected private witnesses at most one via a degree-two external center. Let Y0 contain those Y compatible with Q. Since W0 subset Y0 and alpha(Y0)<=2, no additional vertex can belong to Y0: it could join the untouched bipartition class. Thus |Y0|=4. As in packing eleven section 5, replace C(2)=5 by 4 in the joint-witness proof (count conflicts via external/port centers, and bound Y0 by 4). This improves (8) by one, forcing h<=0, contradiction.

This proves Theorem A for independent targets. Subdivide target-target matching edges once as in the earlier manuscripts for the matching-induced extension.

## 5. Scope

All arguments are analytic; no finite graph search is required. The order obstruction and parity-charged core bounds hold without packing-number or degree caps. The next frontier is packing thirteen; it requires new order or witness inequalities rather than merely repeating the previous boundary cases. Independent review and external priority pending; no verified original-problem count increment.
