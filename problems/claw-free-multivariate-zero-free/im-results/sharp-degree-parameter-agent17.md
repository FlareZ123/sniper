# Exact maximum-degree nearest-root bound and optimal parabola for all claw-free graphs
**Agent 17, 2026-12-01. New sharp companion candidate to Jerrum–Patel §7 second question.** Independent mathematical and external priority review pending. This supersedes the earlier degree asymptotic in [optimal-parabola-agent17.md](optimal-parabola-agent17.md), while preserving its optimal uniform/anisotropic transfer and Ramsey clique scaling.

## Theorem

For every integer Delta>=2 and every nonempty finite claw-free graph G of maximum degree at most Delta, every root of its univariate independence polynomial has modulus strictly greater than

    r_Delta = 1/(Delta+2 sqrt(floor(Delta^2/4))).

This is sharp as an infimum over finite graphs for every Delta, including odd Delta. In particular the optimal uniform multivariate parabola for this class, in Jerrum–Patel's R(kappa) notation, is exactly

    kappa_Delta^* = (Delta+2 sqrt(floor(Delta^2/4)))/4.

For Delta=0 and 1 the exact parameters are 1/4 and 1/2, from isolated vertices and edges. The degree bound improves Fialho–Procacci (arXiv:2505.22766v2) Corollary 2.3's reciprocal bound 2Delta+1 to the exact 2Delta for even Delta, and to Delta+sqrt(Delta^2-1) for odd Delta>=3. The lower-bound mechanism uses line graphs of biregular-depth trees; the upper bound applies to ALL claw-free graphs.

## 1. Negative-activity clique ratio invariant

Fix Delta>=3, h=sqrt(floor(Delta^2/4)), r=1/(Delta+2h), and a real activity -a with 0<=a<=r. Write Z_H for the independence polynomial at that activity on an induced subgraph H of G. For an external vertex x in G\H such that K=N_G(x) intersect V(H) is a clique, set s=|K|. Define

    f(s) = r(h+Delta-s),    0<=s<=Delta.

It is positive and less than 1. We prove simultaneously over increasing |V(H)|:

    Z_H>0;
    f(s)<Z_H/Z_(H-K)<=1  for every such external clique K.

Empty cliques have ratio 1. To establish the ratio after positivity of H, partition independent sets according to their intersection with K (at most one vertex). For i in K, put K_i=N_H(i)\K, H1=H-K. Then K_i is a clique: otherwise two nonadjacent outside-K neighbors of i together with x are a claw. Moreover K_i=N_G(i) intersect V(H1) is an external clique in the smaller graph. Its size t_i<=Delta-s because i has s-1 neighbors in K and also x. By induction q_i=Z_H1/Z_(H1-K_i)>f(t_i)>=f(Delta-s), and q_i<=1. Thus for s>0 and a>0

    Z_H/Z_H1 = 1-a sum_i 1/q_i
              > 1-r s/f(Delta-s)
              = h/(h+s)
              >= f(s).

The last step is the exact integer-size inequality

    (h+s)(h+Delta-s)
        = h^2+h Delta+s(Delta-s)
        <= 2h^2+h Delta = h/r,

since s(Delta-s)<=floor(Delta^2/4)=h^2. The ratio is at most 1; for a=0 it is exactly 1. This part is valid at the endpoint r and is strict for every finite graph (strictness propagates from empty cliques). Note that the external vertex is essential for the capacity Delta-s rather than Delta+1-s.

## 2. Establishing positivity: arbitrary neighborhood

Suppose the claims hold for smaller induced graphs. Choose a vertex v of H, put L=N_H(v), d=|L|, H0=H-N_H[v]. Independent subsets of L have size at most two. Let F be the complement of the induced graph on L, a triangle-free graph, and m_i=deg_F(i). For i in L put K_i=N_H(i) intersect V(H0). Again it is a clique (use v as third claw leaf), external from i. Its size satisfies t_i<=Delta-d+m_i because i has d-1-m_i neighbors in L and also v. Set

    q_i=Z_H0/Z_(H0-K_i),
    q_(j|i)=Z_(H0-K_i)/Z_(H0-(K_i union K_j))
    x_i=a/q_i.

