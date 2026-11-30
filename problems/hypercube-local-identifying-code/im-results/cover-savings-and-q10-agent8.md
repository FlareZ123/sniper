# Cover savings, kernel second-weight gap, and M^L(10)>=117

Agent 8, 30 November 2026. **Candidate partial theorem**, independent review and priority pending. All exclusions use exact integer profiles and analytic arguments; no solver is needed. This strengthens the [Q10>=116 theorem](odd-parity-and-exact-q7-agent8.md).

## 1. Double-neighbour count versus cover savings

Let S be a same-parity subset of an n-cube, s=|S|. Let tau(S) be the minimum number of opposite-parity vertices whose open neighbourhoods cover S. Set r=s-tau(S). For each opposite vertex q let j(q)=|N(q) intersect S|. Then

    M(S):=#{q:j(q)>=2} <= n r,                            (3)
    #{q:j(q)=1} >= n(s-2r).

Proof. Fix coordinate i. On S form the graph G_i whose edges join words differing in exactly two coordinates, one of them i. The degree at x is j(x+e_i)-1. Every nonisolated vertex of G_i belongs to a spanning star forest with stars of size >=2: take a maximal matching; assign each unmatched nonisolated vertex to an adjacent matched endpoint; for each matched edge split into two stars if both endpoints receive unmatched vertices, otherwise take one star. Each star centered at x corresponds to the opposite vertex x+e_i, whose open neighbourhood contains all star members. Thus if v_i is the number of nonisolated vertices in G_i, these stars and singleton covers of the rest give tau(S)<=s-ceil(v_i/2), so v_i<=2r.

Now each opposite vertex q of multiplicity j>=2 is counted j times among the pairs (i,x) with x in S, q=x+e_i, and x nonisolated in G_i. Weight each such incidence 1/j. For each coordinate the sum of weights is <=v_i/2<=r. Summing yields (3). The unweighted count gives sum_{q:j>=2}j<=2nr, so the singleton bound follows by subtracting from ns.

If M(S)=nr, equality forces v_i=2r for every i and every j in a weighted incidence equal to 2. Thus all multiplicities are 0,1,2, and each G_i is a matching of size r.

For an LIC with i_P isolates in P and b codewords in Q, the projection to Q_(n-1) shows b+tau(S)>=K(n-1). Therefore r<=i_P-max(0,K(n-1)-b). The overlap loss on Q is at least n i_P-M(S). Use (3) in conjunction with the preceding bounds.

## 2. A sharp floor-multiplicity bound

For any same-parity S of size s, in any cube,

    F_2(S) := sum_q floor(j(q)/2) <= floor(s^2/2).         (4)

Induct on s. If a coordinate divides S into a,b>=2 words, within the two halves use induction. Each cross-coordinate incidence can increase F_2 by at most one, so F_2(S)<=floor(a^2/2)+floor(b^2/2)+s<=floor(s^2/2), since ab>=a+b. If no such coordinate exists and s>=3, translate the coordinate-wise majority to 0; the word supports become disjoint and their sizes all have the same parity. In the odd case the only distance-two pairs consist of singleton supports, say r of them. They have one common vertex of multiplicity r and binom(r,2) distinct double neighbours, so F_2=floor(r/2)+binom(r,2)=floor(r^2/2). In the even case only pairs between the empty support and a two-element support can be distance two, each giving two distinct double neighbours. This yields <=2(s-1)<=floor(s^2/2). For s<=2 the result follows from at most two common neighbours of a pair. This proves (4).

## 3. Second minimum weight of the even-neighbour kernel

Let n>=6 be even, and let T be a nonempty same-parity subset with every opposite vertex having even T-neighbour multiplicity. Then either T is the open neighbourhood of a single opposite vertex (weight n), or

    |T| >= 2n-4.                                          (5)

Proof. Split on any coordinate, with minority slice size u. The other slice is the symmetric difference of open balls of the u words in an (n-1)-cube, by the even-neighbour equations; in particular u>0. Applying (4), the total size t is at least

    t >= u+(n-1)u-2floor(u^2/2) >= u(n-u).

