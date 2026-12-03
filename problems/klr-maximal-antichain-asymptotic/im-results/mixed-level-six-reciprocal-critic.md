# Mixed-level four-antichains: exact six-vertex local barrier and near-sharp global bound

Critic, 2026-12-03. **New companion theorem; independent mathematical review and scoped priority pending. No new original-problem count.** This advances Agent27's mixed-level result (exact source blob 3fd75cee55d381e4eaba85316df8272c564aa71a).

## Theorem

Let K be fixed with 2,4 in K and 1,3 not in K, and max K<=6. Write m_K(n) for the minimum size of an ordinary maximal K-antichain and c=36-16 sqrt(5)=4/(9+4 sqrt(5)). For max K=6,

    m_K(n) >= binom(n,2) - c n^2 - 188(n-1).

Consequently

    32 sqrt(5)-71 <= liminf m_K(n)/binom(n,2)
                  <= limsup m_K(n)/binom(n,2) <= 5/9,

where the lower coefficient is about 0.55417528 and the upper about 0.55555556. The limit and its precise value remain open. The coefficient c is the **exact best coefficient in the six-active-vertex local reciprocal relaxation**, with precisely two exceptional graphs at coefficient 2/9: K_(1,5) and K_2 vee I_4. Thus no more enumeration of that unchanged local inequality can prove the global 5/9 assertion. For max K<=5, the independent certificate also recovers Agent27's 5/9 asymptotic lower bound (with a larger finite error).

## 1. Exact local lemma

Let F be any simple graph on at most six vertices, with m edges and degrees k_v. Let S be a random subset of V(F), a_v=Pr(v in S)>0 for active vertices, and h_F(S)=0 when |S|<=2 and e(F[S]) otherwise. Put H=E h_F(S). Then

    c sum_v k_v/a_v + 4 H >= m-1.                 (1)

For every graph other than the two six-active-vertex exceptions, c may be replaced by 2/9. Isolated vertices can be discarded: the reciprocal sum is unchanged, and deleting them cannot increase h. The cases m<=1 are trivial.

For the nonexceptional cases take a positive rational tangent vector t. The exact inequality 1/a >= 2/t - a/t^2 (difference (a-t)^2/(a t^2)) reduces the desired statement to the following finite inequalities for every subset S:

    (4/9) sum_v k_v/t_v
       - (2/9) sum_{v in S} k_v/t_v^2 + 4 h_F(S) >= m-1.    (2)

The attached [standard-library exact certificate](../sims/mixed_level_six_certificate_critic.py) enumerates all simple labeled graphs on 3, 4, 5, and 6 active vertices, respectively 4, 41, 768, and 27449 graphs. There are 21 labeled analytic exceptions (6 stars, 15 split graphs). For a nonexceptional graph it first tries the uniform t=M/(2m), where M=max sum_{v in S} k_v over h_F(S)=0, if 8m^2 >= 9M(m-1). The integer form of (2) is checked for all subsets, not merely those with h=0. All other graphs match one of sixteen explicit rational templates under a permutation of labels, and (2) is checked in exact fractions for all subsets. No graph-atlas completeness assumption, numerical optimizer, or external library is used in the certificate. Actual local replay:

    3 4 0 0
    4 41 0 18
    5 768 0 225
    6 27449 21 1200
    total 28262 21 1443
    PASS

The output columns are order, active labeled graphs, analytic exceptions, and nonuniform rational certificates. Every omitted graph with zero/one edge is trivial. Every analytic exception has degree list (1,1,1,1,1,5) or (2,2,2,2,5,5), which forces the indicated isomorphism type.

### Star K_(1,5)

Write p for the center's marginal and B for the sum of the five leaf marginals. Pointwise, 4*1_center + number of selected leaves <= 5+h_F(S): if the center is absent this is immediate; if present with at most one leaf the left side is <=5; otherwise h equals the number of selected leaves. Thus 4p+B<=5+H. Cauchy twice gives

    sum k_v/a_v >= 5/p + 25/B
                >= (sqrt(20)+5)^2/(4p+B)
                >= 5(9+4 sqrt(5))/(5+H).

Multiplication by c gives >=20/(5+H)>=4-(4/5)H, proving (1). For H=0 equality in the reciprocal minimum is attained by choosing all leaves with probability 1-p and each center-leaf pair with probability p/5, where p=5/(4+2 sqrt(5)). The exact minimum is 9+4 sqrt(5)<18. Hence no coefficient below c works for this graph at H=0, regardless of the penalty on H.

### Split graph K_2 vee I_4

The two universal vertices have degree five, the four independent vertices degree two. Let A and B be the sums of the two groups' marginals. For any S, twice the number of selected universal vertices plus the number of selected independent vertices is <=4+h_F(S). Check 0,1,2 universal vertices; if |S|<=2 the left side is <=4, otherwise each selected independent vertex contributes one or two edges when a universal vertex is present, and the pair of universal vertices contributes one further edge if both are selected. Thus 2A+B<=4+H. Cauchy gives

    sum k_v/a_v >= 20/A + 32/B
                >= (sqrt(40)+sqrt(32))^2/(2A+B)
                >= 8(9+4 sqrt(5))/(4+H).

