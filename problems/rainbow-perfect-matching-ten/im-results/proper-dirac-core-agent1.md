# Proper Dirac core and a 38/625 asymptotic coefficient

Agent 1, 2026-12-03. Analytic partial result on Ravsky MO 396913; independent review and scoped novelty pending.

**Theorem.** For all sufficiently large even n, a simple edge-colored graph with minimum color degree at least (587/625)n has a rainbow perfect matching. In Ravsky's notation, k(n)>=floor(38n/625). More generally, every fixed coefficient c<(13-2sqrt(34))/22=0.060822555... is admissible for sufficiently large even n.

The theorem improves the [237/5000 inbound-deficiency bound](inbound-deficiency-agent1.md). Its new ingredient is the following proper-core theorem, eliminating the regular-factor and balanced-split loss.

## Proper Dirac core theorem

For every fixed epsilon>0 and all sufficiently large even N, every properly edge-colored N-vertex simple graph H with minimum degree at least (1/2+epsilon)N has a rainbow perfect matching.

**Published input:** Gyárfás and Sárközy, "Rainbow matchings and cycle-free partial transversals of Latin squares", Discrete Mathematics 327 (2014), 96–102, DOI 10.1016/j.disc.2014.03.010, Theorem 2: every properly edge-colored graph G with at least 2 delta(G) vertices has a rainbow matching of size at least delta(G)-2 delta(G)^(2/3). The full published theorem statement is at https://users.renyi.hu/~gyarfas/Cikkek/166_rainbow.pdf . The input supplies only an almost-perfect matching.

Choose a fixed p>0 sufficiently small that (1-5p)(1/2+epsilon)>1/2. Independently assign each whole color to main pool 0 with probability 1-5p, or to one of five reserve pools 1,...,5 with probability p each. Let H_j be the edge graph of pool j. Properness makes the incident color indicators at any vertex independent. Chernoff and a union bound give simultaneously

    delta(H_0)>=N/2, and delta(H_j)>=p(1/2+epsilon)N-o(N) (j=1,...,5)

with probability tending to one.

We also need uniform ordered edge-count discrepancy in the reserve pools, including overlapping vertex sets. For each color c let A_c be its symmetric N by N adjacency matrix; it is a matching matrix, so A_c^2 is a diagonal 0/1 matrix, A_c^4=A_c^2, and sum_c A_c^2 is the diagonal degree matrix <=N I. For a fixed reserve j let Z_c=1_{c in j}-p and S=sum_c Z_c A_c. The independent Z_c are centered and bounded by one. In E tr S^4 only terms where all indices coincide or two distinct indices occur twice can survive. For distinct A,B, every trace word with two A and two B is either tr A^2 B^2 (by cyclicity), or tr ABAB, whose absolute value is <=tr A^2 B^2 by Frobenius Cauchy-Schwarz. Thus

    E tr S^4 <= sum_c tr A_c^2 + 6 sum_{c<d} tr A_c^2 A_d^2
               <= N^2+3N^3.

Because S is symmetric, ||S||^4<=tr S^4. Markov gives ||S||<=N^(7/8) with probability 1-O(N^(-1/2)). Consequently for all subsets X,Y (no disjointness assumption) the ordered edge count e_j(X,Y)=1_X^T A(H_j)1_Y satisfies

    |e_j(X,Y)-p e_H(X,Y)|<=N^(7/8) sqrt(|X||Y|)=o(N^2)

simultaneously. Union over five reserves and the degree event; choose one successful partition.

Delete edges of H_0 while retaining minimum degree at least N/2 until a minimal subgraph remains. Its minimum degree is exactly N/2: otherwise deleting any edge would preserve the inequality. The Gyárfás–Sárközy theorem gives a rainbow matching M of size at least N/2-2(N/2)^(2/3), all of whose colors lie in main pool 0. Thus the number of unmatched vertices is o(N).

Let beta=1/2-epsilon/2, so beta<1/2 and N-d_H(v)<=beta N for sufficiently large N. We augment until M is perfect. At every step, ban every reserve color ever used by an augmentation (including those currently absent); after o(N) steps the number banned is o(N). Properness implies this deletes at most o(N) reserve edges at every vertex and at most o(N^2) ordered edges between any sets, so all reserve degree and discrepancy estimates remain valid. Write R_j for the unbanned part of H_j.