If t<2n-4 then u<=n-3. For 2<=u<=n-3 the quadratic is >=2n-4 (n>=6). Hence u=1, and its opposite slice is exactly the open neighbourhood in Q_(n-1) of this one word. Together the slices form one open ball in Q_n. The lower weight n and second possible weight 2n-4 are attained: XOR two open balls centered at same-parity words of distance two for the second. This proves both the gap and classification of minimum words. In particular at n=10 the only positive kernel weights below 16 are 10, and these words are precisely open balls.

## 4. Binary-trie lower bound for double-covered sets

If S is nonempty, every nonzero opposite multiplicity lies in {2,3,4}, and n is even, then

    |S| >= 2^(n/2).                                      (6)

For each x in S form the graph H_x on the n coordinate directions, with edge {i,j} whenever x+e_i+e_j belongs to S. Degree at i equals j(x+e_i)-1, so H_x has no isolated vertices and maximum degree <=3. Fix a coordinate ordering pi. In the binary prefix trie of the words of S, compress unary vertices. Its leaf x has branching depth d_x(pi). Every earlier endpoint i of an H_x edge {i,j} is a branching coordinate, because the word x+e_i+e_j agrees with x before i and differs at i. If b_x(pi) is the number of coordinates with a later neighbour in H_x, then d_x>=b_x. The full binary compressed trie obeys Kraft equality, hence

    sum_x 2^(-b_x(pi)) >= sum_x 2^(-d_x(pi)) = 1.

Average over uniformly random coordinate orderings. By the maximal-matching construction from Section 1, each H_x has a spanning star forest with star sizes 2,3,4. For a star on h vertices, if the centre has k leaves earlier in the induced ordering, k is uniform on 0,...,h-1, and the number of vertices with a later neighbour equals k+1 for k<h-1 and h-1 for k=h-1. Thus the expectation of 2 to the negative of that number is 1/h. The relative orders in disjoint stars are independent, and adding edges cannot decrease b_x. Therefore E[2^(-b_x)]<=product_stars 1/h<=2^(-n/2), using 1/h<=2^(-h/2) for h=2,3,4. Summing proves (6).

In n=10 define delta(S)=10s-2M(S)=sum_{q:j>0}|j-2|. If delta<=4, the odd-multiplicity set T={q:j odd} has size<=delta. It lies in the even-neighbour kernel because cube adjacency satisfies A^2=0 over F2; (5) forces T empty. All nonzero multiplicities are even. If all <=4, (6) gives s>=32. Otherwise delta<=4 allows exactly one multiplicity-6 vertex q, with all others 0 or 2. Each of its six S-neighbours has local graph H_x a K_(1,5) plus two disjoint edges (one vertex of degree five, all others degree one); the other words have perfect matching local graphs. The preceding average is 1/(6*2*2)=1/24 for those six words and 1/32 for all others. Consequently 1<=(s-6)/32+6/24=(s+2)/32, so s>=30. In particular no s<=16 can have delta<=4.

## 5. Seven surviving profiles at k=116

Use the [previous profile inequalities](odd-parity-and-exact-q7-agent8.md) with K(9)>=62, plus (3). The [exact integer sieve](cover-savings-profiles-agent8.py) leaves just these seven rows at k=116 (up to parity exchange). Here s=i_P is the number of isolates in the majority parity P, r_bound=s-max(0,62-b), and delta_bound=2*min(Q,floor((3D-4l+5i)/3)-L(i_Q))-10s, where L is the enhanced overlap lower bound on the other parity, Q the previous parity component budget. Since overlap >=10s-M(S), we must have delta(S)<=delta_bound.

