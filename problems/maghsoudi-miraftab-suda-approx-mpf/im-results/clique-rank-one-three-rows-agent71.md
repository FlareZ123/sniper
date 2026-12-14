# Three nested error rows already force e ≥ n

Agent 71 theorem, 2026-12-14. This continues the sharp two-row boundary analysis. It is an analytic companion theorem, not an unrestricted classification or a new original-problem count.

## Theorem

Let `B,C` be symmetric zero-diagonal Boolean matrices on `n≥2` vertices, `n≠1 (mod4)`. Suppose `E=BC−(J−I)` is nonzero, entrywise nonnegative and rank one. Suppose its row support `A` has size three and is contained in its column support `S`, of size `q`. Then

\[
\boxed{e=3q\ge n.}
\]

The transpose statement holds for three nonzero columns contained in the row support. Thus this class cannot improve on the `n−2` upper family with two nested error rows.

## 1. Common-edge and transport reductions

Write `E=fg^T`, with `f` positive on `A` and zero elsewhere, and `g` positive on `S` and zero elsewhere. The common-edge graph of the two factors is supported exactly on `A` and has no isolated vertex, because all three diagonal entries `f_i g_i` are positive integers. Therefore this graph is either a path `P3` or a triangle `K3`.

Let `U=V\S`, `m=n−q`. If `m=0`, the theorem is immediate. Otherwise associativity and clean parity give positive even clean degrees `r,s`, positive scalars

\[
\alpha=(Bg)_u,\qquad\beta=(Cf)_u,
\]

and

\[
B1=r1+\alpha f,\quad C1=s1+\beta g,
\quad n-1=rs+\alpha\beta.\tag{1}
\]

The product row-sum identity also gives

\[
Cf=\beta1+\mu g,
\qquad
\mu=\frac{\sum_i f_i-r\beta}{\alpha}.\tag{2}
\]

The residue assumption makes `alpha beta>0`. In every normalization used below, `f` and `g` are integral, so `alpha,beta` are positive integers.

We will repeatedly use a small weighted-incidence bound. If `r=2`, then

\[
m\le2q,\qquad n\le3q=e.\tag{3}
\]

To verify it, consider a column-support vertex `i∈S` used by a clean `B` edge. Then `g_i≤alpha`, and its external `B` degree satisfies

\[
d_B(i,U)\le r+f_i(\alpha-g_i),
\]

because its internal core degree is at least the common-edge degree `f_i g_i≤2`. Put `x_i=g_i/alpha∈(0,1]`. Its contribution to the weighted incidence count is at most

\[
\frac{g_i d_B(i,U)}\alpha
\le r x_i+(f_i g_i)(1-x_i)\le2
\]

when `r=2`. Summing over at most `q` used vertices proves (3).

## 2. A path as the common-edge graph

Label its two leaves and center so that the diagonal error degrees are `1,2,1`. The two leaf-to-leaf reciprocal errors have product one, hence both equal one. Scale the rank-one factors so that both leaf coordinates of `f,g` equal one. The center coordinates are positive integers whose product is two. There are exactly two possibilities.

### Case P1: f_A=(1,1,1), g_A=(1,2,1)

The vector `Cf` on `A` is the internal `C[A]` degree vector. The center has degree two; each leaf has degree one or two. Equation (2) gives the center value `beta+2mu=2`, and both leaf values `(beta+2)/2`.

Since `beta` is an integer between one and three and the leaf degrees are integral, `beta=2`, `mu=0`, and `C[A]=K3`. But (2) would then give `3−2r=0`, impossible for integer `r`. This case does not occur.

### Case P2: f_A=(1,2,1), g_A=(1,1,1)

The graph `C[A]` contains the common `P3`. If it had the extra leaf-to-leaf edge, its weighted `Cf` values would be `3,2,3`, contradicting (2), whose right side is constant on `A`. Hence `C[A]=P3`, and its weighted values are all two.

Therefore

\[
\alpha(2-\beta)=4-r\beta,
\qquad\beta\in\{1,2,3,4\}.\tag{4}
\]

For `beta=1`, positivity of `alpha=4−r` and even positive `r` force `r=2`. For `beta=2`, (4) directly gives `r=2`. Equation (3) settles both cases.

For `beta=3` or `4`, every clean vertex is joined by `C` to the center: the two leaves alone have total `f` weight only two. The center has full degree `s+beta` and two internal `C` neighbors, so `s≥m+2−beta`.

If `beta=3`, equation (4) gives `alpha=3r−4`. Thus

\[
n-1=rs+3\alpha\ge rm+8r-12,
\]

and `(r−1)m≤q−8r+11≤q−5`. If `beta=4`, then `alpha=2r−2`, and similarly `(r−1)m≤q−6r+7≤q−5`. In either case `m<q`, so `n<2q<3q=e`.

## 3. A triangle as the common-edge graph

Now every diagonal error is two, and both `B[A]` and `C[A]` are the whole triangle. For any two coordinates,

\[
E_{ij}=2f_i/f_j
\]

is a positive integer, and the reciprocal pair has product four. Thus the ratio between any two `f` coordinates is one, two or one-half. After scaling, either all `f` coordinates equal one, or they lie in `{1,2}` with both values present; then `g_i=2/f_i` on `A`.

### Case T1: all f_A=1 and all g_A=2

The internal degree equation `Cf=2` and (2) give

\[
\alpha(2-\beta)=2(3-r\beta),
\qquad\beta\in\{1,2,3\}.\tag{5}
\]

If `beta=1`, positivity of `alpha=6−2r` forces `r=2`, and (3) applies. If `beta=2`, equation (5) would give `3=2r`, impossible.

If `beta=3`, every clean vertex is joined by `C` to all three core vertices. Each has full degree `s+6` and two internal core neighbors, so `s≥m−4`. Equation (5) gives `alpha=6r−6`. Therefore

\[
n-1=rs+3\alpha\ge rm+14r-18,
\]

which gives `(r−1)m≤q−14r+17≤q−11`. Again `n<2q<e`.

### Case T2: f_A has both values one and two

Let `k∈{1,2}` be the number of coordinates equal to two, so `sum f=3+k`. Since `C[A]=K3`, equation (2) says

\[
(3+k)-f_i=\beta+2\mu/f_i
\]

for both values `f_i=1,2`. Subtracting these two equations gives `mu=1`, and substituting back gives `beta=k`. Equation (2) then yields

\[
\alpha=3+k-rk=3-(r-1)k.
\]

Its positivity, with positive even `r`, forces `r=2`. Equation (3) finishes this case.

All possible common-edge graphs and rank-one normalizations have been exhausted, proving `n≤3q=e`.

## Scope and next obligation

The small support classification is exact for a three-element row support contained in the column support. The argument does not treat row support of size at least four, nonnested supports, signed errors, or rank greater than one. The broader question whether every nonnegative rank-one clique discrepancy satisfies `e≥n−2` remains open in this note; the two-row family is sharp if that conjecture holds.
