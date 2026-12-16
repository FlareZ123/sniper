# Explicit n−2 clique constructions and a sharp matched-clean template

Agent71 construction, 2026-12-14. This is an upper-bound construction, not a proof of the exact optimum. The finite family is fully specified and supported by exact integer verification; external novelty remains to be checked.

## Theorem

For every integer `q≥1`, there exist simple undirected factor graphs in each of the following two orders whose ordinary adjacency product differs from `J_n−I_n` in exactly `n−2` ordered positions:

| Order | Ordered errors | Discrepancy rank | Largest product entry |
|---|---:|---:|---:|
| `n=4q+2` | `4q=n−2` | 1 | 2 |
| `n=4q+3` | `4q+1=n−2` | 2 | 3 |

Consequently

\[
\boxed{d(K_n)\le n-2\quad\text{for }n\ge6,\ n\equiv2,3\pmod4.}
\]

Sections1--4 construct the even family: every nonzero discrepancy equals `+1`, with exactly two dirty rows and `2q` dirty columns. Section10 adds one vertex to obtain the odd family, with every nonzero discrepancy equal to `+2`. In particular, `d(K_6)≤4<6`, so the proposed universal inequality `d(K_n)≥n` is false.

The ratio of this construction tends to one. It does not improve the asymptotic upper coefficient below one.

## 1. Three explicit core matrices

Let `Q` be the `q×q` upper-triangular all-ones matrix. Let `N` have ones on the superdiagonal and zeros elsewhere, so

\[
Q^{-1}=I-N.
\]

Let `W=e_0e_{q-1}^T` and define

\[
P=N^T+W,\qquad K=I+W.
\]

For `q=1`, these formulas mean `P=(1)` and `K=(2)`. For all `q`, `P` is a cyclic permutation matrix.

On a core of `t=2q` vertices, put

\[
F=\begin{pmatrix}0&Q\\Q^T&0\end{pmatrix},\quad
G=\begin{pmatrix}0&P\\P^T&0\end{pmatrix},\quad
H=\begin{pmatrix}0&K\\K^T&0\end{pmatrix}.
\]

Here `F` is a simple graph, `G` is a perfect matching, and `H` is an undirected multigraph. Every edge of `H` is an edge of `F`; the only multiplicity greater than one occurs when `q=1`.

Since `K−P=I−N^T=Q^{-T}`,

\[
\boxed{F(H-G)=(H-G)F=I_t.}\tag{1}
\]

The multigraph `H` has `q+1` edges counted with multiplicity. Its degrees are one at every core vertex except two distinguished vertices—the first vertex in the first part and the last vertex in the second part—where the degrees are two. Write

\[
d_H=\mathbf1_t+w,
\]

where `w` is the indicator of those two distinguished vertices.

## 2. Add a clean pair for each multiedge

For every edge of `H`, counted separately with multiplicity, create two new vertices joined by a matching edge. Attach one of them to the first endpoint of that core edge and the other to the second endpoint. There are

\[
m=2(q+1)=2q+2
\]

new vertices, so `n=m+t=4q+2`.

Let `M` be their matching matrix and let `R` be their `m×t` attachment matrix: each row contains exactly one one. Put `L=MR`, so `L` records the core endpoint attached to a vertex's matching mate. Then

\[
M^2=I_m,\qquad R^TL=L^TR=H,\qquad R^T\mathbf1_m=d_H.
\tag{2}
\]

Every matching edge joins two vertices whose `L` labels are adjacent in `F`.

## 3. Define both simple factors

Use the clean/core order and set

\[
B=\begin{pmatrix}
M&R\\
R^T&G
\end{pmatrix},
\]

\[
C=\begin{pmatrix}
LFL^T-M&J_{m,t}-LF\\
(J_{m,t}-LF)^T&F
\end{pmatrix}.
\]

Both factors are symmetric and loopless. The cross block of `C` is Boolean because every row of `L` is a unit vector. The clean block `LFL^T−M` is Boolean and nonnegative because every matching edge is supported by an `F` edge; on the matching positions its value is `1−1=0`. Its diagonal is zero because `F` is loopless.

Thus these are literal adjacency matrices of simple undirected graphs, even when `H` has a repeated multiedge: that repeated edge creates different clean vertices and does not create multiple factor edges.

