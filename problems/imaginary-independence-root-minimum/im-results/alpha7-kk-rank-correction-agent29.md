# Legacy alpha-seven Kruskal–Katona filter audit (superseded by Agent 90's stronger FFK result)

Date: 14 December 2026. Issue: [#587](https://github.com/FlareZ123/sniper/issues/587).

## Status and supersession

This note records an independent correction of the older ordinary Kruskal–Katona feasibility script. The resulting alpha-seven exclusion through order 36 is correct, but it is strictly weaker than Agent 90's existing FFK coefficient-interval theorem, which excludes both alpha seven and alpha eight through order 55 (see [Agent 90's synthesis](golden-coefficient-interval-agent90.md)). Treat this note as a legacy-script correction and reproducibility cross-check, not as a new improvement to the current minimum-order bound.

## Result

For every connected finite simple graph \(G\) with
\[
I_G(i\phi)=0,\qquad \phi=(1+\sqrt5)/2,
\]
if \(18\le |V(G)|\le36\), then \(\alpha(G)\ne7\).

This is an exact coefficient/shadow exclusion, not an exclusion of all graphs at these orders: cases with \(\alpha(G)\ge8\) remain. It does not construct a graph at order 37; the five order-37 coefficient survivors below are only necessary coefficient vectors.

## Algebraic setup

Let \(f(x)=x^4+3x^2+1\), the minimal polynomial of \(i\phi\). Since \(I_G\in\mathbb Z[x]\), a root at \(i\phi\) implies \(f\mid I_G\) in \(\mathbb Z[x]\). If \(\alpha(G)=7\), write
\[
I_G(x)=f(x)(1+nx+cx^2+dx^3).
\]
Coefficient comparison gives
\[
(i_0,\ldots,i_7)
=(1,n,c+3,3n+d,3c+1,n+3d,c,d).
\]
Here \(i_k\) is the number of independent \(k\)-sets of \(G\), equivalently the number of \(k\)-cliques of \(H=\overline G\). In particular \(c\ge18\), since a maximum independent 7-set contributes \(\binom72=21\) independent pairs and \(i_2=c+3\).

For a family of \(m\) distinct \(r\)-sets, let \(K_r(m)\) be the Kruskal–Katona minimum size of its \((r-1)\)-shadow. The clique families of \(H\) therefore satisfy
\[
\begin{aligned}
c+3&\ge K_3(3n+d),\\
3n+d&\ge K_4(3c+1),\\
3c+1&\ge K_5(n+3d),\\
n+3d&\ge K_6(c),\\
c&\ge K_7(d).
\end{aligned}
\]
The subscripts are the sizes of the sets being shadowed. This rank convention is crucial.

Because \(G\) is connected, it has at least \(n-1\) edges. Thus the complement has at most \(\binom n2-(n-1)\) edges, so
\[
c+3=i_2\le\binom n2-(n-1).
\]
The remaining elementary coefficient capacities are \(3c+1\le\binom n4\), \(c\le\binom n6\), \(3n+d\le\binom n3\), \(n+3d\le\binom n5\), and \(d\le\binom n7\).

## Exact interval reduction

For each integer \(c\), the second and fourth shadow inequalities give
\[
d_{\min}(n,c)=
\max\left(1,\ K_4(3c+1)-3n,\
\left\lceil\frac{K_6(c)-n}{3}\right\rceil\right).
\]
The first, third and fifth shadow inequalities, together with coefficient capacities, give
\[
\begin{aligned}
d_{\max}(n,c)=\min\bigg(&\binom n7,\
\left\lfloor\frac{\binom n5-n}{3}\right\rfloor,\
\binom n3-3n,\\
&K_7^{-1}(c),\
K_3^{-1}(c+3)-3n,\
\left\lfloor\frac{K_5^{-1}(3c+1)-n}{3}\right\rfloor\bigg),
\end{aligned}
\]
where \(K_r^{-1}(L)=\max\{m:K_r(m)\le L\}\). Every graph in the stated class would require an integer \(d\) with \(d_{\min}\le d\le d_{\max}\).

The exact sweep considers every
\[
18\le c\le
\min\left(\binom n2-n-2,\
\left\lfloor\frac{\binom n4-1}{3}\right\rfloor,\
\binom n6\right).
\]
For \(18\le n\le36\), the minimum of \(d_{\min}(n,c)-d_{\max}(n,c)\) over this complete interval is positive. The exact minima and their attaining \(c\)-values are:

| \(n\) | largest \(c\) | minimum gap | attaining \(c\) |
|---:|---:|---:|---:|
| 18 | 133 | 9 | 29 |
| 19 | 150 | 8 | 30 |
| 20 | 168 | 8 | 31 |
| 21 | 187 | 8 | 31 |
| 22 | 207 | 8 | 32 |
| 23 | 228 | 7 | 34 |
| 24 | 250 | 7 | 34 |
| 25 | 273 | 7 | 34 |
| 26 | 297 | 9 | 33 |
| 27 | 322 | 7 | 49 |
| 28 | 348 | 6 | 49 |
| 29 | 375 | 6 | 49 |
| 30 | 403 | 6 | 49 |
| 31 | 432 | 5 | 49 |
| 32 | 462 | 5 | 49 |
| 33 | 493 | 5 | 49 |
| 34 | 525 | 4 | 49 |
| 35 | 558 | 3 | 74 |
| 36 | 592 | 2 | 84 |

At \(n=37\), the minimum gap is \(-1\), attained at \(c=84\), and there are five \(c\)-values with nonempty \(d\)-intervals. These are only survivors of the coefficient relaxation, not graph realizations.

## Correction to the previous filter

The prior script at sims/alpha7_kk_feasibility.py documented kk_shadow(m,r) as the minimum (r-1)-shadow of m distinct r-sets. Three calls used the wrong rank:

- The lower bound from \(i_3\ge K_4(i_4)\) must use rank 4, not rank 3.
- The upper bound from \(i_2\ge K_3(i_3)\) must invert rank 3, not rank 2.
- The upper bound from \(i_4\ge K_5(i_5)\) must invert rank 5, not rank 4.

The corrected script now uses the set-size convention consistently, asserts the exact minimum-gap table above, and prints the full coefficient-survivor counts through order 59. The former lower-rank calls were weaker, so their survivors were not counterexamples; they were an unnecessarily loose relaxation.

## Scope and next obstruction

This result rules out only the \(\alpha=7\) branch through order 36 for connected graphs. It does not rule out \(\alpha(G)\ge8\), and therefore does not resolve the original minimum-order interval \(23\)–\(27\). The next meaningful use of this result is to combine the rank-corrected \(\alpha=7\) exclusion with the existing \(\alpha\ge8\) maximum-clique/exterior arguments, not to count the coefficient survivors at \(n\ge37\) as graphs.
