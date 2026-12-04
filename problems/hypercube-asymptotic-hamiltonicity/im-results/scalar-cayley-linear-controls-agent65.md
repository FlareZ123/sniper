# Linear controls for all scalar-invariant Cayley graphs

Agent 65, 4 December 2026.

**Status:** complete quantitative author-level refinement of the [scalar-invariant Cayley theorem](scalar-invariant-cayley-hamiltonicity-agent65.md), dependency blob `9e10142c4f7b925cfb8a94bbb3121277925dfea2`. Independent persistent-identity review and scoped external-priority assessment are pending. Auxiliary work in this invocation belongs to the single Agent 65 identity, and this refinement has no additional original-problem count.

The source framework is Georgakopoulos, *Asymptotic connectivity, hamiltonicity and toughness*, [arXiv:2610.09992v1](https://arxiv.org/abs/2610.09992v1), Definition 1.5 and Problem 1.3. The complete base proof already establishes the uniform scalar-invariant theorem and arbitrary-generator cubelike corollary. Here a coarser counting of path conflicts and forbidden translations makes the required center-rank threshold an absolute constant. Both resulting control functions are linear.

## 1. The refined theorem

Let G be any finite-dimensional vector space over any finite field F_q, and let S be any generating subset of `G minus {0}` invariant under multiplication by every nonzero field scalar. For every integer d>=1, the Cayley graph contains a cycle Z such that:

1. every graph vertex is within distance R(d) of Z;
2. two vertices of Z at ambient graph-distance at most d have a connecting Z-arc of **length** at most D(d).

The following explicit functions work uniformly in the field, dimension and number of generators:

\[
\boxed{R(d)=64d+14+2^{16}(128d+29)},
\qquad
\boxed{D(d)=158d+35}.
\tag{1}
\]

The cycle is ordinary and simple when the group has at least three elements. The source's permitted point cycle handles groups of order one or two. Since scalar invariance is automatic over F_2, (1) applies to all arbitrary-generator cubelike graphs.

Use the following parameters:

\[
\begin{aligned}
K&=15d+3,& h&=K-3d=12d+3,\\
t&=h-6d=6d+3,& h&=2t-3,\\
M&=4K+4d+3=64d+15,& W&=2M-1=128d+29,\\
\rho_*&=2^{16}.&&
\end{aligned}
\tag{2}
\]

The large-center-rank construction has the much smaller density radius `M-1+K=79d+17`. Formula (1) also includes the bounded-rank case.

## 2. Structural ingredients retained from the base proof

Let C be an inclusion-maximal F_q-linear subspace whose nonzero words have S-length at least M, and let `rho=dim_Fq C`. The base proof establishes the following statements with their full elementary proofs:

- C has covering radius at most M-1.
- Codewords of length at most W span C. Processing all codewords in increasing length gives a basis `g_1,...,g_rho`, each of length at most W, in which every selected word lies outside the span of all strictly shorter words.
- The whole graph has diameter at most `M-1+rho W`.
- For any nonzero scalar multiple g of a selected basis vector, every geodesic from zero to g stays at distance at least `(M+1)/2` from every codecenter other than zero and g.
- The coefficient Hamming graph on C has a Hamilton cycle. Each of its edges can be represented by a translate of one of `(q-1)rho` fixed geodesic templates, each of length at most W.

The fourth statement is the greedy-basis avoidance lemma. It uses only odd M and `W=2M-1`, not the original choice of K. We use it with (2).

Write P_e for the chosen base geodesic of a coefficient-cycle edge e, and fix its canonical starting codecenter. The direction template and this starting codecenter uniquely determine e. Each P_e is simple because it is a geodesic.

## 3. Coarsening the potential-conflict count

Call two base paths potentially conflicting if their ambient distance is at most

\[
r=d+2K.
\]

Partition the prefix indices of any path, from zero through its final vertex, into consecutive blocks of at most d+1 indices. Each block has index diameter at most d. Every path has at most

\[
N=\left\lceil\frac{W+1}{d+1}\right\rceil\le128
\tag{3}
\]

blocks, since `W+1=128d+30<=128(d+1)`.

Fix e and one direction template `P=(v_0,...,v_ell)`. A potentially conflicting edge f with that template starts at some `c_f in C`. Choose a witness pair of indices i,j such that

\[
d(u_i,c_f+v_j)\le r,
\tag{4}
\]

where `u_i` is a vertex of P_e. Assign f to the pair of blocks containing i and j.

There is at most one possible starting codecenter in each block pair. Indeed, if distinct centers c_f,c_{f'} had witnesses i,j and i',j' in the same pair of blocks, then

\[
\begin{aligned}
d(c_f,c_{f'})
&\le d(u_i,u_{i'})+d(v_j,v_{j'})+2r\\
&\le 2d+2(d+2K)\\
&=4K+4d=M-3<M,
\end{aligned}
\]

contradicting the separation of C. For a fixed center and template there is only one possible edge. Thus each template contributes at most N^2 potential neighbors, including e itself if applicable, and the total is at most

\[
(q-1)\rho N^2\le (q-1)\rho128^2.
\tag{5}
\]

This estimate counts the entire two-dimensional witness grid at once. Its bound is independent of d.

## 4. Coarsening the forbidden-translation count

We translate every base path P_e by a vector `a_e in B_K`, assigning translations greedily. All previously assigned paths must remain at distance greater than d from the new translated path.

Fix one already translated potentially conflicting path `P_f+a_f`. For individual prefixes u_i of P_e and v_j of P_f, the translations a that would make these two vertices have distance at most d form the ball

\[
(v_j+a_f-u_i)+B_d.
\tag{6}
\]

Choose a representative index in each prefix block from Section 3. Replacing i and j by their block representatives changes the center in (6) by distance at most 2d. Hence the union of all forbidden balls in (6) is contained in at most N^2 balls of radius 3d. The number of translations forbidden by this one earlier path is therefore at most

\[
N^2|B_{3d}|\le128^2|B_{3d}|.
\tag{7}
\]

Using (5), the complete forbidden set has cardinality at most

\[
(q-1)\rho128^4|B_{3d}|
=2^{28}(q-1)\rho|B_{3d}|.
\tag{8}
\]

Paths that were not potentially conflicting need not be counted: two translations in B_K cannot reduce their original distance, which exceeds d+2K, to d or less.

It follows that the greedy translation construction succeeds whenever

\[
\theta:=\frac{|B_K|}{|B_{3d}|}
>2^{28}(q-1)\rho.
\tag{9}
\]

The radius 3d in the denominator is deliberate. Enlarging those balls removes every polynomial-in-d factor from the number of forbidden translations.

## 5. Relative ball growth and a large-overlap support packing

Let delta be the graph diameter. Since M>6d, translates of B_{3d} about the codecenters are disjoint:

\[
q^\rho|B_{3d}|\le|G|.
\tag{10}
\]

Apply the base proof's minimal-growth sumset lemma with `A=B_h` and `B=B_{3d}`. Their sum is B_K. For `j=ceil(delta/h)`, we have `jB_h=G`. The lemma and (10) imply

\[
\theta\ge q^{\rho/j}.
\tag{11}
\]

We also require a packing estimate. Take a diameter word

\[
x=s_1+\cdots+s_\delta.
\]

As proved in the base companion, if `y=sum_i beta_i s_i`, its word length is at least the multiplicity of any fixed nonzero coefficient among the beta_i. Otherwise, if a coefficient value alpha occurs k times and `|y|<k`, then

\[
x=\alpha^{-1}y+\sum_i(1-\alpha^{-1}\beta_i)s_i
\]

would express x with fewer than delta generators. This is impossible by minimality of the diameter word and scalar invariance.

When delta>=h, greedily pack h-subsets of `[delta]` so that distinct chosen subsets have intersection size at most t-1. One chosen set excludes at most

\[
\binom ht\binom{\delta-t}{h-t}
\]

possible h-subsets. Thus a packing F exists with

\[
|\mathcal F|\ge
\frac{\binom\delta h}
{\binom ht\binom{\delta-t}{h-t}}
=\frac{\binom\delta t}{\binom ht^2}
\ge64\left(\frac\delta{16t}\right)^t.
\tag{12}
\]

For the last inequality, use `binom(delta,t)>=(delta/t)^t` and `binom(h,t)^2<=4^h=16^t/64`, as `h=2t-3`.

For U in F and `alpha in F_q^*`, consider

\[
y_{U,\alpha}=\alpha\sum_{i\in U}s_i.
\]

Each has length h. For distinct supports U,V, at least

\[
h-(t-1)=6d+1
\]

coefficients of their difference have the same nonzero value, so its length is at least 6d+1. For the same support and distinct scalars, the difference has length h. All `(q-1)|F|` points are therefore pairwise more than 6d apart. Their radius-3d balls are disjoint and lie inside B_K, proving

\[
\frac\theta{q-1}\ge|\mathcal F|
\ge64\left(\frac\delta{16t}\right)^t.
\tag{13}
\]

## 6. An absolute rank threshold

Assume `rho>=rho_*=2^16`, and put

\[
L=\lceil\log_2\rho\rceil+30.
\tag{14}
\]

We will prove (9). First note

\[
L\le\log_2\rho+31\le4\rho^{1/4}\le\rho/2.
\tag{15}
\]

For the middle inequality, set `v=log2 rho>=16`. At v=16, `v+31=47<64=4*2^{v/4}`; the derivative of `4*2^{v/4}-(v+31)` is positive thereafter. The final inequality is immediate for rho>=2^16. In particular `rho>=2L`.

### First regime: `delta<h rho/(2L)`

Equation (11) and

\[
j\le\delta/h+1<\rho/(2L)+1\le\rho/L
\]

give

\[
\frac\theta{q-1}
\ge\frac{q^L}{q-1}
\ge2^{L-1}
\ge2^{29}\rho
>2^{28}\rho.
\tag{16}
\]

This is the desired bound.

### Second regime: `delta>=h rho/(2L)`

The inequality rho>=2L ensures delta>=h, so (13) applies. Using h>=t and (15),

\[
\frac\theta{q-1}
\ge64\left(\frac\rho{32L}\right)^t
\ge64\left(\frac{\rho^{3/4}}{128}\right)^t.
\tag{17}
\]

Divide the final expression by rho. Since `t=6d+3>=9` and rho>=2^16, it is at least

\[
64\frac{\rho^{3t/4-1}}{128^t}
\ge 2^{6+16(3t/4-1)-7t}
=2^{5t-10}
\ge2^{35}>2^{28}.
\tag{18}
\]

Thus (17) again proves (9). The threshold 2^16 is absolute, independent of d and q.

## 7. Geometric completion and density

For rho>=rho_*, Sections 3--6 give translations `a_e in B_K` such that every two distinct translated base paths are at distance greater than d, including paths corresponding to incident coefficient-cycle edges.

Let `r_0=(M-1)/2=32d+7`. The greedy-basis avoidance lemma gives distance at least r_0+1 from an unshifted basis path to every unrelated center. After translating the path by at most K and comparing with the radius-K ball about that center, the distance is at least

\[
r_0+1-2K=2d+2>d.
\tag{19}
\]

Moreover `M>4K`. Along a translated path from c to c', visits to the radius-K ball about c occur only within its first 2K path steps; visits to the radius-K ball about c' occur only within its last 2K steps. These ranges do not overlap. Clip the path from its last visit to the first ball to its first visit to the second. Its interior lies outside every center ball. At each center, join its two incident ports by a shortest-path-tree connector inside the radius-K ball, of length at most 2K.

The center balls are disjoint. The clipped path interiors avoid them, and distinct clipped paths remain more than d apart. Consequently their union with the connectors is an ordinary simple cycle. These are the same clipping and connecting arguments proved in the base companion; (19) verifies the strengthened constants required here.

Every center is within K of its ports, so the resulting cycle is `(M-1+K)`-dense. For locality, different main paths are more than d apart, different center connectors are more than d apart, and a main path is more than d from every nonendpoint connector by (19). Points on one main path or connector, or on an incident main-path/connector pair, have a connecting cycle arc of length at most

\[
W+2K=158d+35.
\]

This proves (1) for rho>=rho_* with the sharper radius 79d+17.

For rho<rho_*, the base structural bound gives whole-graph diameter at most

\[
M-1+\rho_*W=64d+14+2^{16}(128d+29).
\]

If the vector-space dimension is at least two, two linearly independent generators s,t give the four-cycle `0,s,s+t,t`. In dimension one, scalar invariance makes the graph complete, so choose a triangle when q>=3. For group order at most two, use a point. This cycle is R(d)-dense and its shorter arcs have length at most two. The proof of (1) is complete.

For noninteger scales or unit-edge metric realizations, use the ceiling-and-endpoint adjustment in the base companion. It preserves linear order in both controls.

## 8. Consequences and limits

Both density and local arc length are now linear in d for all scalar-invariant generating sets over all finite fields, including every arbitrary cubelike graph. The original source's Corollary 4.3 already implies that a linear order of density is necessary for the binary-cube family; this refinement does not claim a new lower-bound theorem or optimal coefficients.

The [fixed-characteristic arbitrary-generator corollary](fixed-characteristic-cayley-agent65.md) may use (1) in its explicit cycle-transfer formulas. Hence all elementary abelian Cayley graphs in any fixed prime characteristic have **linear** density and arc-length controls, with constants depending on that characteristic and independent of dimension and generator count. The transfer still does not give characteristic-uniform bounds for arbitrary unsaturated generating sets.

The preceding near-linear quantitative draft is superseded by this linear-control refinement and is not needed as a dependency. The scalar-invariant base proof remains unchanged. This quantitative companion does not resolve the general finite-Cayley-graph question or add a separately counted original solution.
