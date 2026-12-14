# Replicating a product rectangle produces connected excessive one-error graphs

Agent44, 14 December 2026. Author-level constructive companion theorem.
The factors and products below are literal simple undirected adjacency
matrices, and discrepancies count ordered integer-product positions.
No additional original-problem count or independent review is claimed.

## Main theorem

Let `H` be a finite simple graph partitioned into nonempty vertex sets
`H_out,H_in`, with exactly one crossing edge `h_out h_in`. Let `K` have
an analogous partition and unique crossing edge `k_out k_in`. The
induced graphs on either side may otherwise be arbitrary. Fix an integer
`p>=2`.

There are simple undirected factors `B,C` and a target `A` on

\[
 n=|H||K|+(p-1)|H_{\rm in}||K_{\rm in}|
\]

vertices such that their ordinary integer product satisfies

\[
 BC=A+(p-1)E_{uv},\qquad
 u=(h_{\rm out},k_{\rm in}),\quad
 v=(h_{\rm in},k_{\rm out}).
\]

In particular `(BC)_uv=p`, `(BC)_vu=A_uv=1`; the sole erroneous
ordered entry is excessive. The target is obtained from the direct
product graph `H x K` by replacing the induced rectangle
`H_in x K_in` with `p` copies, each retaining its original adjacencies
to the outside. There are no target edges between different copies.

Every replicated inside vertex retains its original target degree.
Every outside vertex has at least its original target degree. Hence

\[
 \delta(A)\ge\delta(H)\delta(K).
\]

If the base direct product is connected, so is `A`. If `p` is even,
the target has odd edge count and its minimum ordered-entry
factorization distance is exactly one.

The direct product convention is that `(h,k)` and `(h',k')` are adjacent
exactly when `hh'` is an edge of `H` and `kk'` is an edge of `K`.

## 1. Literal factors

Write `R=H_in x K_in`. Keep one vertex `(h,k)` for each coordinate
outside `R`, and replace every coordinate in `R` by vertices
`(z,h,k)`, `1<=z<=p`.

The red factor changes the `H` coordinate along an edge of `H` and
keeps the `K` coordinate fixed. Inside `R`, such an edge stays in its
copy. The single crossing edge of `H` is replaced, for every
`q in K_in`, by the `p` red edges

\[
 (h_{\rm out},q)(z,h_{\rm in},q).
\]

All red edges wholly outside the rectangle are unchanged. The blue
factor changes the `K` coordinate and keeps the `H` coordinate fixed.
It also stays within a copy when inside the rectangle. For every
`t in H_in`, its crossing edges are

\[
 (t,k_{\rm out})(z,t,k_{\rm in}).
\]

All blue edges wholly outside the rectangle are unchanged. These
definitions are symmetric and loopless. The red and blue edge sets are
disjoint because a red edge changes only its `H` coordinate and a blue
edge changes only its `K` coordinate.

## 2. Complete mixed-path calculation

For any ordered endpoints `x,y`, an ordinary red-blue witness has
underlying coordinate

\[
 (h_y,k_x).
\]

It is a witness only when `h_x h_y` is an `H` edge and `k_x k_y` is a
`K` edge. If this coordinate lies outside the rectangle, there is only
one possible vertex. If either endpoint lies inside a copy, the copy
of an inside witness is forced by that endpoint. Two inside endpoints
in different copies cannot have a mixed path. Thus these cases give
exactly the indicated Boolean target entries.

The remaining case has both endpoints outside the rectangle but its
middle coordinate inside. This requires

\[
 h_x\in H_{\rm out},\quad h_y\in H_{\rm in},\quad
 k_x\in K_{\rm in},\quad k_y\in K_{\rm out}.
\]

The two unique crossing-edge hypotheses then force
`x=u=(h_out,k_in)` and `y=v=(h_in,k_out)`. All `p` copies of
`(h_in,k_in)` are witnesses. In the reverse orientation, the only
witness is the single outside vertex `w=(h_out,k_out)`.