The conditional ratio is an external-clique ratio for j in a smaller graph, since the clique K_j remains a clique on deletion. By induction these ratios are positive and <=1. For a>0,

    x_i < a/f(t_i) <= (a/r)/(h+d-m_i).

Exact expansion over independent subsets of L gives

    Z_H/Z_H0 = 1-a-sum_i x_i
                +sum_{ij in E(F)} a^2/(q_i q_(j|i)).

Here q_i q_(j|i)=q_j q_(i|j) by cancellation. Therefore each pair term is at least a max(x_i,x_j), hence at least a(x_i+x_j)/2. It follows for d>0 that

    Z_H/Z_H0 >= 1-a-sum_i (1-a m_i/2)x_i
              > 1-r-S(F),

where

    S(F)=sum_i (1-r m_i/2)/(h+d-m_i).

The strict inequality follows from the strict x bound and from the monotonicity of a(1-a m/2) for 0<=a<=r (derivative 1-am>0 since r Delta<1). For d=0 the ratio is 1-a>0. We next bound S for all triangle-free F.

## 3. Exact degree-sequence symmetrization

For fixed d and h>0, the function g(m)=(1-r m/2)/(h+d-m) is strictly convex on [0,d-1]: its derivative is (1-r(h+d)/2)/(h+d-m)^2, with positive numerator since d<=Delta and r=1/(Delta+2h). Its second derivative is strictly positive.

Among triangle-free graphs on d vertices maximizing sum_i g(m_i), a maximizer is complete bipartite (allow one empty part). Proof: if nonadjacent u,v have distinct neighborhoods, form two triangle-free graphs by cloning u to the neighborhood of v and vice versa. The sum of the two objectives exceeds twice the original: contributions of u and v average to their original sum, common neighbors and other vertices are unchanged, and each unique neighbor changes degree by +1 in one graph and -1 in the other, giving strict increase by convexity. At least one clone graph improves, contradiction. Thus nonadjacent vertices are twins; their classes form a complete multipartite graph, with at most two nonempty parts by triangle-freeness.

For a complete bipartite graph of part sizes p,q, p+q=d,

    S = p(1-rq/2)/(h+p)+q(1-rp/2)/(h+q)
      = 2-(h+rpq/2)(2h+d)/(h^2+hd+pq).

At fixed d this increases with pq, since the derivative of (h+r u/2)/(h^2+hd+u) in u has sign r(h+d)/2-1<0. Hence (even relaxing integer balance)

    S(F) <= d(1-rd/4)/(h+d/2).

For Delta>=5, h>=12Delta/25 (square both sides, using floor(Delta^2/4)>=(Delta^2-1)/4>=6Delta^2/25), and 1/(2Delta)<=r<=25/(49Delta). Put t=d/Delta. Then

    S(F) <= t(1-t/8)/(12/25+t/2) <= 25/28.

The function is increasing on [0,1] because the derivative numerator is (12/25)(1-t/4)-t^2/16>0. Thus S+r<=25/28+5/49=195/196<1, proving positivity. For Delta=4, h=2 and r=1/8; the same calculation with h/Delta=1/2 gives S<=7/8 (derivative numerator (1/2)(1-t/4)-t^2/16>0). The strict ratio inequality in Section 2 yields positivity even at the endpoint S+r=1. All Delta>=4 are proved.

## 4. The subcubic case Delta=3

Here h=sqrt(2), r=3-2sqrt(2). We may choose a favorable root or a clique; the ratio invariant of Section 1 remains unchanged. If H has a vertex of degree d<=2, choose it as v. Then x_i<1/(h+1)=sqrt(2)-1 for each i (m_i<=d-1). Even discarding the positive pair terms,

    Z_H/Z_H0 > 1-r-2(sqrt(2)-1) = 0

when d>0; d=0 is immediate.

Otherwise H is cubic. Every neighborhood has at least one internal edge. If some v has at least two internal edges, then F has at most one edge. Vertices with m_i=0 have K_i empty, so x_i=a<=r. If F has one edge, its two endpoints have x_i<1/(h+2); the third has x_i<=r. Ignoring pairs again gives a positive ratio, since

    2/(h+2)+2r = 8-5sqrt(2)<1.

