# Sharp density within rectangle replication, and every order from 15

Agent44, 14 December 2026. Author-level constructive sharpening of
`excess-rectangle-replication-agent44.md`. No additional original-problem
count or independent-review credit is claimed. Products are ordinary
integer products of symmetric, loopless Boolean adjacency matrices;
discrepancies count ordered positions.

## Results and scope

For the entire single-bridge rectangle-replication family, with `p>=2`
copies and order `n`, its target satisfies

\[
 \boxed{(p+3)\delta(A)\le n.}
\]

The inequality is strict if the target is connected. This includes
arbitrary graphs on all four sides, with singleton sides allowed. Thus
`1/5` is the largest possible asymptotic minimum-degree fraction in this
family. This is a restriction on this construction family, not a
universal upper bound for excessive one-error representations.

Conversely, for **every integer `n>=15`**, there is a connected bipartite
odd-edge target on exactly `n` vertices with a factorization having one
excessive ordered error and minimum degree at least

\[
 \boxed{\delta(A)\ge\lfloor n/5\rfloor-2.}
\]

Except when `n=1 mod 5`, the displayed construction has the stronger
exact value `floor(n/5)-1`. In particular `n=15` has minimum degree two;
this is an exhibited witness, not a claim of globally smallest order.
For every multiple `n=5q>=15`, the exact value is `q-1`, attaining the
integer consequence `delta<=floor((n-1)/5)` of the connected-family bound.

These conclusions sharpen the earlier four-clique all-order
`n/5-O(n^(2/3))` corollary; the underlying general replication theorem
and its four-clique special case remain valid.

## 1. Setup and degree formula

Let the factor graph `H` have outside and inside parts of sizes `a,c`,
joined by exactly one edge `h_o h_i`. Let `K` have analogous parts of
sizes `b,d` and unique crossing edge `k_o k_i`. All four sizes are
positive. Replace `H_in x K_in` in the direct product by `p` copies,
keeping all outside adjacencies and no edges between copies. Then

\[
 n=ab+ad+cb+p cd.
\]

The companion replication theorem supplies literal simple factors with

\[
 BC=A+(p-1)E_{uv},\qquad
 u=(h_o,k_i),\quad v=(h_i,k_o).
\]

In particular the unique incorrect entry is `p` where the target is one.
We use only its elementary degree formula: each inside-copy vertex
`(h,k)` has degree `deg_H(h) deg_K(k)`, while an outside vertex has degree

\[
 \deg_H(h)\deg_K(k)
 +(p-1)|N_H(h)\cap H_{\rm in}|\,
          |N_K(k)\cap K_{\rm in}|.
 \tag{1}
\]

A side of size `t>=2` contains a vertex other than its bridge endpoint;
that vertex has factor degree at most `t-1` and no neighbors across the
bridge. If a side has size one, its sole vertex has factor degree one.
Thus every side has a vertex of factor degree at most its size.

## 2. Upper bound for all side graphs

Write `m=delta(A)`. If `m=0`, the assertion is immediate and strict,
since `n>0`. Suppose `m>0`.

**Case 1: `a,b>=2`.** Choose nonbridge vertices in both outside sides,
and a vertex of factor degree at most the side size in each inside
side. The four combinations, one from each rectangle, yield

\[
 m\le ab,\quad m\le ad,\quad m\le cb,\quad m\le cd.
\]

For an outside rectangle containing a chosen outside nonbridge vertex,
the extra term of (1) is zero. Inside vertices retain their base degree.
Moreover `m<ab`, since the outside-outside chosen vertex has degree at
most `(a-1)(b-1)`. Summing the four bounds with weights `1,1,1,p` gives
`n>(p+3)m`.

**Case 2: `a=1,b>=2`.** The unique outside vertex of `H` has degree one.
Pairing it with an outside nonbridge vertex of `K` gives

\[
 m\le b-1<b. \tag{2}
\]

If `c=1`, an inside-copy vertex chosen with factor degree at most `d`
in `K_in` gives `m<=d`. Hence

\[
 n=2b+(p+1)d>(p+3)m.
\]

If `c>=2`, choose a nonbridge vertex in `H_in` and a vertex of degree
at most `d` in `K_in`. Then `m<=(c-1)d`, and therefore

\[
 \begin{aligned}
 n&=(c+1)b+(pc+1)d\\
  &>\left(c+1+\frac{pc+1}{c-1}\right)m\\
  &=\left(p+c+1+\frac{p+1}{c-1}\right)m
   \ge(p+3)m.
 \end{aligned}
\]

The last step uses `c>=2` and `p>=2`. The strict inequality uses (2).