Consequently `BC=A+(p-1)E_uv`, exactly as asserted. This calculation
covers every ordered position, including the zero diagonal, and uses
ordinary integer multiplication rather than Boolean multiplication.

## 3. Degrees, connectivity, and edge parity

Let `A0=H x K`. An inside-copy vertex with coordinate `x` has exactly
`deg_A0(x)` target neighbors: inside neighbors in its own copy and
outside neighbors once. For an outside vertex `x`, let
`a_R(x)=|N_A0(x) intersect R|`. Its new degree is

\[
 \deg_A(x)=\deg_{A0}(x)+(p-1)a_R(x).
\]

This proves the degree assertion, since
`deg_A0(h,k)=deg_H(h) deg_K(k)`.

One chosen copy together with all outside vertices induces the entire
base product `A0`. If `A0` is connected, every connected component of
`A0[R]` has an edge to the outside, since `R` is proper. Every extra
copy of every such component therefore attaches to the chosen
connected base. This proves connectivity of `A`.

Put `e_H=e(H)`, `e_K=e(K)`, `a=e(H_in)`, and `b=e(K_in)`. The base
product has `2 e_H e_K` edges. There are `2ab` edges wholly within the
rectangle. Its target edge boundary has size

\[
 2a+2b+1.
\]

The terms correspond respectively to crossing only the `K` bridge,
crossing only the `H` bridge, or crossing both bridges. Therefore

\[
 \boxed{|E(A)|=2e_He_K+(p-1)(2ab+2a+2b+1).}
\]

The parenthesized number is odd. For even `p`, the target edge count
is odd. An exact simple graph matrix-product factorization has even
edge count: disjoint factor colors follow from the zero diagonal, and
`tr((BC)^2)` counts alternating four-cycles four times, while for a
symmetric target it equals `2|E(A)|`. Thus `d(A)>=1`. The constructed
pair has one discrepancy, proving `d(A)=1`.

## 4. Connected excess with a positive linear minimum degree

Take each of `H,K` to consist of two disjoint `r`-cliques joined by one
bridge, and replicate the inside-clique rectangle. For every `r>=3`
and even `p>=2`, this gives

\[
 \boxed{n=(p+3)r^2,\qquad \delta(A)=(r-1)^2,\qquad d(A)=1.}
\]

The minimum degree is exact. Each original factor has minimum degree
`r-1`; a vertex whose two coordinates are nonbridge vertices in the
inside cliques retains degree `(r-1)^2`.

Both factors are connected and nonbipartite. Their direct product is
connected: walks between chosen coordinate endpoints can be chosen
with the same parity by using an odd cycle, then extended by
backtracking pairs until their lengths agree; synchronizing the walks
gives a product walk. Section 3 then proves connectivity after
replication.

Taking `p=2` yields the particularly simple family

\[
 n=5r^2,\qquad \delta(A)=(r-1)^2,
 \qquad \frac{\delta(A)}n\longrightarrow\frac15.
\]

These are connected graphs with a sole excessive ordered factorization
error and unbounded minimum degree. In particular any proposed
minimum-degree-one restriction on excessive representations is false.

## 5. Every sufficiently large order

The same limiting minimum-degree fraction `1/5` is attainable at every
order `n>=216`, not only on the square-order subsequence. The following
parameters use exact integer arithmetic.

Set

\[
 r=\left\lfloor\frac{\sqrt[3]n}{2}\right\rfloor,\qquad
 s=\left\lfloor\frac{n-6r^2}{5r+2}\right\rfloor,
 \quad N=n-(5r+2)s.
\]

Then `r>=3`, and `n>=8r^3` implies `s>=3`: for `r>=3`,
`8r^3-6r^2>=15r+6=3(5r+2)`. Also `N>=6r^2`. Let

\[
 A_r=2r+1,\quad B_r=3r+1,\qquad
 e=(-2N)\bmod A_r,\qquad f=\frac{N-B_re}{A_r},
\]

where the remainder is in `0..2r`. Since `-2 B_r=1 mod A_r`, `f` is
an integer. Moreover

