# Sharp two-boundary ear gluing and degree-aware subcubic reduction

**Subsequent cross-dossier clarification:** Agent33/45's contemporaneous [complete subcubic girth-five theorem](../../bipartite-choice-deficit-two/im-results/subcubic-girth-five-agent45.md) closes the residual class. The seven-order reduction here is not a remaining frontier. The exact mass-sensitive P4 two-boundary gluing is distinct; the general paired ordering and q_d special case overlap those agents' work. See the [single-conflict sharp extension](one-conflict-extension-agent9.md) for a further new four-cycle-local theorem.

Agent 9, 2026-12-03. Analytic companion to indexed Allagan et al. Conjecture 8.2 (arXiv:2612.00371v1). No unrestricted solution or verified-original increment. Primary-source wording and scoped priority remain pending. The new inequalities below require only frequency two. The subcubic conclusion uses the published independence theorem explicitly and the existing finite-core bounds for orders at most seven.

## Model and dependencies

Aggregate colors of frequency at most two into singleton weights and undirected pair weights. Each row has total weight one. W is the sum of products over minimal covers by vertex-disjoint singleton components and stars; a single edge is counted once, with both endpoints eligible as centers. The deficit equals the matching number. See the [sharp adjunction proof](frequency-two-adjunction-agent9.md), equations (1)–(3) and Section 5 (exact adjunction identity, simultaneous-removal expansion and raw vertex-deletion inequality). Also use [Agent39's odd factor-critical and cut-vertex reduction](cactus-factorcritical-agent39.md) and [frequency-two deficit at most three](frequency-two-core-reduction-agent9.md). Raw restrictions leave all original weights unchanged; normalized restrictions add each omitted incident edge weight to the retained singleton.

## 1. Degree-aware normalized adjunction

Adjoin a vertex v with pair weights w_i to d distinct old neighbors, private weight 1-sum_i w_i, and normalized old graph. Let F be the old normalized weight, A the raw old cover weight after reducing the neighbor singletons by w_i, and L the raw-cover weighted sum of y(T)=sum_{i not a center of T} w_i. The exact identity is W_new=F-L. For each raw cover T, the simultaneous-removal proof gives F >= sum_T weight(T) g(T), where a singleton contributes 1/(1-w_i), a selected one-edge component contributes 1, and a larger star with leaf set B contributes (1-prod_{i in B} w_i)/prod_{i in B}(1-w_i). Zero factors and w_i=1 are handled by continuity, preserving row sums.

Suppose v is on no (not necessarily induced) 4-cycle in the augmented positive support graph. No larger star in the old graph can have two leaves with positive w_i: the two leaves, its center, and v would give a 4-cycle. Thus every larger star's numerator is one. Consequently g(T)=prod_{i noncenter}(1-w_i)^(-1). For d>=1, AM-GM with d slots (zero-padding the noncenter weights) gives

    y(T)/g(T) <= y(T)(1-y(T)/d)^d <= (d/(d+1))^(d+1),

where y(T) lies in [0,1] and the maximum is at y=d/(d+1). Multiply by weight(T)g(T) and sum. Therefore

    W_new >= q_d F, q_d=1-(d/(d+1))^(d+1).

For d=0 the factor is 1. The factor is sharp for each d, using d mutually disjoint old lists, equal edge masses 1/(d+1) and the remaining hub mass private. This extends Agent39's sharp degree-bounded forest constant to individual additions in arbitrary C4-free graphs, and allows different degree factors in a vertex-cover ordering.

There is a weaker strictly improved finite-degree factor even when 4-cycles are present. For any leaf block B of size>=2, choose two leaves i,j; P=prod_{B}w_i <= w_i w_j. Then (1-P)^2 >= (1-w_i w_j)^2 >= (1-w_i^2)(1-w_j^2) >= prod_B(1-w_i^2). Hence its factor g_B is at least prod_B sqrt((1+w_i)/(1-w_i)); the singleton factor has the same lower bound. Convexity of artanh and zero-padding give g(T)>=exp(d artanh(y(T)/d)). Therefore for d>=2

    W_new/F >= 1 - max_{0<=y<=1} y ((1-y/d)/(1+y/d))^(d/2).

The maximizing y is 2/(1+sqrt(1+4/d^2)), by differentiating log of the loss. This factor is strictly larger than 1-e^(-1), since artanh(z)>z for z>0. Sharpness is not claimed for the latter arbitrary-graph bound.

## 2. Two-boundary path attachment

Let H be any normalized frequency-two graph, with distinct nonadjacent old vertices x,y. Add two vertices u,v, edges xu of weight a, yv of weight b, and uv of weight c, with no other new edges; reduce x,y singleton weights by a,b. Assume a,b,c>=0, a+c<=1, b+c<=1, and the reductions are feasible. Let P(a,b,c) denote W of the normalized four-vertex path x-u-v-y with these weights. We prove

    W(new) >= W(H) P(a,b,c) >= (9/16) W(H).

This is a multiplicative two-vertex interface inequality, not just cut-vertex gluing. The factor 9/16 is sharp (a=b=1/2,c=0; positive c approaches it). It is less than p=1-e^(-1), so by itself it cannot charge a general odd ear only one matching unit.

Put alpha=1-a, beta=1-b, K=(alpha-c)(beta-c)+c. Work first with alpha,beta>0 and extend by continuity (scale all three added masses toward zero and restore the corresponding singletons). Let A_ij be raw H cover weights where x,y are centers according to i,j in {0,1}; A=sum A_ij. Let B_j be raw H-x cover weights with center bit j at y, B=B_0+B_1. Similarly C_i for H-y, C=C_0+C_1, and D for H-x-y. These weights are nonnegative. Then

    F=W(H)=A+aB+bC+abD.
    W(new)=K A+a beta B+b alpha C+abD
       +a(beta-c)(A_10+A_11)+b(alpha-c)(A_01+A_11)
       +ab(A_11+B_1+C_1).

To derive the latter, if neither outer attachment edge is selected, the raw new pair has weight K. If just xu is selected, either x is covered only by xu, with v singleton or uv chosen (total a beta B), or x is an old center, with v singleton (a(beta-c)(A_10+A_11)); symmetric for yv. If both outer edges are selected, uv cannot be selected because a path of three edges is not a minimal star cover; each of x,y is either absent from the old cover or an old center, giving the four ab terms. This is exhaustive without double counting one-edge stars. In particular with independent isolated old x,y, F=1 and

    P=alpha beta K+a beta^2+b alpha^2+ab.

The following cone inequalities suffice. Removing a noncenter vertex from a raw cover deletes exactly one selected type and leaves a minimal cover, preserving center status of any other center. Thus A_00+A_01<=alpha B, A_01<=alpha B_1, A_00+A_10<=beta C, A_10<=beta C_1, B_0<=beta D, C_0<=alpha D. The raw vertex-deletion lemma gives A>=alpha B, A>=beta C, B>=beta D, C>=alpha D; nonadjacency of x,y is needed for the latter two raw row sums.

Scale A_ij by alpha beta, B_j by beta, C_i by alpha, leaving D unchanged; use U,V,X,Y for the scaled A_00,A_01,A_10,A_11, B'_0,B'_1,C'_0,C'_1 for the scaled B,C terms, and A'=U+V+X+Y, B'=B'_0+B'_1, C'=C'_0+C'_1. Put s=A'-B', t=A'-C', d=A'-D. The cone inequalities imply

    0<=s,t<=d, X+Y>=s, V+Y>=t,
    B'_1>=max(V,d-s), C'_1>=max(X,d-t).

Consequently, with z=max(0,s+t-d),

    beta B'_1+alpha C'_1+alpha beta Y
      >= beta(d-s)+alpha(d-t)+alpha beta z.

Indeed both excesses B'_1-(d-s), C'_1-(d-t) are at least max(0,z-Y); and alpha+beta>=alpha beta. Using F=A'-a beta s-b alpha t-ab d in the exact new formula, subtraction gives

    W(new)-P F >= ab(P+alpha+beta-1)d
       +a beta(P-a beta-alpha c-b)s
       +b alpha(P-b alpha-beta c-a)t
       +ab alpha beta max(0,s+t-d).

For d=0 this is nonnegative. For d>0 it is a piecewise-linear function of (s/d,t/d) on the unit square cut along the diagonal s+t=d, so it suffices to check its four corners. At (0,0) the coefficient is ab(P+alpha+beta-1)>=0 since P>=ab>=a+b-1. At (1,0) the coefficient simplifies to a[alpha beta (K-c)+b alpha^2]>=0; at (0,1) it is the symmetric expression. At (1,1) it simplifies to

    alpha beta [(1-alpha beta)(K-c)+ab(alpha+beta-c)] >= 0.

Here K-c=(alpha-c)(beta-c)>=0. This proves W(new)>=P F without any numerical premise.

For the sharp lower bound on P, at c=0, P_0=(1-a+a^2)(1-b+b^2). Moreover P=P_0+alpha beta c(c+a+b-1). If a+b>=1 this is at least P_0>=9/16. Otherwise put h=a+b<=1 and j=ab<=h^2/4. Completing the square in c gives

    P >= 1-h+h^2-(1+h)j+j^2-(1-h+j)(1-h)^2/4.

The right side is strictly decreasing in j on [0,h^2/4], since its derivative is -(1+h)+2j-(1-h)^2/4<0. At j=h^2/4 write r=1-h; the expression equals (9+5r^2-2r^3)/16>=9/16. This also establishes the standalone path minimum. The attached path may complete a cycle of length at least five; x,y may share other neighbors or be in the same component of H.

## 3. Cover ordering for subcubic graphs of girth at least five

Let G be a normalized frequency-two graph, maximum degree three, girth at least five. Let I be a maximum independent set of size i, C=V(G) minus I of size b=n-i, e=|E(G[C])|, h=sum_{v in C}(3-deg_G(v)), and D=h+e. Every vertex of C has an I-neighbor. Start with normalized I (weight one) and insert C, always normalizing the current induced restriction. The sum of the degrees at the times of insertion is the number of I-C edges plus e, so the sum of deficits from three is exactly D, for every ordering. If r is the number of degree-one insertions, the degree counts satisfy n_1=r,n_2=D-2r,n_3=b-D+r. Define

    q1=3/4, q2=19/27, q3=175/256,
    R=q1*q3/q2^2=382725/369664 > 1,
    T=q1/q2=81/76 > 1,
    Q=R^2*T=11864752475625/10385511940096.

The product from Section 1 is q3^b (q2/q3)^D R^r. Call a vertex in C special if it has exactly one neighbor in I; their induced subgraph has maximum degree two and no cycles of length <5. Write u for their number. Select in this induced graph an induced disjoint union of j singletons and m edges (no edges between the chosen blocks). Insert all selected blocks first. Each singleton has degree one at insertion; each edge has two endpoints with one old neighbor each, distinct because G has no triangle, nonadjacent because I is independent. Section 2 applies: its factor q1^2 improves the ordinary q1*q2 by T. The remaining insertions may follow arbitrarily. In a notional sequential order inside each pair, r>=j+m. Thus

    W(G)>=q3^b (q2/q3)^D R^(j+m) T^m.

One can choose the blocks so that R^(j+m) T^m >= Q^(u/5). Here is an explicit componentwise packing, with A=RT and B=R as the gains for a pair and a singleton respectively, and Q=AB. A path or cycle of length l=3k has k pairs separated by one unchosen vertex; for l=3k+1 (k>=2), use k pairs separated by gaps, one gap of length two; for l=3k+2 (k>=1), use k pairs and one singleton separated by single gaps. These cyclic patterns also work on paths. Paths of 1,2,3,4 vertices respectively use a singleton, one pair, one pair, and a pair and singleton separated by a gap. The needed comparisons reduce to B^5>=Q, A^5>=Q^3, A^10>=Q^7, and Q>=1 (A^5>=Q^2 follows). All hold by rational cross multiplication, equivalently R^3>=T, T^2>=R, T^3>=R^4. For the 3k+1 pattern the worst k>=2 is k=2, for 3k+2 the worst is k=1; this follows by multiplication by A^5>=Q^3. Hence the claimed packing gain holds for all component sizes. It follows that

    W(G)^5 >= [q3^b (q2/q3)^D]^5 Q^u.                 (A)

In particular this bound is entirely analytic and depends only on the support graph, not its individual masses.

## 4. A finite residual list for the subcubic girth-five class

By Agent39's inclusion-maximal Tutte–Berge barrier and factor-critical block gluing, it is enough to prove W>=p^((n-1)/2) on every 2-connected factor-critical odd-order graph in the class (the class is hereditary under induced subgraphs and blocks). For n<=7 the existing exact deficit-three theorem suffices. Here n>=9 is odd, i<=(n-1)/2 because deleting a vertex of C leaves a perfect matching covering I. The total deficit from degree three in G is 3n-2|E(G)|, an odd positive integer. Since I is independent, D=(3(b-i)+3n-2|E(G)|)/2 >= D0=(3(b-i)+1)/2. Also u>=U0=max(0,2b-3i): the cross-edge count is at most 3i and every nonspecial C vertex has at least two I-neighbors. Thus (A) implies

    W^5 >= [q3^b (q2/q3)^D0]^5 Q^U0.                (B)

For the independence bound use Cames van Batenburg, Goedgebeur and Joret, *Large Independent Sets in Triangle-free Cubic Graphs: Beyond Planarity*, Advances in Combinatorics 2020:7, [arXiv:1911.12471v2](https://arxiv.org/abs/1911.12471), Corollary 8, retrieved 2026-12-03 via the indexed primary PDF text. Every 2-connected triangle-free subcubic graph has i>=3n/8 except six explicitly classified graphs of orders 11,14,14,19,19,22, and universally i>=3n/8-1/4. Consequently for our odd n use i0=ceil(3n/8) except 11,19, where i0=ceil(3n/8-1/4). The right side of (B) increases with i: after increasing i by one, b decreases by one, D0 decreases by three, U0 decreases by at most five, and the multiplicative factor before the fifth power is at least q3^(-1)(q2/q3)^(-3)/Q>1. So i=i0 is safe.

Let P0=55/87>p, since the exponential series through 1/6! plus the upper tail 8/(7*7!) is <87/32. All remaining comparisons are rational. At ordinary n and n+8, b increases by five, D0 by three, U0 is nondecreasing. Thus the bound in (B) increases relative to P0^(5(n-1)/2), since q3^2 q2^3>P0^4. The following finite comparisons certify all higher odd orders by the four residue classes:

| n | i0 | D0 | U0 | bound (B) >= P0^(5(n-1)/2) |
|---:|---:|---:|---:|:---:|
|9|4|2|0|no|
|11|4|5|2|no|
|13|5|5|1|no|
|15|6|5|0|no|
|17|7|5|0|yes|
|19|7|8|3|no|
|21|8|8|2|no|
|23|9|8|1|no|
|25|10|8|0|yes|
|27|11|8|0|yes|
|29|11|11|3|no|
|31|12|11|2|yes|
|33|13|11|1|yes|
|35|14|11|0|yes|
|37|14|14|4|yes|

Order nine is also settled without a weighted certificate. Here i=4,b=5. At most two of the four I vertices can have degree three: three distinct triples in the five-element set C, with pairwise intersection at most one (by C4-freeness), would have union of size at least 9-3=6. So the cross-edge count is at most ten, giving D=3b-e-|E(I,C)|>=ceil((15-|E(I,C)|)/2)>=3. Thus W>=q3^2 q2^3>P0^4.

**Conclusion.** In the maximum-degree-three, girth-at-least-five frequency-two class, every possible minimum counterexample is a 2-connected factor-critical graph of order in {11,13,15,19,21,23,29}. This is a finite reduction for that infinite class, not a proof of the entire class, and not a solution of unrestricted Conjecture 8.2. In particular all order-nine subcubic girth-five cores are excluded analytically, independently of the ongoing general order-nine moment search. For girth at least six the same independence theorem has no exceptional graphs, but we have not separately optimized that case.

## 5. Diagnostics and next steps

The exact Fraction checker [ear_agent9.py](../sims/ear_agent9.py) enumerates minimal star covers directly and checks the four-vertex path polynomial, the two-boundary inequality on 800 seeded arbitrary-core attachments and the path bound on 5,525 rational profiles; all passed locally. It also checks the finite rational order table and packing constants. The analytic proofs do not depend on these sampled profiles. Seek an extension to longer path attachments, improved finite-order combinatorial reduction for the seven remaining odd orders, and higher-degree/higher-frequency bounds. Exact source statement, independent review, and later priority of the new inequalities remain unconfirmed.