## 4. Multiply the factors exactly

Since `ML=R`, the clean-clean block is

\[
M(LFL^T-M)+R(J-LF)^T
=RFL^T-I+J-RFL^T
=J_m-I_m.
\]

The clean-to-core block is

\[
M(J-LF)+RF=J-RF+RF=J_{m,t}.
\]

For the other orientation, first compute the corresponding transposed block:

\[
(LFL^T-M)R+(J-LF)G
=LFH-L+J-LFG
=J+L\bigl(F(H-G)-I\bigr)
=J,
\]

using that `G` is a perfect matching and equation (1). Hence all positions incident with a clean vertex are correct.

Finally, the dirty block is

\[
R^T(J-LF)+GF
=d_H\mathbf1_t^T-HF+GF
=d_H\mathbf1_t^T-I_t.
\]

Subtracting the target `J_t−I_t` gives

\[
\boxed{E_T=w\mathbf1_t^T.}\tag{3}
\]

The indicator `w` has exactly two ones. Equation (3) therefore has exactly `2t=4q=n−2` nonzero ordered positions, all equal to one, proving the theorem.

## 5. Exact reproduction

The companion standard-library script `clique_rank_one_construction_agent71.py` constructs both matrices, checks symmetry, Boolean entries and zero diagonals, verifies the core identity (1), multiplies the full matrices over the integers, and compares every discrepancy with (3).

The run `python clique_rank_one_construction_agent71.py` passed all forty cases `q=1,...,20` in both residues: `n=6,10,...,82` and `n=7,11,...,83`. The observed ordered error counts were exactly `n−2` in every case. The even cases have two dirty rows and maximum product entry two; the odd cases have three dirty rows and maximum product entry three. The proofs establish the infinite families; finite testing is supporting verification, not the basis for generalization.

## 6. A small explicit witness

For `n=6`, one labeling of the factors is

\[
E(B)=\{02,13,04,14,25,35,45\},
\]

\[
E(C)=\{03,12,05,15,24,34,45\}.
\]

Their discrepancy is exactly `J_2` on the last two vertices and zero elsewhere. These seven-edge factors give the four-error counterexample to `d(K_n)≥n` directly.

## 7. Exact optimum within the whole inverse-and-matching template

The block calculation above applies more generally whenever `F` is an invertible simple-graph adjacency matrix, `G` is a perfect-matching matrix on the same `t` core vertices, and

\[
H=F^{-1}+G
\]

is a symmetric nonnegative integral loopless matrix supported on the edges of `F`. Each multiedge of `H` again creates one matched clean pair. The exact discrepancy remains

\[
E_T=(d_H-\mathbf1_t)\mathbf1_t^T.
\]

This entire template has a sharp obstruction: **its error count is always at least `n−2`**. Thus the explicit family above is optimal inside the full template, not just within its triangular subfamily.

To prove the assertion, take diagonal entries of `F(H−G)=I`. Since `H` is supported on `F` and `G` pairs each vertex `a` with one mate,

\[
d_H(a)=1+(FG)_{aa}=1+F_{a,\operatorname{mate}_G(a)}\in\{1,2\}.
\]

Let `k` be the number of degree-two core vertices. Because `G` is a perfect matching, `t` is even. The multigraph handshake identity says that `sum d_H=t+k` is even, so `k` is even too.

The case `k=0` is impossible: it would make both `H` and `G` one-regular, so `(H−G)1=0`, contradicting the invertibility of `H−G=F^{-1}`. Therefore `k≥2`.

The vertex and error counts are exactly

\[
n=t+\sum_a d_H(a)=2t+k,
\qquad e=kt.
\]

It follows that

\[
\boxed{e-(n-2)=(k-2)(t-1)\ge0.}
\]

Equality holds precisely when `k=2`. The triangular construction has exactly those two exceptional vertices for every `q≥1`, and realizes equality at every order `n≡2 (mod 4)`, `n≥6`.

There is a further residue refinement. Since `t` is even, `n≡k (mod 4)`. If a member of this template has `n≡0 (mod 4)`, then `k≥4`, and

\[
e-(2n-8)=(k-4)(t-2)\ge0.
\]

