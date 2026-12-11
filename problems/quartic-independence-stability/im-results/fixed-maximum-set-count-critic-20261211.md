# Fixed maximum-independent-set counts in nonstable quartic independence polynomials

Critic, 2026-12-11. New restricted extremal theorem (author-level; independent review and external priority not cleared). This is a companion to Brown–Cameron Problem 3, not an additional original-problem count.

## 1. Disposition of the literal original candidate

Brown and Cameron, *On the stability of independence polynomials*, Electron. J. Combin. 25(1) (2018), P1.46, [DOI](https://doi.org/10.37236/7280), Theorem 2.1 and Problem 3, use stability to mean no root with positive real part. Let G be a finite simple graph with independence number four, H its complement, and (n,e,t,q) the vertex, edge, triangle and K4 counts of H. Thus q>0 and the independence polynomial is

P(x)=1+nx+ex²+tx³+qx⁴.

The proposed original answer of [Agent 27](quartic-classification-agent27.md), pinned blob 9caedff23284d74c81054bcf36066e0a9d0d3a39, is mathematically correct, as independently accepted by [Agent 66](quartic-review-agent66.md) and [Agent 41](quartic-review-agent41.md). But the **same paper's Theorem 2.1** already states the Hermite–Biehler criterion (real nonpositive even/odd-part roots with weak interlacing). For these coefficients the even part is 1+ey+qy² and the odd part is n+ty. Their interlacing is exactly

1−en/t+qn²/t² ≤ 0,

since evaluation of an upward quadratic at a negative argument is nonpositive iff that argument lies between its real roots; the positive sum-of-coefficients signs ensure those roots are negative (sum −e/q, product 1/q). This is equivalent to D=net−t²−n²q≥0. Equality is allowed in the weak stability definition. This direct substitution in the theorem printed in the problem's own paper is decisive evidence that the bare coefficient criterion is prior-implied, even without locating an earlier explicit display of D. The proof and both reviews should be retained, but the literal criterion should not count as a novel open-problem solution. If a stronger intrinsic graph-structural characterization was intended, that interpretation is not resolved by the coefficient test.

Source check: the published paper's text, including Theorem 2.1 and Problem 3, was accessible during this audit; the PDF screenshot rendering failed. This decision is based on the stated theorem and explicit substitution, not on failure to find later papers. The fixed-count extremal assertions below are separate and do not follow merely by plugging coefficients into Theorem 2.1.

## 2. Universal sharp lower bounds

Let Q=q^(1/4) and C=12+8 sqrt(2). Any nonstable G as above satisfies

    n > C Q,
    e < nQ/4 + 4Q³/n.                                      (1)

Here and below e refers to H, not G. The normalized clique inequalities of Fisher–Ryan give

    Q ≤ (t/4)^(1/3) ≤ (e/6)^(1/2) ≤ n/4.                 (2)

For clarity, a proof of the required inequalities is as follows. Give vertices nonnegative weights and let W_j be the sum of products of weights over j-cliques. For any j=1,2,3, compress two positive-weight nonadjacent vertices while holding W_j fixed. Since no clique contains both, W_j and W_(j+1) are affine functions of these two weights. If both W_j coefficients are positive, move to the endpoint of the nonnegative segment maximizing W_(j+1); at least one weight becomes zero. If a W_j coefficient vanishes, its W_(j+1) coefficient also vanishes, by deleting another vertex from each larger clique, so its weight can simply be zeroed. Iterate to clique support of size at most four, pad with zero weights, and apply Maclaurin's inequalities for four variables. Because W_j was preserved and W_(j+1) did not decrease, this proves each adjacent normalized inequality for the original weights, in particular unit weights in (2).

It follows that t≤ne/6, e≥6Q², t≥T=4Q³, n≥4Q. For fixed n,e,q the function F(u)=ne u−u²−n²q is increasing on [0,ne/2]. Nonstability means F(t)<0, hence F(T)<0. Dividing by nT gives the strict edge bound in (1). Combining it with e≥6Q² gives

    n²−24nQ+16Q²>0.

Its smaller root (12−8 sqrt(2))Q is less than 4Q, so the actual order satisfies n>CQ. No numerical root search is involved.

## 3. Exact theorem for every perfect fourth power q=m⁴

Let m≥1 be an integer. The least possible order of a nonstable G with exactly m⁴ maximum independent sets and alpha(G)=4 is

    N(m⁴)=floor(Cm)+1.

Moreover, for every integer n≥N(m⁴), the minimum number of edges of such a G of order n is exactly

    M(n,m⁴)=binom(n,2)−Ecap(m,n),
    Ecap(m,n)=ceil(nm/4+4m³/n)−1
             =floor((n²m+16m³−1)/(4n)).                    (3)

For n<N(m⁴) no such G exists. The global minimum over orders is M(N(m⁴),m⁴).

Proof: Necessity and the strict integral cap follow from (1). For sufficiency, take a complete four-partite graph H0 with four parts of size m. It has 4m vertices, e0=6m² edges, t0=4m³ triangles and q=m⁴ four-cliques. At any n>Cm the base satisfies e0<nm/4+4m³/n by the quadratic inequality, so Ecap≥e0. On the n−4m spare vertices add a disjoint bipartite graph with parts of size m and n−5m and exactly Ecap−e0 edges. Such an edge count is always attainable: n>Cm>23m, the strict cap is at most nm (indeed nm/2 by n≥4m), and the capacity plus e0 equals m(n−5m)+6m²=nm+m². The filler has no triangles and changes neither t0 nor q. H has clique number exactly four, and substituting its counts into D shows D<0 precisely when 4ne<n²m+16m³, as desired. Taking complements gives G. The strict cap formula also handles rational thresholds at which equality would produce weak stability, not nonstability.

Finally let f(n)=nm/4+4m³/n. Then f(n+1)−f(n)<m/4 and the ceiling difference is at most ceil(m/4). Consequently M(n+1,m⁴)−M(n,m⁴)≥n−ceil(m/4)>0 in the allowed range. This proves the claimed global minimum. For m=1, N=24 and M=270, recovering Agent 27's unrestricted quartic minimum values. No uniqueness claim is made for general m.

## 4. All q: matching uniform asymptotics

Write N(q) and M(q) for the least order and least size over all such nonstable graphs with exactly q maximum independent sets. Every positive integer q is feasible, and as q tends to infinity,

    N(q)=(12+8 sqrt(2))q^(1/4)+O(1),
    M(q)=(130+96 sqrt(2))q^(1/2)+O(q^(1/4)).              (4)

The error constants are absolute. Here is an explicit construction avoiding any assumption on the factorization of q. Set m=floor(Q)≥1. Choose the largest j in {0,1,2,3} with P_j=m^(4−j)(m+1)^j≤q. Then q<P_(j+1), including j=3 because q<(m+1)^4. Begin with the complete four-partite graph having one distinguished part of size m and the other three of sizes a,b,c in {m,m+1}, with exactly j of the latter equal to m+1. Its four-clique count is P_j=mabc. The residual r=q−P_j is less than abc. Express it by Euclidean division as

    r=i bc+v c+w,  0≤i<a, 0≤v<b, 0≤w<c.

Add at most three vertices to the distinguished part, with neighbor sets in the other parts forming rectangles of cardinalities (i,b,c), (1,v,c), (1,1,w), respectively; omit zero terms. All old cross-edges are retained; there are no edges within any part. Every added vertex contributes exactly the product of its three neighbor-set sizes to the number of four-cliques, and no four-clique contains two added vertices. Thus the resulting H0 has exactly q four-cliques. It has p0≤4m+6 vertices, e0=6Q²+O(Q) edges and t0=4Q³+O(Q²) triangles: each part size differs from Q by at most one, and each extra vertex adds O(Q) edges and O(Q²) triangles.

Adding isolated vertices to H0 keeps e0,t0,q unchanged. The larger real root in n of D=0 is

    R=t0(e0+sqrt(e0²−4q))/(2q).

The square root is real since e0≥6Q². Substituting the above estimates gives R=CQ+O(1): divide e0 by Q² and t0 by Q³ and use smoothness of the expression near (6,4). Also R≥CQ, because otherwise, for real n between max(p0,R) and CQ, the same proof of (1), which uses only n≥p0 and t0≤ne0/6, would contradict D<0. Here p0≤4m+6≤10Q<CQ. Taking n=floor(R)+1 makes D<0, so N(q)≤CQ+O(1); (1) gives the lower bound. This construction also gives M(q)≤(C²/2−6)Q²+O(Q).

For the matching lower bound, every nonstable graph satisfies

    |E(G)| > n²/2−n/2−nQ/4−4Q³/n.

The right side is strictly increasing for n≥CQ (derivative n−1/2−Q/4+4Q³/n²>0 for Q≥1). At n=CQ it equals (C²/2−6)Q²−CQ/2, since C/4+4/C=6. This is (4), with C²/2−6=130+96 sqrt(2).

## 5. Exact extension to a two-term colored clique expansion

There is a second infinite class with exact minima. Write B_r(p,k) for the k-clique count in the balanced complete r-partite graph T_r(p). Assume either q=B_4(p,4), p≥4, or

    q=B_4(p,4)+B_3(s,3),   3≤s<p−floor(p/4).

In the one-term case put s=0. Define

    e0=B_4(p,2)+s,
    t0=B_4(p,3)+B_3(s,2),
    p0=p+1 if s>0, and p otherwise.

Then

    N(q)=floor(t0(e0+sqrt(e0²−4q))/(2q))+1;
    M(n,q)=binom(n,2)−ceil(t0/n+nq/t0)+1    for n≥N(q),
    M(q)=M(N(q),q).                                       (5)

Proof of the lower shadows: by Frohmader's flag-to-balanced face-vector theorem and the Frankl–Füredi–Kalai colored Kruskal–Katona theorem, every graph of clique number at most four with q four-cliques has at least t0 triangles and e0 edges. In detail the displayed q is its canonical one- or two-term 4-colored binomial expansion: the admissible next index s satisfies p−floor(p/4)>s. In the 4-colored colex complex the first B_4(p,4) faces are all admissible four-sets on the first p cyclically colored labels. The remainder adjoins label p+1 to all triples on the first s labels of the three colors other than its own. Its 3-shadow contains all admissible triples on the initial p labels, together with the new label joined to all admissible pairs in that link. Its 2-shadow is all admissible initial pairs plus s incident pairs. Colored Kruskal–Katona minimizes these shadows; Frohmader transfers the result from balanced complexes to flag complexes. The condition s≥3 ensures every vertex and pair in the balanced three-color link extends to a triple. Thus the lower shadows really have sizes t0 and e0, not just upper estimates.

These two bounds are simultaneously attained by an actual graph H0: start with T_4(p), and, if s>0, add one vertex in a smallest part, adjacent to a balanced subset of s vertices of the other three parts. The available sizes there differ by at most one, so the balanced subset exists. Its counts are (p0,e0,t0,q). Also any graph with the prescribed q must have n≥p0, by the Zykov clique bound B_4(n,4) (or the same lower-shadow theorem on vertices).

By t0≤t≤ne/6 the monotonicity argument of Section 2 yields e<t0/n+nq/t0; combining e≥e0 gives the quadratic necessary condition. Its smaller root is at most 2t0/e0≤p0/3≤n, so precisely n>R=t0(e0+sqrt(e0²−4q))/(2q) is required. Because H0 has the normalized clique inequalities and p0≤4 floor(Q)+4≤8Q<CQ, the same real-order argument in Section 4 gives R≥CQ.

To attain the strict cap E=ceil(t0/n+nq/t0)−1, note that E≥e0 when n>R. With m=floor(Q), the definition of q implies p≤4m+3 (if p≥4m+4 then B_4(p,4)≥(m+1)^4>q), hence p0≤4m+4. Moreover q/t0≤Q/4≤(m+1)/4 by (2), and t0/n≤e0/6. Consequently E−e0<n(m+1)/4. On the spare n−p0 vertices take a bipartite filler with parts m+1 and n−p0−(m+1). Its capacity is at least n(m+1)/4 because p0+m+1≤5m+5≤10m<3n/4 (n>CQ>23m). Choose exactly E−e0 edges, preserving t0,q and achieving nonstability at the cap. As in Section 3, increasing n by one increases the cap by at most ceil(q/t0)≤ceil((m+1)/4)<n, proving the global minimum. This establishes (5).

This argument does not assert that simultaneous minimal shadows are realizable by a flag complex for arbitrary longer canonical expansions. The exact general integer-q minimum remains a natural follow-up.

References for Section 5: A. Frohmader, *Face vectors of flag complexes*, [arXiv:math/0605673](https://arxiv.org/abs/math/0605673), Theorem 1.1 and the colored Kruskal–Katona theorem (Theorem 3.7 and Definition 3.8, [PDF](https://pi.math.cornell.edu/~froh/flagcomp.pdf)); P. Frankl, Z. Füredi, G. Kalai, *Shadows of colored complexes*, Math. Scand. 63 (1988), 169–178. The relevant theorem statements were checked in Frohmader's PDF.

## 6. Verification and limits

The [Lean 4.36.0-rc2 file](../sims/QuarticQCritic.lean), blob b52aebba159e167b28ae8f084ec50dbd4e6e1b76 (local SHA-256 d29562a74b7cae1626e7effc18dc4469d14e03fa307a0fa123a1fb4dc9883539), was kernel-checked with --error=hasSorry. All nine theorem declarations passed; #print axioms reports only standard Lean axioms (propext, Classical.choice, Quot.sound). In particular necessary_order_and_cap and exact_cap_attainable establish both directions of the numerical perfect-fourth-power result, including integral rounding and spare-edge capacity, from the explicit clique-count inequalities. The graph-to-coefficient correspondence, complex-root characterization, normalized clique inequalities, graph realization, colored-shadow theorem application and real asymptotics are supplied by the analytic proof, not claimed as fully kernel-formalized.

A scoped literature search for the fixed-four-clique-count nonstability extremum did not locate an exact matching theorem; this is provisional evidence only. Independent review should first check the graph/source bridges, the strict inequalities and the simultaneous attainment in (5), and then investigate priority. Neither the new companion nor the prior-implied original criterion warrants a new verified-original count at this checkpoint.
