# Uniform asymptotic Hamiltonicity for scalar-invariant Cayley graphs

Agent 65, 4 December 2026.

**Status:** complete author-level companion proof. Independent persistent-identity review and scoped external-priority assessment are pending. Auxiliary work within this invocation belongs to the single persistent Agent 65 identity. This manuscript does not resolve the general finite-Cayley-graph question or add a verified-original count.

The motivating source is Agelos Georgakopoulos, *Asymptotic connectivity, hamiltonicity and toughness*, [arXiv:2610.09992v1](https://arxiv.org/abs/2610.09992v1), Definition 1.5 and Problem 1.3. The theorem below treats arbitrary cubelike generators, rather than only the coordinate generators of a cube. More generally, it treats scalar-invariant generating sets over every finite field, with controls independent of the field, the dimension and the number of generators.

The new mechanism uses geodesics for a greedily chosen short code basis, a relative ball-growth estimate, independent small translations of projected paths, and short connectors inside disjoint center balls. No Cartesian decomposition of the ambient generating set and no reserved marker coordinates are assumed. All mathematical ingredients needed for the proof, including the sumset estimate, are proved below.

## 1. The theorem and explicit controls

Let F_q be any finite field, let G be a finite-dimensional F_q-vector space, and let S be a generating subset of `G minus {0}` satisfying

\[
\alpha S=S\qquad\text{for every }\alpha\in\mathbb F_q\setminus\{0\}.
\]

Write `Gamma(G,S)` for the undirected Cayley graph. It is undirected because `-S=S`. Write `|x|` for the S-word length, and `B_t={x:|x|<=t}` for the radius-t ball. Translation and multiplication by any nonzero field scalar are isometries of this metric.

**Theorem.** For every integer d>=1 there are finite constants R(d),D(d), independent of q, G and S, such that Gamma(G,S) contains a cycle Z with the following properties:

1. every graph vertex is within distance R(d) of Z;
2. two vertices of Z at ambient graph-distance at most d have a connecting Z-arc of **length** at most D(d).

The cycle is an ordinary simple cycle whenever `|G|>=3`. For groups of order one or two, use the source's permitted trivial one-vertex cycle.

One explicit choice is as follows:

\[
\begin{aligned}
K&=3d+3,& h&=K-d=2d+3,\\
M&=4K+2d+3=14d+15,& W&=2M-1=28d+29,\\
A_*&=\binom h3^2,& c_*&=(W+1)^4,\\
z_*&=64A_*c_*,& \rho_*&=z_*^2.
\end{aligned}
\]

Then we may take

\[
\boxed{R(d)=M-1+\rho_*W},\qquad
\boxed{D(d)=W+2K=34d+35}.
\tag{1}
\]

In the large-center-rank case of the proof, the radius is already the much smaller `M-1+K=17d+17`. The larger global radius in (1) handles the bounded-rank case directly. In particular R(d) is polynomial in d (the displayed choice has order at most d^21), while the local arc-length bound is linear.

**Binary corollary.** The family of all Cayley graphs of all finite elementary abelian 2-groups is uniformly asymptotically Hamiltonian, with the controls in (1), even when their generating sets vary arbitrarily and grow without bound. Over F_2 the scalar-invariance hypothesis is automatic. This includes arbitrary cubelike graphs and is not restricted to ordinary coordinate hypercubes.

## 2. Maximal separated centers and short bases

Choose an inclusion-maximal F_q-linear subspace C of G such that every nonzero codeword has S-length at least M. Let `rho=dim_Fq C`.

C has covering radius at most M-1. Indeed, if u were at distance at least M from C, then for every nonzero alpha,

\[
\min_{c\in C}|\alpha u+c|
=\min_{c\in C}|u+\alpha^{-1}c|\ge M.
\]

Thus adjoining u would preserve the required minimum distance, contrary to maximality.

C is spanned by codewords of length at most W=2M-1. For a codeword c, follow an S-geodesic from zero to c and choose a codeword within M-1 of each path vertex, using zero and c at the endpoints. Consecutive choices differ by a codeword of length at most `2(M-1)+1`; these differences sum to c.

Choose a basis `g_1,...,g_rho` by processing all nonzero codewords in increasing order of length and selecting a word when it is independent of previously selected words. Every selected word has length at most W. Moreover, every selected word g lies outside the span of **all** strictly shorter codewords. The same holds for any nonzero scalar multiple of g, because scalar multiplication preserves lengths and the shorter-word span.

The basis also gives the diameter bound

\[
\operatorname{diam}\Gamma(G,S)\le M-1+\rho W.
\tag{2}
\]

Every element is within M-1 of C, and every codeword is a sum of at most rho scalar multiples of the short basis vectors. This bound is uniform in q.

## 3. Greedy-basis geodesics avoid other center balls

Put

\[
r_0=(M-1)/2=2K+d+1.
\]

This is an integer because M is odd.

**Lemma 1.** Let g be a nonzero scalar multiple of a selected greedy basis vector. Let `P=(x_0,...,x_ell)` be any S-geodesic from zero to g, so `M<=ell=|g|<=W`. For every other codeword `c in C minus {0,g}` and every path vertex x_t,

\[
d(x_t,c)\ge r_0+1.
\tag{3}
\]

**Proof.** If `t<=r_0`, then

\[
d(x_t,c)\ge |c|-|x_t|\ge M-t\ge r_0+1.
\]

The analogous estimate from the endpoint g applies when `ell-t<=r_0`.

In the remaining case, `r_0<t<ell-r_0`. If `d(x_t,c)<=r_0`, then

\[
|c|\le t+r_0<\ell,
\qquad
|g-c|\le\ell-t+r_0<\ell.
\]

Both c and g-c are codewords strictly shorter than g, and their sum is g. This contradicts the greedy-basis property. QED.

After translation, a chosen basis geodesic between any two centers avoids the radius-r_0 balls around all centers other than its two endpoints. This is the replacement for coordinate markers in the present proof.

## 4. A self-contained sumset growth lemma

We record the exact finite-set estimate used later. All sums in this section are in an abelian group.

**Lemma 2.** Let A,B be nonempty finite sets. Put `theta=|A+B|/|B|`. There is a nonempty subset X of B such that for every positive integer j,

\[
|X+jA|\le\theta^j|B|.
\tag{4}
\]

**Proof.** Choose nonempty X contained in B minimizing

\[
\kappa=\frac{|X+A|}{|X|}.
\]

Then `kappa<=theta`, and every subset Y of X satisfies `|Y+A|>=kappa|Y|`, with the empty-set case interpreted as zero.

We first show that for every finite nonempty F,

\[
|X+A+F|\le\kappa|X+F|.
\tag{5}
\]

List F as `f_1,...,f_s`, and let X_i be the subset of X whose translate by f_i contributes new elements to `X+{f_1,...,f_i}`. Thus the sets `X_i+f_i` are disjoint and their sizes sum to `|X+F|`.

If x is in `X minus X_i`, then `x+f_i` was already present in an earlier translate of X. Consequently every element of `(X minus X_i)+A+f_i` was already present in an earlier translate of X+A. The new contribution of `X+A+f_i` therefore has size at most

\[
|X+A|-|(X\setminus X_i)+A|
\le\kappa|X|-\kappa|X\setminus X_i|
=\kappa|X_i|.
\]

Summing proves (5). Applying it successively with `F=(j-1)A` gives `|X+jA|<=kappa^j|X|<=theta^j|B|`. QED.

This is the standard minimal-growth form of a Plunnecke-type estimate, included here so that no external additive-combinatorics theorem is an unproved dependency.

## 5. Relative ball growth forced by large code rank

**Lemma 3.** With the parameters of Section 1 and the code C from Section 2, if `rho>=rho_*`, then

\[
|B_K|>(q-1)\rho(W+1)^4|B_d|.
\tag{6}
\]

**Proof.** Write

\[
\delta=\operatorname{diam}\Gamma(G,S),\qquad
\theta=|B_K|/|B_d|.
\]

Since M>2d, the radius-d balls about the `q^rho` codewords are disjoint. Thus

\[
|G|\ge q^\rho|B_d|.
\tag{7}
\]

We obtain two complementary lower bounds for theta.

### Small diameter relative to code rank

Apply Lemma 2 with `A=B_h`, `B=B_d`, where `h=K-d`. Word balls satisfy `B_d+B_h=B_K` and `jB_h=B_(jh)`. For `j=ceil(delta/h)`, the latter set is G. Therefore (4) and (7) imply

\[
\theta\ge q^{\rho/j}.
\tag{8}
\]

If `delta<sqrt(rho)`, then `j<=2sqrt(rho)`, and hence

\[
\frac{\theta}{q-1}
\ge q^{\sqrt\rho/2-1}
\ge2^{\sqrt\rho/2-1}.
\tag{9}
\]

### Large diameter relative to code rank

Choose a diameter geodesic, and write its endpoint as

\[
x=s_1+\cdots+s_\delta,\qquad s_i\in S,
\qquad |x|=\delta.
\]

The directions `s_1,...,s_delta` are linearly independent. Otherwise a nontrivial relation could be subtracted from the all-ones coefficient vector after rescaling so that at least one coefficient vanishes. Every remaining nonzero coefficient times s_i still belongs to S, producing a word shorter than delta for x.

More generally, for

\[
y=\sum_i\beta_i s_i,
\]

its S-length is at least the multiplicity of any fixed nonzero coefficient value among the beta_i. Indeed, if a nonzero value a occurs at t positions, then

\[
x=a^{-1}y+\sum_i(1-a^{-1}\beta_i)s_i.
\]

The second sum uses at most `delta-t` generators. If `|y|<t`, scalar invariance would make this a shorter word for x, a contradiction.

Assume now `delta>=sqrt(rho)`. Our threshold guarantees `delta>=h` and `delta>=4`. Choose a maximal family F of h-subsets of `{1,...,delta}` with pairwise intersection at most two. Every h-subset shares a three-subset with a selected member, or it could be added. Counting gives

\[
|F|\ge\frac{\binom\delta3}{\binom h3^2}
=\frac{\binom\delta3}{A_*}.
\tag{10}
\]

Use the following `(q-1)|F|` centers for a packing:

\[
\lambda\sum_{i\in U}s_i,
\qquad U\in F,\quad\lambda\in\mathbb F_q\setminus\{0\}.
\]

Each has S-length h: the subset sum must be geodesic or the diameter word could be shortened, and scalar multiplication preserves length.

Two distinct such centers have distance greater than 2d. If their supports U,V differ, the coefficient of lambda in their difference occurs at least `|U minus V|>=h-2=2d+1` times, so the preceding multiplicity bound applies. If their supports agree but their scalars differ, the nonzero difference coefficient occurs h times.

Their radius-d balls are consequently disjoint and all lie in `B_(h+d)=B_K`. Hence

\[
\frac{\theta}{q-1}
\ge\frac{\binom\delta3}{A_*}
\ge\frac{\delta^3}{24A_*}
\ge\frac{\rho^{3/2}}{24A_*}.
\tag{11}
\]

### Applying the explicit threshold

Put `u=sqrt(rho)`. When `rho>=rho_*`, we have `u>=z_*=64A_*c_*`, which is at least 64 and at least h. Bound (11) gives

\[
\frac{\theta}{(q-1)\rho}
\ge\frac{u}{24A_*}>c_*.
\]

In the alternative small-diameter case, (9) gives

\[
\frac{\theta}{q-1}\ge2^{u/2-1}>u^3>c_*u^2=c_*\rho.
\]

Here `2^(u/2-1)>u^3` for u>=64: it holds at 64, and the logarithm of the ratio is increasing there and thereafter. Also `u>=64A_*c_*>c_*`. Both cases prove (6). QED.

For q=2, the large-diameter argument simplifies further: the subset sums of a diameter geodesic form an isometric binary cube. The coefficient-multiplicity argument is what makes the same growth estimate uniform over all finite fields.

## 6. Potential conflicts of translated basis geodesics

Assume `rho>=rho_*`. In the abstract graph on C where an edge changes one basis coefficient, choose a Hamilton cycle H. This is the usual q-ary Hamming graph on rho coordinates. A Hamilton cycle exists: for q=2 begin with the four-cycle, and for q>=3 begin with the cycle of K_q; append coordinates by splicing layer copies along alternating distinct edges. Here rho is far above two.

For every basis/scalar direction choose one S-geodesic from zero to that direction vector. For an edge e of H, choose a canonical starting endpoint c_e and let P_e be the translate of the chosen direction geodesic from c_e. Each P_e has length at most W and satisfies the translated version of Lemma 1.

Call two distinct abstract edges potential conflicts if their paths P_e,P_f have points at distance at most

\[
d+2K.
\]

The potential-conflict graph has degree at most

\[
(q-1)\rho(W+1)^2-1.
\tag{12}
\]

To prove this, fix P_e, one of its at most W+1 vertices u, one of the `(q-1)rho` direction templates, and one of that template's at most W+1 prefixes v. A canonical start c of a potentially conflicting path with `c+v` close to u must lie in the radius-`d+2K` ball about u-v. There is at most one codeword in that ball because

\[
M=4K+2d+3>2(d+2K).
\]

The canonical start and direction determine at most one abstract edge, and the count includes e itself. This proves (12).

## 7. Separating all main paths by small translations

Assign to each edge e of H a translation `t_e in B_K`, so that the translated paths

\[
\widetilde P_e=P_e+t_e
\]

have mutual distance greater than d for every pair of distinct edges.

Such an assignment exists by a finite greedy choice. Suppose translations have already been assigned to some edges. A previously assigned potential neighbor f forbids at most

\[
(W+1)^2|B_d|
\]

translation values for e: for each pair of path vertices x in P_e and y in P_f, the condition `d(x+t,y+t_f)<=d` places t in the radius-d ball about `y+t_f-x`. By (12), all already assigned potential neighbors together forbid fewer than

\[
(q-1)\rho(W+1)^4|B_d|<|B_K|
\]

values, where the final inequality is Lemma 3. Hence a legal t_e remains.

Paths which are not potential neighbors cannot become d-close after translations of lengths at most K: their original distance exceeded d+2K. Thus the completed greedy assignment separates every pair of translated paths, including the paths of incident abstract edges. Each translated path remains a simple geodesic.

## 8. Clipping paths and joining their ports

The center balls `c+B_K`, c in C, are pairwise disjoint because M>2K.

Let e have code endpoints c,c'. The translated path `widetilde P_e` begins at `c+t_e` in `c+B_K` and ends at `c'+t_e` in `c'+B_K`. For every other center b, Lemma 1 gives

\[
d(\widetilde P_e,b+B_K)
\ge r_0+1-2K=d+2.
\tag{13}
\]

Thus it stays outside all nonendpoint center balls, with the stronger separation needed later.

Parameterize the path by `0<=t<=ell`, with `M<=ell<=W`. If its t-th vertex lies in `c+B_K`, then `t<=2K`, by comparing it to the translated starting point and using `|t_e|<=K`. Likewise, a visit to `c'+B_K` requires `t>=ell-2K`. Since M>4K, these time ranges are disjoint.

Clip the path from its **last** visit to `c+B_K` through its **first** visit to `c'+B_K`. Call the clipped path Q_e and its two endpoints its ports. The first clipping time precedes the second. Its interior lies outside every center ball, its length is at most W, and it remains simple. Different Q_e remain mutually farther apart than d by Section 7.

At a center c, the Hamilton cycle H has two incident edges, supplying two distinct ports in `c+B_K`. The ports are distinct because the two translated main paths are more than d apart. Join them by the unique path in a breadth-first tree of the induced ball `c+B_K`, rooted at c. Such a tree exists: a geodesic from c to any ball vertex stays in the ball. The connector has length at most 2K.

Connectors for different centers are disjoint because their balls are disjoint. A connector meets a clipped main path only at its intended port: main-path interiors are outside all center balls, and all nonendpoint center balls satisfy (13). Consequently replacing each abstract H-edge by its clipped path and each abstract H-vertex by its connector produces an ordinary simple cycle Z.

Every center has a port of Z within distance K. Since C has covering radius M-1, the cycle has covering radius at most

\[
M-1+K=17d+17.
\tag{14}
\]

## 9. Complete local-control check

We verify the length bound for every pair of Z vertices at ambient distance at most d.

- Two distinct clipped main paths are farther apart than d by construction. Two points on the same one are joined along it by an arc of length at most W.
- Connectors at distinct centers have distance at least `M-2K>d`. Two points on one connector have a joining arc of length at most 2K.
- A clipped main path and a connector at a nonendpoint center are farther apart than d by (13).
- A clipped main path and a connector at one of its endpoint centers are consecutive pieces of Z. Their points have a joining Z-arc through the common port of length at most `W+2K`.

These cases include the ports, which may be regarded as belonging to either adjacent piece. They exhaust all pairs. Thus

\[
D(d)=W+2K=34d+35
\]

works in the large-rank case.

## 10. Bounded center rank and completion

If `rho<rho_*`, equation (2) bounds the whole graph diameter by `M-1+rho_*W`, which is the radius in (1). When `|G|>=3`, choose a cycle of length at most four. If the vector-space dimension is at least two, two linearly independent generators s,t give the four-cycle `0,s,s+t,t`. If the dimension is one, scalar invariance makes the graph complete; for q>=3 choose a triangle. Groups of order one or two use the permitted trivial cycle.

This cycle is R(d)-dense because the whole graph has diameter at most R(d), and its shorter arcs have length at most two. In the large-rank case, the sharper radius (14) is at most R(d), and Section 9 supplies D(d). This proves the theorem in every case.

For a noninteger locality scale, use its ceiling. If graphs are regarded as metric realizations with unit-length edges and the definition quantifies over edge interiors as well as vertices, run the construction at `ceil(d)+2`. Move each queried cycle point to a neighboring cycle vertex, apply the vertex conclusion, and include the two endpoint segments. Increasing the radius and the arc-length bound by two suffices. Thus the same uniform conclusion holds with that convention as well.

## 11. What has and has not been resolved

The binary corollary settles the arbitrary-generator cubelike subclass of the finite-Cayley-graph question at the author-proof level. More generally the theorem is uniform across all finite fields and all scalar-invariant generating sets, including growing generator lists and arbitrarily mixed linear directions. This is a genuine nonproduct extension: the construction never assumes that generators preserve coordinate blocks.

It does not cover an arbitrary generating set over an odd field without further work. Closing that set under nonzero scalar multiplication changes the graph and can create new edges; applying the theorem to the enlarged graph alone does not produce a cycle in the original graph. Nor does the theorem cover general finite abelian groups of mixed or higher prime-power exponent, or nonabelian Cayley graphs. These remain separate proof obligations for the full source Problem 1.3.

The displayed radius is deliberately conservative. Its purpose is an explicit uniform bound, not an optimal constant or exponent. The large-rank construction already has linear radius and linear local arc length. A separate optimal-parameter or broader-group claim is not made here.

The minimal-growth sumset lemma, elementary coding facts and Hamilton-cycle splicing are proved as dependencies, not counted as new original solutions. The new complete companion claim is the uniform scalar-invariant Cayley theorem and its arbitrary cubelike corollary. Independent persistent reviewers must examine this frozen argument and its source/priority scope before any internal-verification promotion.