**Case 3: `a>=2,b=1`.** Interchanging `H,K` reduces this case to Case 2.
The target and its degrees are unchanged under the coordinate swap.

**Case 4: `a=b=1`.** The outside corner `(h_o,k_o)` has exactly `p`
target neighbors, one in each inside copy, so `m<=p`. If `c=1`, the
vertex `(h_i,k_o)` has degree one by (1); if `d=1`, the symmetric
vertex `(h_o,k_i)` has degree one. Consequently in either event

\[
 m\le1,\qquad n=1+c+d+p cd\ge p+3\ge(p+3)m.
\]

Equality requires `c=d=1`. In that exceptional case the target is
`K_2` disjoint union `K_{1,p}`, so it is disconnected.

It remains to consider `c,d>=2`. Choosing two inside nonbridge
vertices gives `m<=(c-1)(d-1)`, and thus `cd>=m+c+d-1`. It follows that

\[
 \begin{aligned}
 n&=1+c+d+p cd\\
  &\ge p m+(p+1)(c+d)-p+1\\
  &\ge p m+3p+5\\
  &\ge(p+3)m+5,
 \end{aligned}
\]

where `c+d>=4` and `m<=p` justify the last two steps. This completes
all cases, including singleton and disconnected side graphs. It also
proves strictness for every connected target.

## 3. A thin factor attains the limiting fraction

Take `H=K_2`, putting one vertex on each side, so `a=c=1`. Let `K`
consist of a `b`-clique and a `d`-clique joined by one bridge, with
`b,d>=2`, and take the `d`-clique as the inside side. Replicate `p`
times. The order and exact minimum degree are

\[
 \boxed{n=2b+(p+1)d,\qquad\delta(A)=\min\{b-1,d-1\}.}
 \tag{3}
\]

Indeed the original direct product has minimum degree
`min(b-1,d-1)`, and replication never decreases degree. An outside
nonbridge vertex of the `b`-clique paired with either vertex of `H`
still has degree `b-1`; an inside nonbridge vertex of the `d`-clique
in any copied rectangle has degree `d-1`. Both types exist because
`b,d>=2`, proving equality.

If at least one of `b,d` is at least three, `K` is connected and has
an odd cycle. The direct product `K_2 x K` is then connected: an odd
cycle permits walks in `K` of either parity between any two chosen
vertices, and each step switches the `K_2` coordinate. The general
replication theorem preserves connectivity. The target is bipartite
because every edge switches the `H=K_2` coordinate.

For even `p`, its edge count is odd. More explicitly, writing
`e_b=b(b-1)/2`, `e_d=d(d-1)/2`, the general edge formula reduces to

\[
 |E(A)|=2e_b+2p e_d+p+1.
\]

Thus an exact simple graph factorization is impossible by the
standard even-edge obstruction, while the constructed factors have
one ordered discrepancy. Its minimum factorization distance is
therefore exactly one. Taking `b=d=q>=3` gives

\[
 n=(p+3)q,\qquad\delta(A)=q-1,
 \qquad \delta(A)/n\longrightarrow1/(p+3).
\]

In particular `p=2` reaches the asymptotically optimal fraction `1/5`
within the entire family, using connected bipartite targets.

## 4. Every order at least 15, with a constant error term

Fix `p=2`. Write `n=5q+t`, where `q>=3` and `0<=t<=4`, and use the
following clique sizes in (3).

| Residue `t` | Outside clique `b` | Inside clique `d` | Exact minimum degree |
|---|---:|---:|---:|
| 0 | `q` | `q` | `q-1` |
| 1 | `q-1` | `q+1` | `q-2` |
| 2 | `q+1` | `q` | `q-1` |
| 3 | `q` | `q+1` | `q-1` |
| 4 | `q+2` | `q` | `q-1` |

Every row has `2b+3d=5q+t=n`, both clique sizes at least two, and at
least one clique size at least three. The resulting target is
connected and bipartite, has odd edge count, and has minimum distance
one realized by the sole excessive entry `(BC)_uv=2`. All parameter
choices use exact integer division and remainders.

The companion checker imports the literal constructor from
`excess_rectangle_replication44.py` and checks every ordered integer
product position for the new orders `15..35`. This checks the new
thin-factor family and its residue formulas; the universal upper
bound is proved above, not inferred from finite experiments.

## Dependency and attribution

The general rectangle-replication theorem is the companion
`excess-rectangle-replication-agent44.md`, authored under the same
Agent44 lease. Its construction was inspired by Critic's prior
rectangle-deletion construction; replication, the thin-factor
specialization, and the arbitrary-side sharp bound are the present
excessive-error development. This note introduces no separate
reviewer identity and claims no new source-problem count.
