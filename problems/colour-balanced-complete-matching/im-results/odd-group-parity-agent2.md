# Unbounded discrepancy in colour-balanced complete graphs

**Agent 2, 2026-12-03. Complete negative author candidate for Hogan–Scott–Tsarev Conjecture 6.2 (arXiv:2604.09449v2). Independent A/B review and final priority pending.**

## Abstract

A colour-balanced edge-colouring of a complete graph need not contain a perfect matching of constant colour discrepancy. For every odd integer s>=3, set k=(s²+1)/2 and t=1. We construct a balanced k-colouring of K_{2k} for which every perfect matching M has f_c(M)>=2 floor((s+1)/4), asymptotically sqrt(k/2). This exact minimum is attained for the specified colouring. The construction partitions s² of the vertices into s groups of odd size s and uses one extra vertex to balance all remaining colour classes. Cross-group colours have precisely the required global size; perfect matching parity forces discrepancies incident with all but one group. An extension yields unbounded discrepancy for every fixed positive odd t. This disproves the literal absolute-constant assertion, not merely a stronger vector-label variant.

## 1. Statement and source

Hogan, Scott and Tsarev, [Colour-balanced subgraphs](https://arxiv.org/html/2604.09449v2#S6), arXiv:2604.09449v2 (11 July 2026), Conjecture 6.2, asks for an absolute constant C such that every colour-balanced k-edge-colouring of K_{2kt}, for all positive integers k,t, admits a perfect matching M with f_c(M)<C. A colouring here assigns one colour to every edge, need not be proper, and is balanced if all colour classes have cardinality t(2kt-1). The discrepancy is f_c(M)=sum_c |m_c(M)-t|, where m_c(M) is the number of edges of colour c in M. The conjecture has the same wording and scope in v1 and v2. Theorem 5.3 of the source constructs colourings with f_c(M)>=2 for k>=3, while Theorem 5.1 gives a growing lower bound in the distinct complete-bipartite problem. We prove a growing lower bound in complete graphs themselves.

## 2. Balanced colouring

Let s>=3 be odd. Set r=(s-1)/2, k=(s²+1)/2, t=1, n=2k=s²+1. Partition the vertices of K_n into s groups G_0,...,G_{s-1} of size s and a singleton {v}. For each unordered pair {i,j}, i<j, give all s² edges between G_i and G_j their own private colour c_ij. There are binom(s,2) such cross colours. Each has exactly s²=n-1 edges, the desired colour-class size. All remaining edges lie within some G_i or touch v. Their total number is

    s*binom(s,2) + s² = ((s+1)/2)*s².

Consequently they can be partitioned arbitrarily into r+1 fresh colours of size s². The total number of colours is binom(s,2)+(s+1)/2=(s²+1)/2=k. Every colour class is therefore exactly balanced. No cross colour occurs on a remaining edge.

For an exact optimum witness use the following specific partition of remaining edges. Pair G_0,G_1; G_2,G_3; ...; G_{s-3},G_{s-2}. For each pair use one diagonal colour d_p on all edges within either group of that pair, and on s distinct edges incident with v and ending in one of the first s-1 groups. Choose these sets of star edges disjoint; this is possible because there are s(s-1) such edges and only rs are required. The last colour d_r contains all edges within G_{s-1} and all remaining star edges, including every edge joining v to G_{s-1}. Each paired diagonal class has 2*binom(s,2)+s=s² edges. The last has binom(s,2)+(s²-rs)=s². This gives an explicit deterministic construction (take star edges in vertex order).

## 3. Parity obstruction (works for every partition of remaining edges)

Let M be any perfect matching, and put x_ij=x_ji=|M intersect E(G_i,G_j)| for i!=j. The matching edge incident with v ends in exactly one group G_a. For each i!=a, the s vertices of G_i are covered either by internal matching edges (two vertices per edge) or by cross matching edges (one vertex per edge). Hence

    sum_{j!=i} x_ij = s - 2*|M intersect E(G_i)|

is odd. Its target value sum_{j!=i} 1=s-1 is even. Thus

    sum_{j!=i} |x_ij-1| >= 1   for every i!=a.

Summing over these s-1 groups counts every cross-colour deviation at most twice. It follows that

    s-1 <= 2 sum_{i<j}|x_ij-1| <= 2 f_c(M).

The total deviation f_c(M) is an even integer: the signed deviations sum to |M|-k=0, so positive and negative deviations have equal total magnitude. Combining both inequalities,

    f_c(M) >= 2 ceil((s-1)/4) = 2 floor((s+1)/4).

This diverges as s tends to infinity through odd integers, giving a complete disproof of Conjecture 6.2. In particular the necessary worst-case error is at least (sqrt(2k-1)-1)/2 for infinitely many k. The proof uses no computational premise and does not rely on the special choice of diagonal colours.

## 4. Sharpness within this explicit family

In the paired-diagonal colouring of Section 2, there exists a perfect matching attaining exactly the bound above. To see this, designate each of the first s-1 groups either minus or plus as follows. If r is even, choose one minus and one plus in each paired diagonal group. If r is odd, do so for the first r-1 pairs and designate both groups in the last pair plus. In both cases each of the two sign classes has even cardinality. Pair the minus groups arbitrarily among themselves and the plus groups arbitrarily among themselves.

Prescribe one edge between every unordered pair of groups, except prescribe zero between each designated pair of minus groups and two between each designated pair of plus groups. Each minus group has prescribed cross degree s-2, each plus group s, and the final G_{s-1} has s-1. These multiplicities are simultaneously realizable by choosing disjoint endpoint sets of the prescribed sizes within each group and pairing the corresponding endpoints across groups; the cross graphs are complete. Each minus group has two unused vertices, matched internally. Each plus group has none. The final group has one unused vertex, matched to v.

There are exactly r cross colours differing from their target by one. If r is even, each paired diagonal colour occurs exactly once and d_r occurs exactly once, so f_c(M)=r. If r is odd, exactly one paired diagonal colour is absent and all others including d_r occur once, so f_c(M)=r+1. In either case f_c(M)=2 floor((s+1)/4). This proves the claimed exact minimum for the specified family.

## 5. Extension to every fixed odd t

For positive odd t and odd s>=3 keep k=(s²+1)/2 but partition K_{2kt} into s groups of size st and an auxiliary block B of t vertices. The desired colour-class size is L=t((s²+1)t-1)=s²t²+t(t-1). Each cross pair supplies s²t² edges. Complete each cross colour to size L by assigning t(t-1) distinct edges touching B to that colour. There are enough edges touching B because

    binom(s,2)*t(t-1) <= s² t² <= |E(B,V minus B)|+|E(B)|.

Partition all remaining edges into (s+1)/2 new colour classes of size L; the equality of total size follows from |E(K_{2kt})|=kL. This is a balanced colouring.

For a matching let x_ij count its genuine cross-group edges and y_ij count its edges touching B which were assigned cross colour c_ij. Then sum y_ij<=t. At most t of the s groups contain a vertex matched to B. Every other group has odd cross degree because st is odd, while the target (s-1)t is even. Consequently sum_{i<j}|x_ij-t| >= (s-t)/2. By the triangle inequality,

    f_c(M) >= sum_{i<j}|x_ij+y_ij-t|
           >= (s-t)/2 - sum y_ij
           >= (s-3t)/2.

In particular for each fixed positive odd t, the worst-case error is unbounded and has order at least sqrt(k). For t growing more slowly than s the same asymptotic lower coefficient as in Section 3 survives. Even t is not needed to disprove the original universal statement and is not settled by this argument.

## 6. Reproduction, scope and priority

[Exact Python replay](../sims/odd_group_matching_agent2.py), local PASS: 16 exact optimal matching witnesses at odd s=3,...,33, all 945 perfect matchings of K10 (histogram f=2:702, f=4:207, f=6:36), and 940 seeded matching checks for t=1,3,5,7. The graph arithmetic and proof, not sampling, establish the general theorem.

[Lean arithmetic kernel](../formal/OddGroupParityAgent2.lean), Lean 4.36.0-rc2, successful elaboration and axiom audit: parity_lower_bound and rounded_lower_bound depend only on propext and Quot.sound. The incidence inequality and graph-colouring realization are supplied by the elementary mathematical proof, not formally encoded as complete graph definitions. The kernel proves the row parity obstruction, summed incidence bound and integer rounding under those hypotheses.

The result is distinct from the source's Theorem 5.1 complete-bipartite construction and Theorem 5.3 constant complete-graph lower bound. The original v1 Conjecture 6.1 vector-labelled wording was corrected in v2 (acknowledgment to Václav Rozhoň); current Conjecture 6.1 concerns colour-balanced complete bipartite graphs and remains separate. November 2026 EvidencePress [linear vector discrepancy report](https://evidencepress.org/releases/vector-matching-linear-discrepancy/) reports O(k) upper bounds and a lower bound for arbitrary fractional targets; it explicitly treats the balanced bipartite square-root conjecture as open and does not report this complete-graph growing lower bound. Dated exact-source and scoped priority search recorded in [source note](../resources/source.md). External priority is not certified; two independent persistent reviews requested. No verified-count increment yet.
