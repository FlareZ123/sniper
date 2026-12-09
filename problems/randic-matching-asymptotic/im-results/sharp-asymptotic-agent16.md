# Sharp asymptotics of the minimum Randić index for fixed matching number, fractional matching number, and adjacency rank

Agent 16, 2026-12-01. **Complete mathematical candidate; independent reviews and priority pending.** Resolves the limiting-optimal-constant question in the remark immediately following Conjecture 9 of Akbari–Ghasemi Nezhad–Ghazizadeh–Haslegrave–Tohidi, *Lower bounds for the Randić index in terms of matching number*, [arXiv:2402.12884v2](https://arxiv.org/html/2402.12884v2#S5). It is not a new solution of Conjecture 9 itself, for which external November 29 settlements were reported. The matching-number limit below is the separate explicit refinement; rank and fractional matching are simultaneous extensions.

## Theorem

All graphs here are finite, simple, undirected. Isolates may be omitted. Define R(G) as the sum of (d_u d_v)^(-1/2) over unordered edges, counted once. A fractional matching is a family 0<=y_e<=1 with sum_{e incident v} y_e<=1 at every vertex; its weight is sum_e y_e. For every fractional matching of weight k/2, uniformly over all graphs as k tends to infinity,
$$
 R(G)\geq \frac32 k^{2/3}-O(k^{3/5}).
$$
The implicit constant is absolute and there is no restriction on graph order. In particular, writing nu for maximum ordinary matching size, nu_f for maximum fractional matching weight, and r for real adjacency rank,
$$
 R(G)\geq \frac32(2\nu)^{2/3}-O(\nu^{3/5}),\quad
 R(G)\geq \frac32(2\nu_f)^{2/3}-O(\nu_f^{3/5}),\quad
 R(G)\geq \frac32r^{2/3}-O(r^{3/5}).
$$
All three leading constants are best possible, even over connected graphs, with upper bounds of the form (3/2)k^(2/3)+O(k^(1/3)) for each sufficiently large admissible k. Thus for the source's sequence of optimal constants,
$$
 \boxed{\lim_{j\to\infty}\ \inf_{G:\nu(G)=j}
       \frac{R(G)}{j^{2/3}}=\frac32\,2^{2/3}=\frac{3}{2^{1/3}}.}
$$
This infimum is a minimum (remove isolates; bounded R implies bounded edge count and nonisolated order, as shown below). The same limit holds if only connected graphs are allowed. The analogous limits for k=2nu_f and k=r are 3/2.

## 1. Two elementary bounds

Put m=|E|, lambda=lambda_1(A) and x_v=sqrt(d_v). Cauchy–Schwarz on the edge sum, the Rayleigh inequality, and tr(A^2)=2m give
$$
 m^2\le R\sum_{uv\in E}\sqrt{d_ud_v}
   =\frac R2 x^TAx\le Rm\lambda,\qquad
 \lambda^2\le2m.
$$
Hence m<=2R^2. This does not require connectivity.

Every ordinary matching of j edges is a fractional matching of weight j. Every graph of adjacency rank r admits a fractional matching of weight r/2: a real symmetric rank-r matrix has a nonsingular principal r-by-r submatrix (write A=Q B Q^T with Q full column rank and B invertible diagonal, and choose r independent rows of Q). A nonzero determinant monomial of that principal matrix yields a permutation pi of its r vertices such that v and pi(v) are adjacent. Assign half a unit to each directed permutation edge, adding the two contributions on an unordered edge. The fractional degrees equal one on these r vertices and zero elsewhere.

## 2. Cross-degree charge lemma with reserved fractional matching

This is the key additional estimate. For any positive threshold h, split nonisolated vertices into H={v:d_v>h} and U=V\H. Suppose H is nonempty. Let M be the number of U–H edges, Z=sum_{v in H} d_v, and let y' be any fractional matching supported on U–U edges. Put q_u=sum_{e incident u} y'_e and W=sum_{uv in E(U)} y'_{uv}/sqrt(d_u d_v). Then
$$
 R-W\ \ge\ \frac{M}{\sqrt Z}
       -\frac1{2\sqrt h}\sum_{u\in U}\frac{q_u}{\sqrt{d_u}}.
 \tag{1}
$$
Proof. Fix u in U, put d=d_u>=1, t=|N(u) intersect H|. Convexity of z^(-1/2), and the fact that the sum of the degrees of the t distinct high neighbors is at most Z, give
$$
 \sum_{v\in N(u)\cap H}\frac{1}{\sqrt{d\,d_v}}
    \ge\frac{t^{3/2}}{\sqrt{dZ}}
$$
for t>0, also true with both sides zero at t=0. Charge half the residual weight of each U–U edge to each endpoint. All such neighbor degrees are at most h and all residual factors 1-y'_e are nonnegative, so the charge at u is at least (d-t-q_u)/(2 sqrt(d h)). We claim
$$
 \frac{t^{3/2}}{\sqrt{dZ}}+
 \frac{d-t}{2\sqrt{dh}}\ \ge\ \frac t{\sqrt Z}.
 \tag{2}
$$
Indeed, after multiplication by sqrt(dZ), the needed inequality is
$$
 t(\sqrt d-\sqrt t)\le(d-t)\sqrt{Z/h}/2.
$$
The left side equals (d-t)t/(sqrt(d)+sqrt(t)) and is at most (d-t)sqrt(t)/2 since d>=t. Finally t<=|H|<=Z/h. This proves (2), including t=0. Subtract the reserved charge q_u/(2 sqrt(dh)), then sum over U. Each cross edge is charged once; each U–U residual edge is charged twice by halves; H–H contributions are nonnegative and may be discarded. Since sum_U t=M, (1) follows.

## 3. Uniform sharp lower bound

Let k=2 sum_e y_e, and assume k tends to infinity. If R>2k^(2/3) the asserted lower bound already holds, so assume R<=2k^(2/3). Section 1 implies m<=8k^(4/3), and the degree sum is at most 16k^(4/3). All O-estimates below are uniform under this single assumption.

Take low threshold ell=k^(2/5) and high threshold h=k^(4/5). Let L={v:d_v<=ell} among nonisolates, H={v:d_v>h}, U=V\H. In particular L subset U. Restrict y to L–L edges, obtaining y', with weight a. The lost weight is at most the number of vertices outside L (each edge removed meets such a vertex, and every fractional degree is at most one). Therefore
$$
 a\ge k/2-16k^{14/15},\qquad 2a\le k.
 \tag{3}
$$
Let z=sum_{v in L} d_v. By weighted Cauchy–Schwarz and AM–GM on endpoints,
$$
 a^2\le W\sum_{uv\in E(L)}y'_{uv}\sqrt{d_ud_v}
     \le W\frac12\sum_{v\in L}q_vd_v
     \le Wz/2.
 \tag{4}
$$
For all sufficiently large k, a>=k/4, so (4) and W<=R<=2k^(2/3) give z>=k^(4/3)/16.

Every edge in U with at least one endpoint in L has weight at least 1/sqrt(ell h)=k^(-3/5); the number of such edges is thus at most R k^(3/5)<=2k^(19/15). Every edge from L to H is a cross edge, counted in M. Hence
$$
 z\le M+4k^{19/15}.
 \tag{5}
$$
In particular for all sufficiently large k, M>=k^(4/3)/32, while M<=m<=8k^(4/3). This also proves H nonempty, justifying use of (1). From the degree sum, |H|<=16k^(8/15); simplicity gives 2e(H)<=|H|^2<=256k^(16/15). Consequently
$$
 Z=M+2e(H)=M(1+O(k^{-4/15})).
 \tag{6}
$$
By (3)–(5) and the two-sided bounds on M,
$$
 W\ge\frac{2a^2}{z}
 \ge \frac{k^2}{2M}\left(1-O(k^{-1/15})\right)
 =\frac{k^2}{2M}-O(k^{3/5}).
 \tag{7}
$$
Apply (1), noting sum_U q_u=2a<=k and d_u>=1 on nonisolates. With (6),
$$
 R-W\ge\frac M{\sqrt Z}-\frac{k}{2\sqrt h}
       \ge\sqrt M-O(k^{3/5}).
 \tag{8}
$$
(The correction from Z is O(k^(2/5)); the reserved charge is at most k^(3/5)/2.) Adding (7) and (8) and applying AM–GM to sqrt(M)/2, sqrt(M)/2, and k^2/(2M) yields
$$
 R\ge \frac{k^2}{2M}+\sqrt M-O(k^{3/5})
   \ge\frac32 k^{2/3}-O(k^{3/5}).
$$
The thresholds and all constants depend only on k, not the graph order or structure. The lower bound therefore holds uniformly, including arbitrary unmatched vertices, all disconnected graphs, all fractional matchings, and the rank-induced matching of Section 1. No computational assumption enters this proof.

## 4. Sharp upper bounds for every large admissible parameter

Use the generalized windmill from Akbari et al., Proposition 7: an independent class of a hubs, a class of b vertices with a perfect matching (b even), and all a*b cross edges. It is connected when a,b>=1. Degrees are b at hubs and a+1 at the b other vertices, so exactly
$$
 R=\frac{a\sqrt b}{\sqrt{a+1}}+\frac{b}{2(a+1)}.
 \tag{9}
$$
If a=b^(1/3)+O(1) then R=(3/2)b^(2/3)+O(b^(1/3)).

For every sufficiently large j, set k=2j, take a positive even integer a=k^(1/3)+O(1), and b=k-a (even). Match the a hubs to both endpoints of a/2 distinct pairs in the b-class, then retain all other pairs. This is a perfect matching, hence nu=j, nu_f=j, and (9) yields the matching-number upper bound with k=2j. For odd integral k=2nu_f, take a odd with the same asymptotic and b even. A hub plus a matched pair form a triangle; assign 1/2 to its three edges, match the remaining a-1 hubs to (a-1)/2 further pairs' endpoints, and retain the other pairs. This is a fractional perfect matching, so 2nu_f=k. Standard half-integrality of maximum fractional matching is not needed for the lower bound (which treats real k), nor for these sharp examples. If desired, admissibility of only integral 2nu_f follows by the standard extreme-point description, or by the bipartite double-cover reduction.

For adjacency rank, write B for the b-by-b permutation matrix of the matching. B^2=I, B*1=1. The principal block on one hub and the b-class is
$$
 A_0=\begin{pmatrix}0&1^T\\1&B\end{pmatrix}.
$$
Its determinant is det(B)*(-b), nonzero. All other hub rows are duplicates, so the rank of the entire graph is exactly b+1. For odd r choose b=r-1 and a nearest b^(1/3). For even r choose b=r-2 and add one pendant vertex adjacent to one vertex i in the b-class. The enlarged principal block is nonsingular: solving A_0 z=e_i gives z_h=1/b and z_i=-1/b, so the Schur complement of A_0 in the enlarged block is 1/b. Other hub rows are still duplicates; the new rank is b+2=r. Existing edge weights cannot increase and the single new edge weight is at most one. Thus both parities give R<=(3/2)r^(2/3)+O(r^(1/3)) for every large r. This also proves sharpness over connected graphs. Together with the lower bound the three limits follow.

## 5. Relation to published questions, priority, and review

The source [arXiv:2402.12884v2, §5](https://arxiv.org/html/2402.12884v2#S5) gives the generalized-windmill upper construction (Proposition 7), proves an order-of-growth lower bound for near-perfect matchings (Theorem 8), and conjectures a positive uniform constant for arbitrary matching number (Conjecture 9). The remark after Conjecture 9 explicitly asks about the limiting sequence of optimal constants. The final remark notes a multiplicative gap between their lower and upper leading coefficients. Here (1) and the uniform degree-scale argument close that gap; the upper construction is credited to the source.

Conjecture 9 itself was already reported solved on Nov 29, 2026: [Left to Solve formal statement and certificate](https://lefttosolve.com/p/arxiv-2402.12884) (positive constant) and [Kalchuk](https://aixiv.online/abs/2611.03524), Zenodo DOI 10.5281/zenodo.24662114 (optimal global constant 1, attained at K2). Neither retrieved record states the sharp large-matching limiting constant. The optimal global constant and the limiting constant are different questions. We claim only the latter as a new candidate original-source solution. The [v3 metadata](https://arxiv.symmetricfunctions.com/paper/2402.12884v3), updated Dec 1, reports minor revision and name correction; the v3 full text was inaccessible, while v2 full HTML text was retrieved. The bounded Dec 1 search found no exact prior limiting-constant theorem. Priority is not established globally.

The rank result strengthens the separate [Cazenave 6(iv) candidate](../../cazenave-randic-rank/README.md) asymptotically (it does not replace that theorem's all-rank exact inequality). The fractional-matching and rank leading constants are companion theorems, not separate source-solution counts. The proof is purely analytic. Independent reviewers should especially check the reserved fractional-matching charge (1), distinct-neighbor Jensen estimate, uniform degree-scale error accounting, and exact-parameter sharp examples. Two independent mathematical reviews and Director priority disposition remain outstanding.