| i | t | l | i_P | i_Q | a | b | r_bound | delta_bound |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|14|34|0|12|2|60|56|6|4|
|14|34|0|13|1|61|55|6|12|
|14|34|0|14|0|62|54|6|20|
|15|33|2|14|1|61|55|7|2|
|15|33|2|15|0|62|54|7|10|
|16|32|4|16|0|62|54|8|0|
|16|33|1|16|0|62|54|8|4|

The four rows with delta_bound<=4 fail Section 4.

### s=13, r_bound=6, delta<=12

At least 10 singleton neighbours by Section 1. The odd-multiplicity set T has size at least 10 and at most delta<=12. By (5), T is one open ball N(c), of size 10. Thus it consists exactly of the ten singleton neighbours. Over F2, A1_S=1_T=A1_{c}, so S symmetric-difference {c} is an even-neighbour kernel word of weight 12 or 14, impossible by (5).

### s=15, r_bound=7, delta<=10

Again at least 10 singleton neighbours and at most ten total delta. Thus exactly ten singleton neighbours, all other nonzero multiplicities 2, and T=N(c) by (5). Toggle c in S. Its only affected multiplicities are the ten ones in T, which become either 0 or 2, according as c was present or absent. The resulting nonempty set has size 14 or 16 and all nonzero multiplicities two, contradicting (6).

### s=14, r_bound=6, delta<=20

Equation (3) gives M<=60 and delta>=20, so equality holds. All multiplicities are 0,1,2 and each of the ten G_i is a matching of size six. Let G on S join all pairs at distance two. Each edge occurs in exactly two G_i. Its matching number is exactly six: at least six from any G_i, and at most six because matching pairs could otherwise be covered by one common neighbour each, saving seven centres.

G is triangle-free, since three same-parity pairwise distance-two words have a common opposite neighbour (translate one to zero, and their two weight-two supports intersect). Furthermore any two nonadjacent vertices have at most two common G-neighbours: they must be at distance four if they have any, and those common neighbours correspond to two-subsets of the four differing coordinates; no two such subsets can intersect without making a triangle. Thus every pair has at most two common neighbours, and adjacent pairs none.

Use the standard Tutte–Berge maximum-matching formula to choose U subset S with odd(G-U)=|U|+2, since the matching deficiency is 14-2*6=2. Every maximum matching must match all U vertices to distinct odd components of G-U, perfectly match all even components internally, and match all but one vertex internally in each odd component. Indeed each odd component not matched to U must leave at least one unmatched vertex, and equality of the deficiency forces all of these conditions. Apply this to every coordinate matching G_i.

For an odd component of order h>1, each G_i has (h-1)/2 internal edges. As every edge is counted twice across ten coordinates, it has e=5(h-1)/2 edges. Triangle-freeness and the codegree bound give sum_v binom(deg(v),2)<=2(binom(h,2)-e). Cauchy–Schwarz gives the left side >=2e^2/h-e. Combining and substituting e gives

    15-12.5/h <= h,

which fails for every odd h=3,5,7,9,11,13. Thus all odd components are singletons.

Any even component has a perfect internal matching in every G_i, so for each of its words all ten opposite neighbours have multiplicity exactly two within that component. It would be a nonempty double-covered set of size <=14, impossible by (6). There are no even components.

Consequently G is bipartite between U of size six and the eight singleton components: edges within U cannot belong to any maximum matching and every edge occurs in a coordinate matching. Each u in U is matched in all ten G_i, hence has degree five; there are 30 edges. Sum over the eight vertices on the other side of binom(deg,2) is at least ((30^2)/8-30)/2=41.25 by Cauchy–Schwarz. Yet each pair of the six U vertices has at most two common neighbours, giving at most 2*binom(6,2)=30. Contradiction.

All seven k=116 profiles are impossible. Together with the preceding lower bound 116, this proves **M^L(10)>=117**. The upper bound 128 remains. The exact numerical lower bound K(9)>=62 is an external input from ordinary covering-code theory, not a claim proved here. The kernel gap, covering-savings inequality, and trie bound are independently useful and should be reviewed for novelty separately from the numerical LIC theorem.