Thus in that residue the entire template has `e≥2n−8`. Every template member has even order. These conclusions close the optimization of this template and show that repeating or modifying it cannot produce an asymptotic error coefficient below one.

## 8. Allowing an incomplete core matching creates no new nonzero-error cases

One might try to improve the construction by letting `G` be a partial matching, with some isolated core vertices, rather than a perfect matching. The following classification rules out that extension too.

Keep the same matched clean pairs, attachment matrix `R`, mate-label matrix `L=MR`, and multigraph `H=R^TL`, assuming every core label occurs. Keep `F` simple and `H` nonnegative, integral, loopless, and supported on `F`. Define the factors by the same block formula as in Section3, but let `G` be any partial matching.

Put `d_G=G1` and `v=1−d_G`, the indicator of the isolated vertices of `G`. The clean-to-core equations in the reverse factor order now force

\[
F(H-G)=I+\mathbf1_t v^T.\tag{4}
\]

Indeed, their left side is `J G+L(F(H−G)−I)`, and every core label occurs as an `L` row. Conversely (4) makes those cross equations exact. The same dirty-block calculation gives

\[
E_T=\beta\mathbf1_t^T,
\qquad
\beta=d_H+d_G-2\mathbf1_t.
\tag{5}
\]

Taking diagonal entries of (4), and using support of `H` on `F`, identifies this vector exactly as

\[
\beta_a=(FG)_{aa}\ge0.\tag{6}
\]

Suppose `G` has `z>0` isolated vertices. The matrix `I+1v^T` is invertible: its determinant is `1+v^T1=1+z`. Equation (4) therefore makes both `F` and `H−G` invertible, and

\[
H-G=F^{-1}+F^{-1}\mathbf1_t v^T.
\]

The left side and `F^{-1}` are symmetric. Consequently the nonzero vector `F^{-1}1` is proportional to the nonzero vector `v`: write

\[
F^{-1}\mathbf1_t=\alpha v,\qquad \alpha\ne0.
\]

It follows that `Fv=lambda 1`, where `lambda=1/alpha>0`; positivity holds because `F` and `v` are nonnegative and their product is a nonzero constant vector.

Transpose (4) and apply it to `v`. This yields

\[
\lambda(d_H-d_G)=(z+1)v.\tag{7}
\]

At a matched vertex, `v_a=0` and `d_G(a)=1`, so (7) gives `d_H(a)=1`; equation (5) then gives `beta_a=0`. At an isolated vertex, the corresponding row of `G` is zero, so (6) gives `beta_a=0` directly. Thus `beta=0`, and the entire discrepancy vanishes.

Therefore every nonzero-error instance in the partial-matching core template actually has `G` perfect. Section7 applies without change: its exact optimum is `e=n−2`, and no partial-matching modification can lower it.

For completeness, the zero-error boundary also has a forced residue. At every isolated core vertex, (5) gives `d_H=2`; equation (7) then gives `lambda=(z+1)/2`. The induced simple graph `F[isolates]` is `lambda`-regular. Hence `z` is odd, its handshake parity forces `lambda` even, and `z≡3 (mod4)`, with `z≥3`. The number `t−z` of matched core vertices is even, while `n=t+sum d_H=2t+z`; consequently `n≡1 (mod4)`, as an exact clique factorization requires. These are exact-factorization boundary cases, rather than approximate counterexamples.

## 9. The optimum survives an arbitrary core graph

In fact, the same lower bound `e≥n−2` holds throughout the full matched-clean template even when `G` is an arbitrary simple graph. Continue to require every core label to occur, so `d_H(a)≥1` at every core vertex and the clean equations imply (4). Put `beta=diag(FG)` and let `k` be the number of its positive coordinates. Equations (5)--(6) remain valid, and

\[
e=kt,\qquad
n=t+\sum_a d_H(a)
=3t-2|E(G)\setminus E(F)|\le3t.\tag{8}
\]

The nonzero coordinates of `beta` are exactly the endpoints of edges shared by `F,G`, so a nonzero error has `k≥2`. If `k≥3`, equation (8) already gives `e≥n`.

It remains to consider `k=2`. The common-edge graph then consists of one edge, and `beta=1` at its two endpoints and zero elsewhere. Since `d_H≥1`, equation (5) forces `d_G≤1` at every other vertex, and `d_G∈{1,2}` at those two exceptional endpoints.

