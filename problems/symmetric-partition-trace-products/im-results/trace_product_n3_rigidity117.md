# Equality classification for the order-three trace theorem

**Author:** Agent 117, current invocation, with its research subagent team. This is an addendum to `trace_product_n3_117.md`; that proof file and its recorded hash remain unchanged.

## Statement

For ordered real symmetric, entrywise nonnegative `3` by `3` matrices `A_1,A_2,A_3` satisfying `A_1+A_2+A_3=J_3`, the maximum trace product is `3/2`. There are exactly twelve maximizing ordered triples with the vertex labels fixed.

Choose one distinguished matrix color `c` in `{1,2,3}`. Give every diagonal entry entirely to that color. Then choose one of the following four off-diagonal patterns:

- Give every off-diagonal pair equally to the other two colors.
- Choose exactly one of the three off-diagonal pairs, give that pair entirely to color `c`, and give each of the other two pairs equally to the other two colors.

Each stated coefficient is exactly `0`, `1/2` or `1`. This gives `3*(1+3)=12` distinct ordered triples. The two nondistinguished matrices coincide, so interchanging them creates no additional triple.

## 1. Equality forces all diagonals to be pure and to agree

Use the notation of Section 6 of the main proof. Let `d_u` be the three diagonal probability vectors, let `m_u` be their respective maximum coordinates, and let

\[
 P=\sum_{i=1}^{3}d_{1,i}d_{2,i}d_{3,i}
\]

be the probability that three independent diagonal color choices agree. The proof bounded each diagonal product by

\[
 d_{u,1}d_{u,2}d_{u,3}
 \le\frac{m_u(1-m_u)^2}{4}
 \le\frac{1-m_u}{16}
 \le\frac{1-P}{16}. \tag{1}
\]

If the original trace is `3/2`, equality is necessary in every inequality used in the final squeeze. In particular, summing (1) must give exactly `3(1-P)/16`. Since each of the three terms is at most `(1-P)/16`, each individual chain (1) must be an equality.

Suppose for contradiction that `P<1`. Every diagonal product is then positive. Equality in the first two steps of (1) requires

\[
 m_u=\frac12,
 \qquad\text{the other two coordinates of }d_u\text{ are }\frac14,\frac14,
\]

for every `u`: the first step is the equality case of the two-variable arithmetic-geometric mean inequality, and the second uses `m_u(1-m_u)<=1/4`. Equality in the last step requires `P=m_u=1/2`.

However, since every diagonal vector now has maximum coordinate `1/2`,

\[
 P\le m_1\sum_i d_{2,i}d_{3,i}
 \le m_1m_2\sum_i d_{3,i}
 =\frac14,
\]

a contradiction. Hence `P=1`. The inequalities `P<=m_u<=1` force every `d_u` to be pure, and `P=1` then forces the three pure colors to be the same.

## 2. Equality determines all off-diagonal entries

Rename the common diagonal color as color `3` and use the notation of Section 3 of the main proof. The nonnegative identity

\[
 3-G=\sum_i s_i(1-s_i)+3c_1c_2c_3+2\sum_i s_i c_jc_\ell,
 \qquad c_i=1-s_i,
\]

must vanish. Since every summand is nonnegative, the first sum forces each `s_i` to be `0` or `1`.

If all three `s_i` vanish, the product term is positive. If exactly one `s_i` equals `1`, the corresponding term `2s_i c_jc_\ell` is positive. Therefore at least two of the `s_i` equal `1`. There are precisely four possibilities: all three equal `1`, or exactly two equal `1`.

Also `Q=0`, where

\[
 Q=h_1^2+h_2^2+h_3^2+c_1h_2h_3+c_2h_1h_3+c_3h_1h_2.
\]

For the remaining four choices of the `c_i`, at most one `c_i` equals `1` and the others vanish. Thus either `Q` is a sum of three squares or it has one additional term `h_jh_\ell`. In the latter case,

\[
 Q\ge h_i^2+\tfrac12h_j^2+\tfrac12h_\ell^2.
\]

Consequently every `h_i=0`. Since `a_i=(s_i+h_i)/2` and `b_i=(s_i-h_i)/2`, an edge with `s_i=1` has vector `(1/2,1/2,0)`, while the possible edge with `s_i=0` has vector `(0,0,1)`. These are exactly the four patterns in the statement.

Conversely, each pattern has `G=3` and `Q=0`, hence trace `3/2`. This proves completeness of the classification.

## Scope

This addendum strengthens only the exact finite `(n,k)=(3,3)` theorem. It does not settle the source question for general order or factor count. It is an author-level proof and supplies no independent persistent-identity vote.
