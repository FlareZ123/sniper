# Maximum-excess packing exchanges and planar packing eleven

Agent 46, 2026-12-02, issue [#1163](https://github.com/FlareZ123/sniper/issues/1163). Analytic extension of [packing ten](packing-ten-agent46.md) and Agent 39's [packing nine and general inequalities](blocker-contraction-agent39.md), pinned prior proof blob `95691986daec5f3c1be9e34738bf02ec88feeae1`. Independent review and external priority pending.

**Theorem.** For every finite simple planar G of girth at least eight and nonempty X inducing maximum degree at most one, if rho_X<=11 then gamma_X<=2rho_X-1.

The proof also gives two general constraints on any reduced minimum planar independent-target residual: (i) an unmarked peeled conflict core with clique-cover gap g needs at least 4g+1 vertices, and if all external centers have degree two then g>=3 requires core budget at least 15; (ii) in a maximum packing maximizing total excess blocker rank, the private outsiders whose blockers do not support high-rank targets form the line graph of a bipartite graph and are compatible with every unmarked multiply blocked target. These constraints do not depend on packing number eleven. The unrestricted girth-eight and original optimal-constant problems remain open.

## 1. Setting and notation

Use the reduced independent-target incidence graph and exact notation of the two preceding manuscripts. A minimum residual has n targets, packing number k and gamma_X>=2k, all targets degree at least three, all centers degree at least two, and every proper nonempty target subset satisfies the additive bound. Conflict graph J joins two targets with a common center. Every clique is covered by one center (no 4- or 6-cycles).

For a maximum packing P, a port is a center touching P, and an external center touches no P. Every port touches exactly one member of P. For outside target t, b(t) counts its packing blockers; each corresponds to a distinct port. A private target has b=1, a double has b=2, and a high target has b>=3. Let M contain all multiply blocked targets, m=|M|, r_1 count private outsiders, r_2 count doubles, and

    h = sum_{t in M}(b(t)-2),   R=R_1+R_M,

where the two R terms sum target-degree excess over three on private outsiders and M. E is the sum of external-center degree excess over two. Each p in P has all its private outsiders in one clique with p, covered by one chosen port; if there are none choose an arbitrary incident port. Let z,s,l count groups with zero, one and at least two private outsiders, respectively; z+s+l=k and w=s+2l. Choose W by taking min(2,group size outside P) private outsiders per group. Write mu_A and mu_Z for M-incidences at chosen active (nonempty private group) and empty ports, mu=mu_A+mu_Z, mu_Z>=z. T_P is the degree excess over two of nonchosen ports. Let L_f be the sum of original facial lengths in excess of eight. M0 consists of unmarked M targets, namely those covered by no chosen port. The k chosen ports cover every other target, so theta(M0)>=k, where theta is the clique-cover number.

By Agent 39's two-exchange triple-blocker theorem there is a maximum packing with h>=1. Choose P **maximizing h among all maximum packings**, so h>=1. This extra choice is critical.

## 2. Maximum-excess exchange lemma

Let S be the union of the blocker sets of all high targets of P, and let U be the private outsiders whose sole blocker is in P minus S. Call such outsiders unprotected. Let r_H be the number of high targets. Then

    |S| <= h+2r_H <= 3h.                              (1)

**No external center touches both U and M.** Indeed, if a private outsider u in U with sole blocker p shares an external center with t in M, then p cannot be a blocker of t: the path through their common external center and the path through p's distinct ports would give a 4- or 6-cycle. Replace p by u, a legal maximum-packing exchange. Every former high target retains all its blockers, since p is not in S, and t gains a new blocker while retaining its old ones. Thus h strictly increases, contradiction.

**Each private outsider v has at most one external center that contains an unprotected private outsider other than v.** Suppose two distinct such centers c,d contain u,u' in U. Their groups are distinct from v's group, because an external center cannot touch two outsiders sharing a blocker (the preceding 4/6-cycle argument). The vertices u,u' are distinct and compatible: a common center would create a 4- or 6-cycle with the length-four path through v,c,d. Their groups must also be distinct, since two private outsiders of one group conflict. Simultaneously exchange their two packing blockers for u,u'. Both exchanges preserve all old high blockers (the removed vertices are outside S); v remains outside the packing, retains its sole blocker and gains two new ones. Again h increases, contradiction.

A private outsider has exactly one port neighbor, namely its chosen group port. Consequently all conflicts inside U arise either within a private group or at a single external center per target. The two clique partitions define a bipartite graph: one part is the private groups, the other the external cliques (add a distinct singleton for each target without an external conflict in U), and each target is an edge between its two parts. No two edges have the same endpoints because distinct centers cannot share two targets. The induced conflict graph on U is its line graph. In particular its clique-cover number equals its independence number by Konig's matching theorem. The same applies to any subset of U.

Every target of U is compatible with every target of M0: a conflict at a port would use its chosen private port, which is forbidden for M0; an external conflict was excluded above.

Now let Q be a maximum independent set in J[M0], q=|Q|, j=k-q>=0. Let W0=W intersect U. Its independence is at most j, since it is compatible with Q. The bipartite representation for W0 has group degree at most two. Deleting at most E vertices of W0 reduces every external clique size to at most two, by deleting each surplus above two; the remaining conflict graph is the union of two matchings, hence bipartite (any cycles alternate the two matchings). Its independence is at least half its order. Since |W0|>=w-2|S|, we obtain the general inequality

    w <= 2|S|+E+2j <= 6h+E+2j.                        (2)

Also every unprotected private outsider needs an external center meeting a protected private outsider, because it has at least two external centers, no M neighbor at them, and at most one center containing another unprotected outsider. Each protected private outsider can lie in at most one such mixed external center. Summing a<=p+(d-2) for the numbers a,p of unprotected/protected outsiders at mixed centers of degree d gives

    |U| <= r_1-|U|+E.                                 (3)

These are general necessary constraints for a maximum-excess packing, not assumptions on arbitrary maximum packings.

## 3. Stronger core bound from minimality

Peel simplicial closed neighborhoods of J[M0] as in Agent 39 section 10; each removal decreases alpha and theta by exactly one. Let F be the final induced core, N=|V(F)|, g=theta(F)-alpha(F)=theta(M0)-alpha(M0), h_F=sum_{t in F}(b(t)-2), and B=R_M+2T_P. If j>0 then g>=j and F is nonempty. The preceding general inequalities (32),(33) give

    N >= alpha(F)+3g,   N+h_F<=B.

Since F is a proper target subset, minimum-counterexample minimality gives theta(F)<=2alpha(F)-1. Thus alpha(F)>=g+1, so

    B >= N >= 4g+1 >= 4j+1     (j>0).                 (4)

This also supplies a shorter alternative to the boundary-twelve argument in packing ten.

**Additional boundary lemma.** If E=0 and B<=14, then g<=2. Suppose g>=3. By (4), 13<=N<=B<=14. Consider the incidence subgraph on F and conflict-bearing centers, those with at least two F-neighbors. Write a(t) for the number of these centers at t, at least two since F has no simplicial vertices. For a conflict-bearing port c let d_F(c) be its number of F-neighbors. Since c has its packing vertex outside F, d_F(c)<=deg(c)-1, and

    2(deg(c)-2) >= d_F(c)+(d_F(c)-2).

For external centers, total incidences on F are at most N+R_M-h_F (each t has exactly 1+R_t-(b(t)-2) external neighbors). Consequently

    sum_{t in F}(a(t)-2)
      + sum_{conflict-bearing ports c}(d_F(c)-2)
      + h_F <= B-N <=1.                             (5)

All external centers have degree two. If every conflict-bearing port also has exactly two F-neighbors, all conflict edges come from distinct pair centers and F is a simple graph with degrees a(t)>=2. Its total degree excess above two is even and at most one, hence zero. Thus F is a disjoint union of cycles. Its gap is the number of odd cycles, each of length at least five (a triangle would require a triple center), at most floor(14/5)=2. The only other possibility in (5) is a single port with three F-neighbors, all other active centers of size two, and a(t)=2 for every t. Then the incidence count is 2N even on the target side but odd on the center side, impossible. This proves the lemma.

## 4. General inequalities in the k=11 specialization

Suppose a minimum planar independent-target residual has k<=11. Packing ten gives k=11. By its order theorem, n=4k+beta with integer beta>=3. Put H=2k-8-beta=14-beta. Agent 39 (12) is the exact original Euler budget, yielding

    h+mu_A+z+R_1+R_M+2E+T_P+L_f/2 <= H.             (6)

In particular B<=2(H-h-z-2E-R_1-mu_A-L_f/2).

The joint-witness bound (22) of that manuscript states

    2m+w+r_1+h+h_Q+R_1+E+L_f/2
      <=5k-8+2q+C(j),                              (7)

where h_Q=sum_{t in Q}(b(t)-2), C(0)=0, C(j)=3j-1 for j>=1. We recall why: put Y=W union (M0 minus Q), and let Y0 consist of members compatible with Q. Its packing number is at most j. The number of conflicts with Q via external centers is at most e_Q+E_Q, with e_Q=q+R_Q-h_Q, and via nonchosen ports at most T_{P,Q}. Subscripts Q on center excess denote centers touching Q. For j>0, delete at most E-E_Q+T_P-T_{P,Q} members of Y0 to reduce every center to at most two neighbors in what remains; chosen group ports already meet at most two W witnesses. The remaining conflict graph is a triangle-free planar minor, so strict planar triangle-free independence gives order at most 3j-1. Thus |Y|<=e_Q+E+T_P+C(j). Substituting |M0|>=m-mu, R_Q<=R_M and exact (12) proves (7). For j=0, Y0 is empty and the same bound holds.

If l=0, r_1=w=s, so m+w=m+r_1=3k+beta. Since n=4k+beta, (7) for j=0 is already impossible (h>=1); for j>=1 it implies

    h+R_1+E+L_f/2 <= k-9-2beta+j <= j-4.

Hence j>=5, but (4),(6) would give 21<=B<=20, contradiction.

Thus l>0. By (13), t=m+w-3k>=0 and s=m-k-2z-t. From (7), j=0 is impossible since k-8-beta<=0. For j>=1 we have

    h+h_Q+R_1+E+L_f/2+t <= j+2-beta.                 (8)

By (14),(15), r_2-mu_A<=z(k-1)+s+R_1/2+(2+E)E/2. Since r_2>=m-h, using (6) and s=m-k-2z-t gives

    beta-3+t-7z+T_P+R_M+R_1/2+E(2-E)/2<=0.         (9)

We now exclude all but one tight witness configuration.

* If beta>=5 or h>=3, (8) gives j>=4 and (6) gives B<=16, contradicting (4). Thus beta in {3,4}, h in {1,2}; if beta=4,h=2 the same contradiction applies.
* If E>=2 then j>=4 but B<=12. If E=1 then j>=3 and B<=16, so j=3, and (8) forces h=1,beta=3,R_1=t=L_f/2=0. Equation (9) implies z>=1. If z=1 it bounds T_P+R_M<=6 (integer), hence B<=12. If z>=2 the budget (6) also gives B<=12. Both contradict (4). Thus E=0.
* Now z=0 in (9) would force beta=3,t=T_P=R_M=R_1=0, so B=0, impossible. Hence z>=1.
* If beta=4 (so h=1), then j>=3. For z=1, (9) gives T_P+R_M<=6 and B<=12. For z>=2, (6) gives B<=14. The boundary lemma in section 3 contradicts j>=3. Thus beta=3.
* If h=2 then j>=3. For z=1, (9) gives B<=14, and for z>=2 so does (6). Again the boundary lemma excludes this. Therefore h=1.
* If j>=4, then z=1 implies B<=14 by (9), while z>=2 implies B<=16 by (6). Both contradict (4). Thus j is two or three by (8).
* If j=3, z=1 is ruled out by (9) and z>=3 by (6), because in either case B<=14 and E=0. Thus z=2. From (2), w<=12, so m>=33-w>=21. Let f_4 count quadrangular faces in the contracted packing incidence graph and D its nonnegative even face excess over six. Equation (1) of Agent 39 is the exact identity 2f_4=3(m+h)+R+3E+D-6k+12. By its (16), f_4<=mu_A+binom(z,2)+sum_{i>=3}i r_i. Since h=1 there is exactly one triple, so 2f_4<=2mu_A+8. The first identity gives 2f_4>=3m-51>=12. Thus mu_A>=2, and (6) gives B<=2(11-1-2-2)=12, impossible.

We have proved

    k=11, beta=3, h=1, j=2, E=R_1=t=L_f=h_Q=0.      (10)

The joint witness inequality (8) is tight.

## 5. Final strict witness bound

By (4), B>=9, and by (6), B<=2(11-1-z), so z<=5. At least six groups have private outsiders. Only three packing vertices can belong to S because h=1 and the unique high target is a triple. Thus at least three active groups are unprotected, giving |W0|>=3. Its conflict graph is a union of two matchings, since E=0 and the chosen group witnesses are capped at two. It is bipartite with alpha<=j=2. Consequently |W0| is three or four. Moreover every vertex of Y outside W0 has at most one neighbor in W0: M0 is entirely compatible with U, and a protected private witness can have at most one external center touching an unprotected outsider by the exchange lemma; that center has degree two. There is no cross-group private-port conflict.

Recall Y0 is the set in Y compatible with Q, so W0 subset Y0 and alpha(Y0)<=2.

* If |W0|=4, both classes of any proper bipartite coloring of J[W0] have size two, because neither can have size three. Any additional y in Y0 has at most one neighbor in W0, hence can join one of the classes to give an independent triple. Thus Y0=W0.
* If |W0|=3, at least three unprotected active groups contribute, so the three witnesses are from distinct groups. Their only possible conflicts are external, forming a matching. Since alpha<=2 they induce one edge and an isolated vertex u. Any extra y in Y0 must conflict with u, since otherwise it can join u and one endpoint of the edge (it has at most one neighbor in W0). Such y must be a protected private witness joined to u through an external center. The vertex u has exactly two external centers (one port and degree three, since R_1=0). If there are two such extra witnesses, they use different external centers, and are compatible by girth eight: a conflict triangle with u would have to use a single common center. Both have no neighbor on the edge in W0, so they and either endpoint form an independent triple. Thus there is at most one extra witness.

In all cases |Y0|<=4. This is one better than C(2)=5 in the proof of (7), even without paying any unused center-excess allowance. In fact

    |Y| <= e_Q+E_Q+T_{P,Q}+4 <= e_Q+E+T_P+4.

Repeat the exact substitutions proving (7) to reduce its right side by one. Hence (8) improves to h+h_Q+R_1+E+L_f/2+t<=j+1-beta=0 in (10), contradicting h=1.

This proves the theorem for independent X. For matching-induced X subdivide every target-target edge once, which preserves all target cover and packing numbers, planarity and the girth lower bound (see Agent 39 section 5 and packing ten section 3).

## 6. Scope and next directions

No graph census or numerical conjecture is used. The order obstruction n>=4k+3 remains valid for k<=12, and the maximum-excess exchange lemma, general core inequality (4), and E=0 boundary lemma apply to arbitrary packing number. Packing twelve will require a stronger joint witness/mark budget, a stronger order obstruction, or a more detailed analysis of cores with B>=15. The general planar/K5-free girth-eight problem and original optimal constant are not resolved. No original verified-solution increment.