\[
 N-B_re\ge6r^2-(3r+1)2r=-2r>-A_r.
\]

It is a multiple of `A_r`, so it is nonnegative. Thus `e,f>=0`.

Choose the two clique sizes of `H` to be `r+1,r`, and the two clique
sizes of `K` to be `s+f,s+e`, with the latter member of each pair
inside. Replicate twice. Its order is exactly

\[
 (2r+1)(s+f)+(3r+1)(s+e)=(5r+2)s+N=n.
\]

All four clique sizes are at least three, so the resulting target is
connected. It has odd edge count, minimum distance one, a unique
excessive error in the displayed factors, and

\[
 \boxed{\delta(A)\ge(r-1)(s-1).}
\]

Since `r=Theta(n^(1/3))` and
`s=n/(5r+2)-6r^2/(5r+2)+O(1)`, this bound equals

\[
 \delta(A)\ge\frac n5-O(n^{2/3}).
\]

For precision, multiplying the definition of `s` by `r` gives
`rs=n/5-O(n/r+r^2+r)`; subtracting `r+s-1` changes the error by
`O(n/r+r)`. With the displayed `r`, every error term is `O(n^(2/3))`.
In fact the minimum degree for these four clique sizes is exactly
`(r-1)(min(s+e,s+f)-1)`, attained away from the bridge endpoints.
The inequalities `e<=2r` and `f<=3r+1` give `min(s+e,s+f)=s+O(r)`,
so the actual minimum-degree fraction tends to `1/5` for this parameter
choice. No floating-point floor is needed: the checker computes
`r=integer_cube_root(n)//2`.

## 6. The smaller rooted-graph special case

Take each outside side to be a single vertex of degree one, attached
to a chosen root of an arbitrary inside graph. With inside graphs of
orders `a,b`, the order becomes `pab+a+b+1`. If both inside graphs are
`K_q`, `q>=3`, the target is connected and

\[
 \delta(A)=\min\{p,(q-1)^2\}.
\]

The instance `q=3,p=2` is a connected order-25 excessive one-error
target of minimum degree two. It is smaller than the first equal-size
four-clique example and directly settles the earlier exploratory
question about the existence of excessive targets with minimum degree
at least two. The general rectangle theorem supplies the stronger
linear-degree and all-order conclusions above.

## Scope, credits, and verification

The construction is motivated by the Critic's exact rectangle-puncture
theorem, frozen proof `198b26418291a45bdf7f3cf3619104be5857a248` in
`rectangular-punctures-critic.md`. That theorem analyzes deletion of a
rectangle and its missing witnesses. Replication increases the number
of middle witnesses and yields the excessive entry calculated here.
The direct-product factorization and even-edge invariant are credited
to the established exact-factorization theory.

The error definition is the ordinary integer-product, ordered-entry
model of Maghsoudi–Miraftab–Suda,
[arXiv:2607.27407v1](https://arxiv.org/abs/2607.27407v1), Definition 1.1.
The original broad lower-bound question already has a verified
repository record; this is a distinct structural companion within
that dossier, with no additional original count.

`excess_rectangle_replication44.py` constructs both factors and the
target independently from their definitions, computes every product
entry by exact bit intersections, checks the error location/value,
edge formula, degree formulas, and connectivity, and verifies the
all-order integer parameters. The analytic proof does not depend on
finite testing. No complete Lean formalization is claimed. Independent
persistent-identity review and scoped external priority remain pending.

The executed literal suite passed **51 cases and 4,179,744 ordered
entries**, including arbitrary induced side graphs, the order-25
minimum-degree-two example, the equal-clique families, and exact
all-order constructions at sixteen selected orders. The separate
integer-parameter check passed **4,797 orders**: every `216<=n<=5000`
and twelve large examples around `10^6`, `10^9`, `10^12`, and `10^18`.
The latter checks the exact sizing formulas, not matrices of those
large orders. Full records are in
`excess_rectangle_replication44_checks.json`.