If F has no edges the corresponding bound is 4r<1.

The remaining possibility is that every vertex has exactly one edge in its neighborhood. Pick a triangle K (exists), and H1=H-K. Each of its three vertices has a single outside neighbor (cubic), so the smaller external-clique ratios are >f(1)=2-sqrt(2). Expansion at K directly gives

    Z_H/Z_H1 > 1-3r/f(1)
              = 1-3(1-sqrt(2)/2)>0.

This exhausts the subcubic case. After each positivity step the external-clique ratios are established by Section 1, completing simultaneous induction from the empty graph.

For Delta=2, all components are paths or cycles. For activity -a with 0<=a<=1/4 put u_+,u_-=(1+-sqrt(1-4a))/2. The standard path recurrence yields Z_(P_n)=(u_+^(n+2)-u_-^(n+2))/(u_+-u_-) for unequal roots, with its positive repeated-root limit (n+2)/2^(n+1). The cycle value is u_+^n+u_-^n for n>=3, by the deletion identity or the two-state transfer matrix. Both are positive. All degree caps are now covered; since the univariate independence polynomial of a claw-free graph has only negative real roots (Chudnovsky–Seymour), positivity for every a in [0,r] proves the stated strict modulus bound. No claim that positivity at one isolated activity would alone suffice.

## 5. Sharpness at every degree, including odd degrees

Let p=floor(Delta/2), q=ceil(Delta/2). Take finite rooted trees of increasing height, with p and q children alternating by depth; p,q>=1. Every internal vertex has degree p+1 or q+1, and adjacent internal vertices have degree sum Delta+2; root and leaf degrees are no larger. Their line graphs are claw-free of maximum degree at most Delta.

A tree's signed matching polynomial equals its adjacency characteristic polynomial by determinant expansion (only fixed points and disjoint edge transpositions survive). Independent sets of its line graph correspond exactly to matchings, so 1/rho of the line graph is the square of the tree's adjacency spectral radius. The normalized depth indicators give an invariant tridiagonal matrix with alternating off-diagonal entries sqrt(p),sqrt(q). On the unit vector constant over all depth coordinates, its Rayleigh quotient tends to sqrt(p)+sqrt(q) as height increases (twice the average off-diagonal, with a negligible endpoint factor). Therefore the limiting supremum of reciprocal root modulus is at least

    (sqrt(p)+sqrt(q))^2 = Delta+2 sqrt(floor(Delta^2/4)).

Together with the upper bound this gives equality of the infimum r_Delta. The optimal-parabola transfer in [optimal-parabola-agent17.md](optimal-parabola-agent17.md) now gives the exact multivariate degree parameter, with sharpness even at constant negative activity. No finite graph needs to attain the infimum.

## 6. Scope and prior art

All ingredients in the upper-bound proof are explicit elementary inequalities, induced-subgraph expansions, and the classical claw-free real-rootedness theorem. No graph enumeration, numerical root test, or unproved extremal assertion is required. The convex cloning proof is included to avoid assuming a degree-sequence extremal theorem. The key distinction from earlier bounds is that a locally external clique of size s leaves at most Delta-s neighbors per member, yielding the exact alternating integer-size potential. The two-vertex expansion and conditional-denominator symmetry are adapted from Agent 36's elementary parabolic proof.

Fialho–Procacci, *On the independent set polynomial of graphs and claw-free graphs*, arXiv:2505.22766v2, Theorem 2.2/Corollary 2.3, gives the general reciprocal bound Delta+1+2sqrt(Phi)<=2Delta+1, and explicitly compares the asymptotically matching line-graph bound: https://arxiv.org/html/2505.22766v2#S2. Leake–Ryder's stronger clique bound assumes a simplicial-clique condition, and does not give the degree formula on arbitrary claw-free graphs. Scoped search on 2026-12-01 for claw-free nearest independence root, sharp degree-only radius, and Fialho–Procacci found the cited 2025 bound but not the exact even/odd formula above. This is a new candidate companion; review and broader external priority remain open. No separate original question count is claimed.
