# Provisional high-expansion lower bound for fixed-incidence equality graphs

This is a new partial consequence of the all-order equality quotient and the paired-cut P/H profiles. It is **not** a matching construction or a resolution of the \(h>1\) range. Treat it as provisional until the quotient dependency receives its second qualifying full-chain review.

Assume a simple graph attains equality in the universal four-fifths bound and has the quotient cells \(P_i\) (size \(4s\)), \(H\) (size \(2s\)), and \(Q_{ij}\) (size \(2s\)), with \(n=30s\), incidence weight \(m\), \(h=m/(2s)>1\), and \(g=\gcd(m,2s)\). The H-cell bisection profile gives \(m\le2s^2\), so \(s\ge2\) and \(q=\lceil h\rceil\le s\).

The paired-cut argument gives, for every \(C\subseteq P_i\),
\[
c_{G[P_i]}(C)\ge h\min(|C|,4s-|C|,s),
\]
and the averaged H argument gives
\[
c_{G[H]}(C)\ge h\min(|C|,2s-|C|).
\]
In particular, every vertex in each induced P/H cell has internal degree at least \(q\), and every two-vertex subset has internal boundary at least \(2h\).

Consider one such cell on \(v\) vertices. If two adjacent vertices both had degree exactly \(q\), their two-vertex cut would have size \(2q-2<2h\), since \(q-1<h\), a contradiction. Thus the degree-\(q\) vertices form an independent set. Each such vertex has q distinct neighbors, all of degree at least q+1, so at least q vertices have degree at least q+1. If there are no degree-q vertices, every vertex already has degree at least q+1. In either case
\[
\sum_{v\in V(\text{cell})}\deg(v)\ge q(v+1),
\qquad
e(\text{cell})\ge\left\lceil\frac{q(v+1)}2\right\rceil.
\]

A second bound comes from averaging all s-subsets. Every s-subset of a P cell has cut at least hs; every s-subset of H has cut at least hs. For a graph on v vertices with e edges,
\[
\sum_{|C|=s}c(C)=2e\binom{v-2}{s-1},
\]
because each edge crosses exactly \(2\binom{v-2}{s-1}\) such subsets. Therefore
\[
e(P_i)\ge\left\lceil\frac{2h(4s-1)}3\right\rceil
=\left\lceil\frac{m(4s-1)}{3s}\right\rceil,
\]
and
\[
e(H)\ge\left\lceil h(2s-1)\right\rceil
=\left\lceil\frac{m(2s-1)}{2s}\right\rceil.
\]

Each Q cell has at most g connected components by the integer balance \(mb=2sr\), hence at least \(2s-g\) internal edges. The quotient has exactly \(18m\) intercell edges. Consequently, with
\[
P_*=\max\left\{
\left\lceil\frac{q(4s+1)}2\right\rceil,
\left\lceil\frac{m(4s-1)}{3s}\right\rceil
\right\},
\quad
H_*=\max\left\{
\left\lceil\frac{q(2s+1)}2\right\rceil,
\left\lceil\frac{m(2s-1)}{2s}\right\rceil
\right\},
\]
every such graph satisfies the strengthened lower bound
\[
\boxed{e(G)\ge18m+12s-6g+4P_*+H_*.}
\]

Since \(q\ge2\), this immediately implies the simpler corollary
\[
e(G)\ge18m+30s-6g+5,
\]
which is ten edges stronger than the low-expansion component-count bound \(18m+30s-6g-5\). The averaging terms can improve it further. For example:
- \(s=2,m=5\): \(g=1,q=2,P_*=9,H_*=5\), so \(e(G)\ge149\) (versus 139 from the component-count bound).
- \(s=2,m=7\): \(g=1,q=2,P_*=9,H_*=6\), so \(e(G)\ge186\) (versus 175).

This argument uses only the quotient cell profiles, simplicity, the Q-component divisibility bound, and exact double counting. It does not construct graphs attaining the bound. The exact minimum and existence range for \(h>1\) remain open.