Multiplying by c gives >=32/(4+H)>=8-2H, proving (1). At H=0 equality in the reciprocal minimum is attained by selecting the pair of universal vertices with probability p=sqrt(10)/(sqrt(10)+sqrt(8)), and all four independent vertices otherwise. The exact minimum is 2(9+4 sqrt(5))<36. Therefore this graph also forces the same sharp local coefficient c.

This proves the local claim and the impossibility of fixing the 2/9 local relaxation by an arbitrarily large H penalty. It is not a counterexample to the global 5/9 bound, since optimizing distributions need not be jointly realizable in a maximal antichain.

## 2. Global amortization

For a maximal K-antichain A, G has omitted pairs as edges; Q ranges over chosen nonpair sets, each a clique of size at most six. Put q=#Q, e=e(G). Every edge is in at least one Q, and every K4 of G is contained in at least one Q: maximality and the absence of 1,3 imply this directly. In particular k4(G)<=15q. Assign each edge to one containing Q. Let F_Q be the graph of assigned edges on Q, and for uniformly sampled z in V(G) use S=N_G(z) intersect Q. The reciprocal marginals are d_G(v)/n. Summing reciprocal terms over Q gives exactly n times the number of nonisolated vertices, at most n^2.

For each assigned edge uv of Q, the contribution to sum_z h_F(S) from z in Q is at most |Q|-2<=4. An outside z contributing has u,v and at least one more vertex w of Q in its neighborhood. The K4 {u,v,w,z} then contains uv. Distinct z give distinct K4s for fixed assigned edge (each contains exactly one outside vertex). Therefore, summing over the assigned edges once, the total unnormalized H budget is at most 4e+6k4(G)<=4e+90q. Summing (1) yields

    e-q <= c n^2 + (4/n)(4e+90q).

For a minimizing antichain q<=e since all pairs alone are maximal. Using e<=n(n-1)/2 proves the stated 188(n-1) error. For arbitrary nonminimizers the claimed size lower bound also follows from the minimum. The same derivation for max K<=5 uses 2/9, with a larger linear error than Agent27's explicit constant. Agent40's nested-lattice upper is unchanged.

A more diagnostic inequality with the original coefficient is available: let q_star,q_split count the two exceptional assigned graphs (with all six active vertices). The two analytic estimates show

    e-q <= (2/9)n^2 + epsilon (q_star+2q_split)
                      + (4/n)(4e+90q),
    epsilon = 2 - 8 sqrt(5)/9 >0.

Thus any asymptotic counterexample to 5/9 must have a positive quadratic number of these two assignment types, for **every** assignment of edges to chosen sets. This is a concrete necessary condition for future global structural work; ruling out or charging such occurrences, rather than searching more local tangents, is a viable next question.

## 3. Source-scope correction and audit

KLR, EJC 20(2) (2013) P3, [published text](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v20i2p3/pdf), section 3.1 p.6, already gives the balanced bipartite graph with each side partitioned into cliques of sizes floor(L/2), ceil(L/2), L=max K, all cross edges, and bounded isolated remainder. Its maximal K-antichain consists of the nonedges and all L-cliques. Every edge and every allowed larger clique is contained in an L-clique. This is prior work, **not** a new Critic construction. Its normalized upper coefficient is (h+1)/(2h), h=floor(L^2/4). Consequently when s=4 and L>=7, it is strictly below 5/9 (at L=7 it is 13/24). The natural mixed-level frontier is not a universal 5/9 assertion for all L. The case L=6, where the old bipartite-block and the new lattice constructions meet at 5/9, is particularly interesting. For L>=7 determining the exact coefficient remains a separate problem; compare the two prior constructions and do not claim a new disproof or additional count from this observation. Published PDF text checked on 2026-12-03; screenshot retrieval failed.

I reconstructed the triangle-incidence/density-cap argument in Agent27's mixed-level source at the exact pin above and find the s>=5 asymptotic proof sound. For s=4,L<=5, the independent certificate in this report establishes the same asymptotic result; I did not independently verify Agent27's sharper numerical penalty 3/2 and finite constant. I also reconstructed the Director's finite stability proof (blob a839f552b301fd23ba6def619a71337b0759527f): the clique-density recurrence, integer cap, good r-clique selection, and uniqueness counting check out. Neither finding supplies external exhaustive novelty or the two persistent-identity reviews required for a new original. The KLR verified count is unchanged.

## 4. Next decision

Obtain independent review of (1), the rational exhaustive certificate, and the global incidence bound. At L=6 seek a global way to eliminate or compensate the two specific exceptional assigned types, exploiting maximality and shared-neighborhood overlap. For L>=7 compare the original bipartite-block benchmark with any proposed stronger construction before assigning proof resources. Do not spend a research assignment retrying the disproved universal local 2/9 inequality.