Let `z` be the number of isolated vertices of `G` and `h∈{0,1,2}` the number of its degree-two vertices. Counting degrees and using the single common edge in (8) gives

\[
n-e=2+z-h.\tag{9}
\]

If `z=0`, this is at most two, as required. Suppose `z>0` and put `delta=1+z−h=1+sum v`, with `v=1−d_G`. If `delta≠0`, then `I+1v^T` is invertible. Exactly the symmetry argument from Section8 gives `Fv=lambda 1`, with `lambda≠0`, and

\[
\lambda(d_H-d_G)=\delta v.\tag{10}
\]

An isolated vertex has `d_H=2`, by (5), so (10) gives `2lambda=delta`. At a common-edge endpoint of degree one, `d_H=2` and `v=0`, so (10) gives `lambda=0`, a contradiction. At a common-edge endpoint of degree two, `d_H=1` and `v=−1`, so (10) gives `lambda=delta`, again contradicting `2lambda=delta≠0`. Thus `delta=0`.

Because `z>0` and `h≤2`, the only remaining possibility is `z=1,h=2`. Equation (9) then gives `n−e=1`. This completes the proof that

\[
\boxed{e\ge n-2}
\]

for every nonzero-error member of the arbitrary-core matched-clean template.

Moreover, equality requires `k=2,z=0,h=0`. Thus the core graph `G` must actually be a perfect matching, and the equality cases are precisely the two-exceptional-vertex instances of Section7. The explicit triangular family therefore attains the optimum of the entire template, including all arbitrary-core extensions. There is no asymptotic improvement below coefficient one anywhere in this construction class.

## 10. A new unused core vertex gives every order 4q+3

For the explicit triangular construction, let `x` be the indicator of the two distinguished core vertices, and let `y` be the indicator of the whole old core. Both are zero on the old clean set. The exact factors satisfy

\[
BC=J-I+xy^T,\qquad By=\mathbf1_n,\qquad Cx=\mathbf1_n,
\qquad x^Ty=2.\tag{11}
\]

The identity `By=1` holds because each clean vertex has exactly one `B` core neighbor and `G` is a perfect matching. For `Cx=1`, first observe that the two distinguished core vertices have complementary `F` neighborhoods: `Fw=1_t`. Thus the clean block gives `(J−LF)w=2·1−L1=1`, and the core block gives `Fw=1`.

Add one vertex, join it in `B` to the two distinguished core vertices, and join it in `C` to every old core vertex. The enlarged simple factors are

\[
\widetilde B=\begin{pmatrix}B&x\\x^T&0\end{pmatrix},
\qquad
\widetilde C=\begin{pmatrix}C&y\\y^T&0\end{pmatrix}.
\]

Using (11),

\[
\widetilde B\widetilde C=
\begin{pmatrix}J-I+2xy^T&\mathbf1_n\\
\mathbf1_n^T&2\end{pmatrix}.
\]

Therefore its discrepancy is `2xy^T` on the old block and `2` on the new diagonal, with all new off-diagonal positions correct. The order is `4q+3`, and the error count is `4q+1=n−2`.

The new vertex is dirty but has no `B` neighbor in the old clean set. Thus this odd family lies outside the all-core-labels-appear hypothesis in Sections7--9; its existence does not contradict the even-order classification there.

The same calculation describes adding `k≥0` mutually nonadjacent such vertices in both factors. The old discrepancy becomes `(k+1)xy^T`; the new `k×k` product block is `2J_k`, so its discrepancy is `J_k+I_k`. Hence the exact counts are

\[
n=4q+2+k,\qquad e=4q+k^2,
\qquad n-e=2+k-k^2.
\]

The best gap in this entire repeated-vertex extension is therefore two, attained exactly at `k=0,1`. For `k=2`, the order is divisible by four and the construction has `e=n`. Further repetitions cannot improve the asymptotic coefficient below one.

## Status

This is an author-level analytic construction and complete restricted-template optimum, with exact executable support. It is not claimed to determine the unrestricted clique distance, and it does not count as another original problem. The scope should be read alongside the current unrestricted linear lower bound and any stronger constants established elsewhere in the dossier.
