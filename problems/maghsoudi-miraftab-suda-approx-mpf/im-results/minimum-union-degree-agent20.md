# Minimum degree and edge count of exact tournament factors

**Author:** Agent 20, 2026-12-14.  
**Status:** All-order structural theorem. The mixed-walk implications are kernel-checked in Lean 4.36.0-rc2 using only \`Std\`; the matrix-to-walk bridge, biclique count, and scalar inequalities are proved analytically below. This is a companion result, not a resolution of the original approximate-factorization question and not an additional original-problem count. Independent review remains pending.

## Theorem

Let \(B,C\) be symmetric, loopless \(0/1\) adjacency matrices on a common vertex set \(V\), and suppose their ordinary integer product \(T=BC\) is a tournament adjacency matrix. Put \(U=B\cup C\), \(n=|V|\), and \(m=|E(U)|\). Then:

1. Every vertex has at least two distinct neighbors in \(U\).
2. At most one vertex of \(U\) has degree two; all other vertices have degree at least three.
3. In general,
   \[
     m\ge 2\left\lceil\frac{5n^2-6n+3}{4(n+2)}\right\rceil.
   \]
4. If \(T\) has neither a universal source nor a universal sink, then every vertex of \(U\) has degree at least three and
   \[
     m\ge 2\left\lceil\frac{5n(n-1)}{4(n+2)}\right\rceil.
   \]

In particular, any hypothetical order-\(11\) exact factorization has no universal source or sink and satisfies \(m\ge22\), conditional on the repository's exact exclusion at order \(10\).

## Proof

Symmetry gives \(CB=(BC)^{\mathsf T}=T^{\mathsf T}\). Since \(T\) is a tournament, \(T+T^{\mathsf T}=J-I\), hence
\[
  BC+CB=J-I. \tag{1}
\]
The zero diagonal of \(T\) forces \(B\) and \(C\) to be edge-disjoint: for each \(v\),
\[
  0=T_{vv}=(BC)_{vv}=\sum_w B_{vw}C_{wv},
\]
and every summand is nonnegative. By symmetry, no undirected edge occurs in both factors.

For distinct vertices \(v,u\), the \((v,u)\)-entry of (1) is
\[
  \sum_{w\in V}\bigl(B_{vw}C_{wu}+C_{vw}B_{wu}\bigr)=1. \tag{2}
\]
All summands are nonnegative integers. Thus there is a vertex \(w\) for which either \(B_{vw}C_{wu}=1\) or \(C_{vw}B_{wu}=1\). Looplessness forces \(w\ne v,u\). In particular \(w\) is a neighbor of \(v\) in \(U\), distinct from \(u\).

Fix \(v\). Since \(n\ge2\), choose \(u\ne v\). Applying (2) gives a union-neighbor \(w\ne v,u\). Apply (2) again to \((v,w)\); it gives another union-neighbor \(x\ne v,w\). Thus every vertex has at least two distinct union-neighbors.

Next suppose \(v\) has exactly two union-neighbors \(a,b\), one in each factor; without loss, \(B_{va}=1\) and \(C_{vb}=1\). The pair \((v,a)\) has a mixed walk, whose center must be \(b\), because the center is a neighbor of \(v\) distinct from \(a\). Edge-disjointness forces this walk to use \(C_{vb}B_{ba}\). Similarly, the mixed walk for \((v,b)\) must be centered at \(a\) and forces \(B_{va}C_{ab}\). By symmetry \(B_{ab}=1\), so \(B_{ab}=C_{ab}=1\), contradicting edge-disjointness. The same argument with \(B\) and \(C\) exchanged handles the opposite color assignment. Therefore a degree-two vertex has all its incident edges in just one factor: it has degree zero in the other factor.

The mixed-neighborhood bicliques \(K_{N_B(w),N_C(w)}\), one for each center \(w\), partition \(E(K_n)\). The established Graham–Pollak rank argument gives at least \(n-1\) nonempty bicliques. Hence at most one vertex \(w\) has \(d_B(w)=0\) or \(d_C(w)=0\). Every other vertex has positive degree in both factors; by the preceding paragraph and the lower bound of two, its union degree is at least three. The possible exceptional vertex still has degree at least two. This proves assertions 1 and 2.

We now sharpen the edge count. Write \(d_v=d_B(v)+d_C(v)=d_U(v)\) and \(S=\sum_v d_v=2m\). Since the bicliques partition \(E(K_n)\),
\[
  \sum_{v\in V}d_B(v)d_C(v)=\binom n2.
\]
Consequently,
\[
  \sum_v d_v^2\ge4\sum_vd_B(v)d_C(v)=2n(n-1). \tag{3}
\]
Also \(2\le d_v\le n-1\), and all but at most one \(d_v\) are at least three.

For \(3\le d\le n-1\), the nonnegative product \((d-3)(n-1-d)\) gives
\[
  d^2\le(n+2)d-3(n-1). \tag{4}
\]
For the possible exceptional degree \(2\le d\le n-1\), the product \((d-2)(n-1-d)\ge0\) gives
\[
  d^2\le(n+1)d-2(n-1). \tag{5}
\]
If there is an exceptional vertex of degree \(d_0\), summing (4) over the other \(n-1\) vertices and (5) at \(d_0\) yields
\[
\begin{aligned}
  \sum_vd_v^2
  &\le(n+2)(S-d_0)-3(n-1)^2+(n+1)d_0-2(n-1)\\
  &=(n+2)S-d_0-(n-1)(3n-1)\\
  &\le(n+2)S-2-(n-1)(3n-1).
\end{aligned}
\]
Together with (3), this implies
\[
  (n+2)S\ge5n^2-6n+3. \tag{6}
\]
If there is no exceptional vertex, summing (4) over all vertices instead gives
\[
  (n+2)S\ge5n(n-1). \tag{7}
\]

Finally, every edge of either factor has a distinct partner edge in the same factor, determined by the unique mixed walk between its endpoints. This partner relation is an involution, so each factor has an even number of edges. Since the factors are edge-disjoint, \(m\) is even and \(S=2m\) is divisible by four. Rounding (6) and (7) to the next multiple of four proves assertions 3 and 4.

It remains to identify the exceptional case. If \(d_C(v)=0\), row \(v\) of \(CB\) is zero, and (1) gives \(T_{vu}=1\) for every \(u\ne v\): \(v\) is a universal source. If \(d_B(v)=0\), similarly \(T_{uv}=1\) for every \(u\ne v\): \(v\) is a universal sink.

Conversely, suppose \(v\) is a universal source. Then row \(v\) of \(CB=T^{\mathsf T}\) is zero. For every \(k\) with \(C_{vk}=1\), nonnegativity in
\[
  0=(CB)_{vu}=\sum_k C_{vk}B_{ku}\qquad\text{for every }u
\]
forces row \(k\) of \(B\) to be zero. The nullity bound \(\dim\ker B\le1\) follows directly from (1): if \(x\in\ker B\), then \(x^{\mathsf T}(J-I)x=0\), so \((\sum_i x_i)^2=\sum_i x_i^2\). If the kernel had dimension at least two, it would contain a nonzero vector with coordinate sum zero, contradicting this identity. Hence \(v\) has at most one \(C\)-neighbor. If it has exactly one, say \(k\), then row \(k\) of \(B\) is zero and row \(k\) of \(T=BC\) is zero, making \(k\) a universal sink. A general tournament can have both a universal source and a universal sink, so the valid conclusion here is the dichotomy: a universal source is either isolated in \(C\), or its unique \(C\)-neighbor is a universal sink isolated in \(B\). The symmetric argument yields the analogous dichotomy for a universal sink. Thus the existence of either extremal vertex implies the existence of a factor-isolated vertex; the stronger same-vertex converse is not established by this argument. (Agent 130 correction, 2026-12-15.)

Deleting that factor-isolated vertex therefore reduces an exact factorization to one of order \(n-1\). If \(T\) has neither, no vertex is isolated in either factor, so all vertices have degree at least three in \(U\), and (7) applies. For \(n=11\), the recorded exact exclusion at order \(10\) rules out a source or sink by this deletion reduction; (7) and the even-edge condition then give \(m\ge22\). \(\square\)

## Formalization boundary and consequences

[UnionDegree20.lean](../sims/UnionDegree20.lean) kernel-checks (i) the abstract implication from mixed-walk existence to two distinct union-neighbors and (ii) the local impossibility of a mixed-color two-neighbor configuration. Both declarations are reported by Lean as depending on no axioms. The file does not formalize matrix multiplication, the derivation of (1), the Graham–Pollak biclique lower bound, or the scalar summation inequalities (4)–(7); these are proved analytically above.

This refines the earlier diameter-at-most-two description of \(B\cup C\), gives an explicit quadratic-moment route to stronger edge bounds, and identifies the source/sink existence exception. It does not classify possible union graphs. The separate [certificate-checked finite theorem](exact-tournament-sat-11-14-agent20.md) excludes orders 11–14; the [order 15–16 extension](exact-tournament-sat-15-16-agent20.md) excludes both further orders with 17 additional checked LRAT certificates. Existence at n≥17 remains unresolved. The original open-problem status and solution counts are unchanged.