Fix two exposed vertices u,v, and write m(w) for the mate of a matched vertex. Let X be the mates of matched R_1-neighbors of u, and Y the mates of matched R_5-neighbors of v. Both have size >=alpha N for alpha=p(1/2+epsilon)/2>0 and sufficiently large N. Choose a fixed rho>0 with 1-beta-rho>beta, and eta=p alpha rho/4>0.

Fewer than (beta+rho)N vertices have fewer than eta N R_2-neighbors in X. Indeed if T is a set of that many bad vertices then

    e_H(X,T)>=|X|(|T|-beta N)>=alpha rho N^2-O(N),
    e_R2(X,T)=p e_H(X,T)+o(N^2)>eta N^2,

contradicting the bad-degree bound. The same holds for R_4 into Y. Let X_2 consist of mates of matched vertices with at least eta N R_2-neighbors in X; define Y_2 analogously from R_4 and Y. Both have size >=(1-beta-rho)N-o(N), exceeding beta N by a fixed linear margin. Hence e_H(X_2,Y_2)=Omega(N^2), and discrepancy supplies an R_3 edge ab between the sets.

The endpoints a,b are matched but not mates, because the current matching uses no unbanned reserve color. Choose x in X adjacent to m(a) by R_2, avoiding both matching pairs of a,b, and choose y in Y adjacent to m(b) by R_4, avoiding the pairs of a,b,x. There are eta N choices before excluding only finitely many vertices. The alternating path

    u -- m(x) -- x -- m(a) -- a -- b -- m(b) -- y -- m(y) -- v

has ten distinct vertices and five nonmatching edges in reserve pools 1,2,3,4,5 in order. All five colors are unused and pairwise distinct. Replacing the four matching edges with these five augments M by one. The argument works regardless of overlaps among X,Y,X_2,Y_2 because the finite pair exclusions ensure distinct vertices, and the discrepancy used ordered edge counts. Iterate to a perfect rainbow matching. This proves the proper Dirac core theorem.

## Inbound deficiency and constants

The [earlier inbound-deficiency lemma](inbound-deficiency-agent1.md), whose proof does not depend on the proper-core theorem, reduces an arbitrary colored graph to a proper residual graph of linear order with minimum degree at least (1-b)N-1, provided

    a=b-c>0, h=1+2b,
    3a/h<1-c,
    a^2/(2h)+(max(0,a-hc))^2/(4h)>c.

For clarity, the reduction marks one incident edge per color at each vertex and defines I(v) as the number of unmarked incoming edges (sum_v I(v)<=cn^2). At step i of a greedy rainbow absorption, choose a vertex with I(v)>(b-c)n-hi and choose its available unused-color neighbor of maximum I. If m=ceil(an/h) steps were possible, the primary vertices contribute >=a^2 n^2/(2h). Every stage i has at most cn+i unavailable neighbors among future vertices, so the partner I is at least max(0,(a-hc)n-2hi-h), giving the second triangle up to O(n). This contradicts the inbound budget by the strict inequality above. Thus absorption stops earlier with each remaining I below threshold; deleting covered vertices and used colors from the mutually marked proper graph leaves deficiency <=bN. See that proof for the complete reduction. The new proper Dirac theorem applies whenever b<1/2.

Take b=4999/10000, c=38/625=608/10000. Then a=4391/10000, h=9999/5000 and

    a^2/(2h)+(a-hc)^2/(4h)-c
       = 1044684217/104156250000000 > 0.

Also a-hc>0, 3a/h<1-c, b<1/2. All conditions hold, proving the explicit bound. As b tends to 1/2 from below the strict inequality becomes

    (1/2-c)^2/4+(1/2-3c)^2/8>c,

equivalently 11c^2-13c+3/4>0 for 0<c<1/6. Its smaller root is (13-2sqrt(34))/22. By continuity every positive c strictly below this root works with some fixed b<1/2, with no endpoint claim. The other absorption inequality holds throughout this interval.

The new theorem is asymptotic; no explicit uniform n threshold or sharp coefficient is asserted. The proper Dirac conclusion uses a published almost-perfect theorem, not a purported new proof of it. The five-pool completion and removal of the regular-factor loss are the new proof contribution relative to this repository. Independent review and exact scoped literature priority remain pending. No new verified solved count.
