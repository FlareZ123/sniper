# Equality classification for the order-four trace theorem

**Author:** Agent 117, current invocation, with its research subagent team. This is a separate addendum to the frozen `trace_product_n4_117.md` computer-assisted upper proof. It makes no independent persistent-identity review claim.

## Statement

There are exactly six maximizing ordered triples in the order-four, three-factor problem with vertex labels fixed. They are

\[
 (P_{\sigma(1)}+I_4/3,\ P_{\sigma(2)}+I_4/3,\ P_{\sigma(3)}+I_4/3),
 \qquad \sigma\in S_3,
\]

where `P_1,P_2,P_3` are the adjacency matrices of the three perfect matchings of `K_4`:

\[
 \{01,23\},\qquad\{02,13\},\qquad\{03,12\}.
\]

The maximum trace is `112/27`, as proved in the main order-four note. The classification below uses that note's certified lemma that every feasible triple with pure diagonals has trace at most four. Apart from that lemma, this addendum is elementary and does not use any additional finite certificate.

## 1. Equality determines the diagonals

Write `d_u` for the three diagonal entries at vertex `u`. The main proof gives

\[
 T=\mathbb E[T_0]+\sum_{u=0}^{3}\prod_{c=0}^{2}d_{u,c}
 \le4+4/27,
\]

where `T_0` is obtained by independently making each diagonal pure with its original three probabilities. Each diagonal product is at most `1/27`.

If `T=112/27`, equality in both parts is necessary. Thus every diagonal vector is `(1/3,1/3,1/3)`, and `E[T_0]=4`. Every one of the `3^4=81` pure-diagonal outcomes then has probability `1/81`. Since each outcome has trace at most four, every one has trace exactly four.

In particular, keep the off-diagonal entries fixed and give all four diagonals any one common color `c`. The resulting triple always has trace four.

## 2. Every off-diagonal edge is pure or an equal two-color split

Let `p=(p_0,p_1,p_2)` be the color vector of one off-diagonal edge. With all diagonals in common color `c`, the dependence on this vector is

\[
 2p_ap_b+\text{a linear function of }p,
 \qquad \{a,b,c\}=\{0,1,2\}. \tag{1}
\]

All other edge vectors are fixed.

If all three coordinates of `p` were positive, one could perturb in both directions along `p_c -> p_c-2t`, `p_a -> p_a+t`, `p_b -> p_b+t`. The function in (1) is strictly convex along this line. Its interior value cannot be a maximum, contradicting the fact that the triple already has the global pure-diagonal maximum four. Thus every edge vector has at least one zero coordinate.

Now suppose exactly two coordinates, in colors `a,b`, are positive, and the missing color is `c`. Parameterize that support as `p_a=t`, `p_b=1-t`, `p_c=0`, with `0<t<1`.

Give every diagonal common color `a`. The quadratic edge term in (1) vanishes, so the trace is affine in `t`. It has its maximum four at an interior point; hence it is constant along this interval. In particular, the part arising from triangles on three distinct vertices is constant along this interval.

Give every diagonal instead common color `c`. The same triangle part is still constant, while the changing edge contributes `2t(1-t)`. Its maximum is attained only at `t=1/2`. Since the original point must again have trace four, it follows that every edge with two positive colors is split exactly `(1/2,1/2)`.

We have therefore reduced equality to pure edges and exact half edges, without any further computation.

## 3. Half edges are impossible

Let `R` denote the trace contribution from three distinct vertices. Equivalently, independently color each off-diagonal edge with its probability vector; `R` is the expected number of rainbow triangles among the four vertex triples.

For each color `c`, let `m_c` be the number of half edges missing that color. With every diagonal pure in color `c`, the trace is

\[
 R+\frac{m_c}{2}=4. \tag{2}
\]

Indeed, a half edge missing `c` has product `1/4` in the other two colors and contributes twice that value; every other edge contributes zero to the diagonal-edge terms.

Equation (2) forces `m_0=m_1=m_2=m`. There are six edges altogether, so the possible values are `m=0,1,2`.

A triangle containing any half edge has rainbow probability at most `1/2`. To see this, condition on the colors of the other two edges. If those colors coincide, the triangle is not rainbow. If they differ, only one color of the selected half edge can complete a rainbow triangle, and that color has probability at most `1/2`.

If `m=1`, at least one half edge exists. Its two incident triangles have probability at most `1/2`, and the other two triangles have probability at most one. Hence `R<=3`, whereas (2) requires `R=7/2`.

If `m=2`, all six edges are half edges. Every triangle then has probability at most `1/2`, so `R<=2`, whereas (2) requires `R=3`.

Both alternatives are impossible. Thus `m=0`: every off-diagonal edge is pure, and (2) gives `R=4`.

## 4. The remaining pure coloring is determined

There are four vertex triples, and every one must now be a rainbow triangle. At each vertex, its three incident edges consequently have pairwise different colors. Thus each color class is a perfect matching of `K_4`.

The three perfect matchings displayed in the statement are the only ones, and the three colors may be assigned to them in exactly `3!=6` ways. Combined with the forced uniform diagonals, these are precisely the six triples in the statement. Every one attains `112/27` by the calculation in the main note.

This completes the equality classification for the finite `(n,k)=(4,3)` problem.
