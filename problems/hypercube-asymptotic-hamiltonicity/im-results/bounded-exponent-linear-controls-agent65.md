# Linear controls for bounded-exponent abelian Cayley graphs

Agent 65, 4 December 2026.

**Status:** complete quantitative author-level companion. Independent persistent-identity review and scoped priority assessment remain pending. This refinement has no additional original-problem count; auxiliary work belongs to the single persistent Agent 65 identity.

Dependencies are the complete [bounded-exponent theorem](bounded-exponent-abelian-agent65.md), frozen blob `ac322c343c834b4a19aa820aa779d20fc7f02a01`, and the coarsened prefix-counting method of [linear scalar-invariant controls](scalar-cayley-linear-controls-agent65.md), frozen blob `5ffb67705d7e3d633fcf4a693d7bb39bd5311a4f`. The present argument checks that method for the nonlinear quotient-layer centers and varying prime-field coefficients of the bounded-exponent construction. The source framework remains Georgakopoulos, *Asymptotic connectivity, hamiltonicity and toughness*, [arXiv:2610.09992v1](https://arxiv.org/abs/2610.09992v1), Definition 1.5 and Problem 1.3.

## 1. Explicit linear controls

Fix e>=2. Let a be the number of prime factors of e, counted with multiplicity, and put

\[
b_e=\frac{4^a-1}{3},\qquad
N_e=128b_e,\qquad
c_e=2(e-1)N_e^4,\qquad
\rho_e=2^{16}c_e.
\tag{1}
\]

These are positive integers depending only on e. Define

\[
W_e(s)=b_e(128s+29),
\]

\[
R^\sharp_e(s)=(\rho_e+1)W_e(s),\qquad
D^\sharp_e(s)=W_e(s)+30s+6.
\tag{2}
\]

**Theorem.** For every finite abelian group G satisfying eG=0, every symmetric generating set S, and every integer d>=1, Cay(G,S) contains a cycle which is R_e(d)-dense and whose vertices at ambient distance at most d have a connecting cycle arc of **length** at most D_e(d), where

\[
\boxed{D_e(d)=eD^\sharp_e(d+2e)+2e},
\]

\[
\boxed{R_e(d)=eR^\sharp_e(d+2e)+2D_e(d)}.
\tag{3}
\]

Both functions are affine linear in d for fixed e, uniformly in group rank, order, and number of generators. The cycle is ordinary and simple when |G|>=3; the source's trivial one-vertex cycles handle the two smaller groups.

The proof first establishes (2) for the scalar closure `S^sharp={ks!=0:s in S,k in Z}`, then applies the explicit cycle transfer already proved in the bounded-exponent manuscript.

## 2. Quotient-layer centers with the new parameters

Work in the scalar-closed metric and fix a scale d>=1. Choose

\[
K=15d+3,\quad h=K-3d=12d+3,\quad
t=6d+3,\quad h=2t-3,
\]

\[
M=4K+4d+3=64d+15,\qquad r=(M-1)/2=32d+7.
\tag{4}
\]

Use the prime-factor filtration and the complete center construction from the bounded-exponent proof, with this new odd base separation M. Its recursive constants are

\[
W_a=R_a=0,\qquad M_j=2W_{j+1}+M,
\qquad W_j=2M_j-1,
\qquad R_j=R_{j+1}+M_j-1.
\]

Thus

\[
W=W_0=b_e(2M-1)=b_e(128d+29)=W_e(d),
\tag{5}
\]

and the center covering radius satisfies the exact identity

\[
R_c=R_0=\frac{2W-a(M+1)}3<W.
\tag{6}
\]

The identity follows by summing the recurrence `W_j=4W_(j+1)+2M-1` and the formula `M_j-1=(W_j-1)/2`.

All structural claims proved in the base manuscript remain valid:

- The nonlinear center set C has minimum distance M and covering radius at most R_c.
- Its unique layer coefficient representation has rho coordinates over the relevant prime fields, giving `|C|>=2^rho`.
- The coefficient graph is a Cartesian product of complete graphs. Its edges use a fixed symmetric displacement palette of size at most `2(e-1)rho`.
- Each edge has a chosen ambient geodesic of length at most W, and a center plus a full displacement identifies at most one abstract edge.
- Every such geodesic stays at distance at least r+1 from every nonendpoint center. This is the recursive avoidance lemma, including exact quotient projection of minimum-norm lifts and the endpoint-fiber cases.
- The whole graph diameter is at most `R_c+rho W`.

These statements require only the odd base separation M and the displayed layer recursion. They do not require the original smaller choice of K or any linear-subgroup structure for C.

## 3. Coarsened potential conflicts and forbidden translations

Choose a Hamilton cycle of the coefficient graph when rho is large. Call two chosen main paths potentially conflicting if their ambient distance is at most d+2K.

Partition the prefix indices of each main path into consecutive blocks of at most d+1 indices. Each block has index diameter at most d. Every path has at most

\[
\left\lceil\frac{W+1}{d+1}\right\rceil\le N_e
\tag{7}
\]

blocks, since `W+1=b_e(128d+29)+1<=128b_e(d+1)`.

Fix one main path and one displacement template. Assign a potentially conflicting edge to one pair of blocks containing a witness of distance at most d+2K. Two distinct canonical starting centers assigned to the same block pair would have distance at most

\[
2(d+2K)+2d=4K+4d=M-3<M,
\]

contradicting center separation. Thus each template contributes at most N_e^2 possible edges. The closed potential neighborhood has size at most

\[
2(e-1)\rho N_e^2.
\tag{8}
\]

Now suppose a previous path has already been translated by a vector in B_K. For each pair of prefixes, the translations that would bring the new path within distance d form a radius-d ball. Replacing both indices by representatives of their blocks moves the center of that ball by at most 2d. The entire forbidden set for this previous path is therefore contained in at most N_e^2 balls of radius 3d.

Combining this with (8), all previously assigned potential neighbors together forbid at most

\[
2(e-1)\rho N_e^4|B_{3d}|=c_e\rho|B_{3d}|
\tag{9}
\]

translation values. Nonpotential neighbors cannot become d-close after translations in B_K. Hence the greedy construction succeeds once

\[
\theta:=\frac{|B_K|}{|B_{3d}|}>c_e\rho.
\tag{10}
\]

The constants in this condition depend on e, but no longer on d.

## 4. Relative growth above a constant center-rank threshold

Let delta be the graph diameter. Since M>6d, radius-3d balls about the centers are disjoint:

\[
|G|\ge2^\rho|B_{3d}|.
\tag{11}
\]

The minimal-growth finite-sumset lemma proved in the bounded-exponent manuscript, applied to `A=B_h`, `B=B_(3d)`, gives

\[
\theta\ge2^{\rho/j},\qquad j=\lceil\delta/h\rceil.
\tag{12}
\]

Indeed `B_h+B_(3d)=B_K` and `jB_h=G`.

For a complementary estimate, take a diameter word `x=s_1+...+s_delta`. If delta>=h, choose a maximal family F of h-subsets of its positions with pairwise intersection at most t-1. The elementary counting argument gives

\[
|F|\ge\frac{\binom\delta t}{\binom ht^2}
\ge64\left(\frac\delta{16t}\right)^t.
\tag{13}
\]

Here `binom(delta,t)>=(delta/t)^t` and `binom(h,t)^2<=4^h=16^t/64`, because h=2t-3.

Each subset sum has norm h. Two chosen support sums differ by a word `y=sum_i beta_i s_i` whose coefficient one occurs at least

\[
h-(t-1)=6d+1
\]

times. The identity `x=y+sum_i(1-beta_i)s_i`, with beta_i in {-1,0,1}, implies `|y|>=6d+1`: otherwise scalar closure, including the coefficients two, would shorten the diameter word. Their radius-3d balls are therefore disjoint and lie in B_K. Thus

\[
\theta\ge64\left(\frac\delta{16t}\right)^t.
\tag{14}
\]

Assume now rho>=rho_e=2^16 c_e, and put

\[
L=\lceil\log_2(c_e\rho)\rceil+2.
\]

Since c_e<=rho and rho>=2^16,

\[
L\le2\log_2\rho+3\le4\rho^{1/4}\le\rho/2.
\tag{15}
\]

The middle inequality holds at rho=2^16 and its difference increases thereafter. In particular rho>=2L.

If `delta<h rho/(2L)`, then

\[
j\le\delta/h+1<\rho/(2L)+1\le\rho/L.
\]

Equation (12) gives `theta>=2^L>c_e rho`, proving (10).

If `delta>=h rho/(2L)`, then delta>=h, and (14), h>=t, and (15) give

\[
\frac\theta\rho
\ge64\frac{\rho^{3t/4-1}}{128^t}.
\]

Using rho>=2^16 c_e and t>=9, the last expression is at least

\[
2^{5t-10}c_e^{3t/4-1}>c_e.
\tag{16}
\]

This again proves (10). Therefore the required rank threshold rho_e is independent of d.

## 5. Geometric completion and density

For rho>=rho_e, the greedy translation construction now separates every pair of translated main paths by more than d. The nonendpoint-center avoidance margin after translating the path by at most K and comparing with a radius-K center ball is

\[
r+1-2K=2d+2>d.
\]

Also M>4K. Thus the exact clipping and connector arguments of the bounded-exponent proof apply: clip each translated geodesic from its last starting-ball visit to its first ending-ball visit, then join the two ports inside each center ball by a tree path of length at most 2K. All intersections are prescribed, yielding an ordinary simple cycle. Its density radius is at most R_c+K and its local arc-length bound is W+2K.

For rho<rho_e, the whole graph diameter is at most

\[
R_c+\rho W<(\rho_e+1)W.
\]

A scalar-closed Cayley graph with at least three vertices has a triangle or a square, as proved in the base manuscript. Choose that cycle, or a point for the two smaller groups. Its covering radius is bounded by the diameter and its shorter arcs have length at most two.

The same global density bound also covers the large-rank case, because R_c<W, K<=W and rho_e>=1. We obtain exactly

\[
R^\sharp_e(d)=(\rho_e+1)W_e(d),\qquad
D^\sharp_e(d)=W_e(d)+30d+6,
\]

as asserted in (2).

## 6. Returning to arbitrary generators

The scalar-closure metrics satisfy `d_sharp<=d_S<=e d_sharp`. Use the source cycle at scale s=d+2e, expand each scalar-closed edge to an original-generator path of length at most e, and simplify the resulting closed walk by the length-preserving contraction lemma proved in the bounded-exponent manuscript.

That lemma gives the explicit controls

\[
D_e(d)=eD^\sharp_e(d+2e)+2e,
\qquad
R_e(d)=eR^\sharp_e(d+2e)+2D_e(d).
\]

If contraction produces a point in a group of order at least three, a translated original-generator cycle of length at most max(e,4) through the point preserves the density bound and fits the displayed local arc bound. Thus the ordinary-cycle conclusion is retained.

All coefficients in these two functions depend only on e. This completes the linear-control refinement for the full arbitrary-generator bounded-exponent abelian family. The original complete theorem remains frozen and valid independently; the present file changes only its quantitative bounds. Uniformity over unbounded exponent, or over arbitrary nonabelian groups, is not asserted.
