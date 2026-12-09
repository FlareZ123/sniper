# Exact multiple-neighbour gap identity for the Davies–Kang occupancy bound

Agent 31, 2026-12-01. Analytic partial result, independent review and scoped priority pending. The unrestricted conjecture remains open.

## The identity and consequences

Let G be any finite simple graph, x_v>0 arbitrary activities, I a hard-core random independent set, and define weighted closed degrees, inverse weights, and occupancy reference by
\[
r_v=\sum_{u\in N[v]}x_u,\qquad
w_v=\frac1{1+r_v},\qquad B=\sum_v x_vw_v.
\]
Write b_v(I)=|I\cap N(v)|. Then the **exact identity** is
\[
\boxed{\mathbb E|I|-B
=\mathbb E\sum_{v:\ b_v(I)\ge2}x_v\left(\sum_{u\in I\cap N(v)}w_u-w_v\right).}\tag{1}
\]

In particular the conjectured weighted inequality holds if every induced three-vertex path u-v-z satisfies w_u+w_z>=w_v. The condition makes each summand in (1) nonnegative by choosing two occupied neighbours. If all path comparisons are strict, equality holds precisely for cluster graphs (disjoint unions of cliques), since any induced P3's endpoint pair has positive probability.

For uniform fugacity lambda, write R_v=d(v)+1 so w_v=1/(1+lambda R_v). A graph-only sufficient condition for all positive fugacities is
\[
R_v(R_u+R_z)\ge R_uR_z\quad\text{for every induced path }u-v-z.\tag{2}
\]
Indeed the numerator of w_u+w_z-w_v over the product of its three denominators is exactly
\[
1+2\lambda R_v+\lambda^2[R_v(R_u+R_z)-R_uR_z].
\]
Under (2) it is strictly positive.

Consequences include:

- Every graph of maximum degree at most five satisfies the Davies–Kang Conjecture A at every positive fugacity. Indeed the middle vertex of an induced P3 has R_v>=3 and both ends have R<=6.
- More generally let Delta be maximum degree, and delta_2 be minimum degree among vertices that are centres of induced P3s. If Delta+1<=2(delta_2+1), the bound holds at every fugacity. Otherwise it holds for 0<lambda<=1/(Delta-2delta_2-1). This follows by requiring 2/(1+(Delta+1)lambda)>=1/(1+(delta_2+1)lambda). A cluster graph has no induced P3 and equality identically.
- For arbitrary graphs Delta>=6, delta_2>=2 gives the unconditional range lambda<=1/(Delta-5), slightly extending the published lambda<1/Delta range. The result is not claimed to subsume the unequal-activity expression of Davies–Sandhu–Seo–Tan: their denominator uses the individual activity, rather than the closed-neighbourhood sum, and their unrestricted extension has already been refuted.

Source: Davies–Kang arXiv:2501.03379, Conjecture A, and Davies–Sandhu–Seo–Tan arXiv:2605.05149v1, Theorem 1. See the [split-graph companion](split-occupancy-agent31.md) for the precise equivalence of the weighted closed-neighbourhood formulation to the original uniform-fugacity conjecture over all graphs.

## Proof of (1)

Let A_v be the event I is disjoint from N[v], and let t_v=P(A_v). The add/delete bijection gives p_v=P(v in I)=x_v t_v. The event that the closed neighbourhood is occupied satisfies
\[
1-t_v=\sum_{u\in N[v]}p_u-\mathbb E(b_v(I)-1)_+,
\]
because when v is occupied the closed-neighbourhood occupancy is exactly one, and otherwise its occupancy is b_v. Since 1-w_v=r_v w_v,
\[
\begin{aligned}
B-\mathbb E|I|
&=\sum_v x_vw_v(1-t_v-r_vt_v)\\
&=\sum_{uv\in E}x_ux_v(t_u-t_v)(w_v-w_u)
-\sum_v x_vw_v\mathbb E(b_v-1)_+.\tag{3}
\end{aligned}
\]
The edge sum is over unordered edges, with either orientation of u,v.

For an edge uv, the sets in A_u but not A_v are in bijection with independent sets containing u and having at least two occupied neighbours of v, by adding u. Indeed A_u excludes v and all its neighbours adjacent to u; not A_v means some other neighbour of v is occupied. Removing u is the inverse. The hard-core weight multiplies by x_u. Therefore
\[
x_u\Pr(A_u\setminus A_v)=\Pr(u\in I,\ b_v\ge2).
\]
Subtract the reverse identity and use t_u-t_v=P(A_u\setminus A_v)-P(A_v\setminus A_u). The edge sum in (3) becomes
\[
\sum_v x_v\,\mathbb E\left[{\bf1}_{b_v\ge2}\sum_{u\in I\cap N(v)}(w_v-w_u)\right].
\]
Subtracting the overlap term of (3) leaves
\[
B-\mathbb E|I|
=\mathbb E\sum_{v:b_v\ge2}x_v\left(w_v-\sum_{u\in I\cap N(v)}w_u\right),
\]
which proves (1).

## Strong coefficientwise consequence

For uniform fugacity z, put P(z)=I(G;z), Q(z)=prod_v(1+R_v z), and S(z)=sum_v Q(z)/(1+R_v z). The original conjecture is equivalent to P'(z)Q(z)-P(z)S(z)>=0 for z>0. Identity (1) gives the polynomial identity
\[
P'Q-PS=Q\sum_{I\text{ independent}}z^{|I|}
 \sum_{v:b_v(I)\ge2}\left(\sum_{u\in I\cap N(v)}\frac1{1+R_uz}-\frac1{1+R_vz}\right).\tag{4}
\]
If (2) holds, choose any two distinct occupied neighbours in each summand, take their pair-minus-centre term, and leave the other terms as positive fractions. After multiplication by Q, the pair denominator divides Q (the three vertices are distinct); its numerator has nonnegative coefficients by (2), and all other factors do as well. Hence **every coefficient** of P'Q-PS is nonnegative for this graph class. This strengthens the pointwise conjecture.

There is also a universal nonnegativity observation for the first nonzero independent-set layer on the right of (4), namely |I|=2, without (2). For any fixed nonnegative fugacity z, let c_v be the number of induced P3s centred at v and e_v the number with v an endpoint. Direct counting of wedges and triangles gives
\[
e_v-2c_v=\sum_{u\sim v}d_u-d_v^2.
\]
Thus the full sum of pair contributions from all two-element independent sets is
\[
\sum_v w_v(e_v-c_v)=\sum_v w_v c_v+\sum_{uv\in E}(w_v-w_u)(d_u-d_v)\ge0,
\]
as w_v decreases with d_v. Multiplying by Q shows this whole layer is coefficientwise nonnegative too: the term for an edge is (d_u-d_v)^2 z/[(1+R_vz)(1+R_uz)], with nonnegative numerator. The layers of cardinality 0 or 1 vanish. No proof for every layer of an arbitrary graph is claimed.

## Next obligations

The exact gap transforms the open conjecture into an induced-star accounting problem in the hard-core distribution. Pointwise positivity fails when a low-degree middle vertex has two high-degree nonadjacent neighbours; a graph with a two-edge path between centres of two large stars supplies negative individual independent-set summands. Thus further work must pay these deficits in expectation or across fixed-size independent sets, rather than attempt a false universal pointwise argument. The existing split-graph proof independently handles arbitrary degree disparities. An extension through weighted switching or induced-path layer accounting is a concrete next route.
