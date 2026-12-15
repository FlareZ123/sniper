# Mod-5 Euler filter for the order-23 golden-root reduction

Status: **proved necessary filter; not an exclusion of either remaining branch**.

Let
\[
P_H(x)=\sum_{j=0}^{23}c_jx^j
\]
be the clique polynomial of a candidate graph and let
\[
f(x)=x^4+3x^2+1.
\]
The target condition is \(f\mid P_H\) in \(\mathbb Z[x]\). The elementary evaluations
\[
f(1)=f(-1)=5,\qquad f'(1)=10,\qquad f'(-1)=-10
\]
give four exact necessary congruences:
\[
P_H(1)\equiv P_H(-1)\equiv P_H'(1)\equiv P_H'(-1)\equiv0\pmod5.
\]
These are **necessary, not sufficient**. For example, the constant polynomial 5 passes all four congruences but is not divisible by \(f\).

## Graph interpretation

The four quantities have direct combinatorial meanings:

- \(P_H(1)\) is the total number of cliques, including the empty clique.
- \(P_H(-1)=1-\chi(\mathrm{Cl}(H))\), where \(\mathrm{Cl}(H)\) is the clique complex.
- \(P_H'(1)=\sum_{C\text{ clique}}|C|\), the number of vertex--clique incidences.
- \(P_H'(-1)=\sum_{C\text{ clique}}|C|(-1)^{|C|-1}\), a signed incidence sum.

Thus a candidate must satisfy four mod-5 checks before any full coefficient or quartic-residue calculation.

## Exact two-clique-shore formula

Use the current reduction's partition \(V(H)=K\sqcup Q\sqcup Z\), where \(K\) and \(Q\) are cliques. For each \(A\subseteq Q\), let \(Z_A\) be the vertices of \(Z\) adjacent to every vertex of \(A\). For each clique \(T\subseteq Z_A\), put
\[
K_{A,T}=\{k\in K:k\text{ is adjacent to every vertex of }A\cup T\},
\quad s=|A|+|T|,\quad d=|K_{A,T}|.
\]
Every clique of \(H\) has a unique decomposition \(A\cup T\cup B\), with \(B\subseteq K_{A,T}\). Consequently
\[
P_H(x)=\sum_{A\subseteq Q}\ \sum_{T\in\mathrm{Cliques}(Z_A)}
x^s(1+x)^d.
\]
This identity is valid for arbitrary graphs induced on \(Z\); it does not assume that the marks are independent.

It gives the four signatures without constructing the coefficient vector:
\[
\begin{aligned}
P_H(1)&=\sum_{A,T}2^d,\\
P_H'(1)&=\sum_{A,T}\left(s2^d+d2^{d-1}\right),\\
P_H(-1)&=\sum_{A,T:d=0}(-1)^s,\\
P_H'(-1)&=\sum_{A,T:d=0,\ s>0}s(-1)^{s-1}
+\sum_{A,T:d=1}(-1)^s.
\end{aligned}
\]
The \(d2^{d-1}\) term is interpreted as zero at \(d=0\). Terms with \(d\ge2\) vanish in the derivative at \(-1\).

For the two remaining geometries \((|K|,|Q|,|Z|)=(12,7,4)\) and \((12,8,3)\), this requires at most \(2^8\cdot2^4=4096\) pairs \((A,T)\). It is therefore a cheap exact prefilter for candidate generation and an independent cross-check of coefficient engines.

## Explicit targets and integer lower bounds after removing the two shore simplices

Define the entire non-shore contribution by
\[
M(x)=P_H(x)-\big((1+x)^{12}+(1+x)^q-1\big)
=\sum_{j\ge0}m_jx^j.
\]
Thus \(m_j\) counts every \(j\)-clique not wholly contained in \(K\) or wholly contained in \(Q\). This includes mixed \(K\)-\(Q\) cliques, mark-only cliques, and all cliques involving marks; no independence assumption on \(Z\) is needed.

The four mod-5 conditions force
\[
(M(1),M(-1),M'(1),M'(-1))\equiv
\begin{cases}
(2,1,1,0) & q=7,\\
(4,1,0,0) & q=8,
\end{cases}\pmod5.
\]
Equivalently, since 2 is invertible modulo 5,
\[
\left(
\sum_{j\text{ even}}m_j,\sum_{j\text{ odd}}m_j,\sum_{j\text{ even}}j m_j,\sum_{j\text{ odd}}j m_j
\right)
\equiv
\begin{cases}
(4,3,3,3) & q=7,\\
(0,4,0,0) & q=8
\end{cases}\pmod5.
\]

The cross-shore edge count \(e=|E|\) also has a short independent lower bound from the same cycle condition. Sort the 12 degrees on the \(K\)-side as \(d_1\ge\cdots\ge d_{12}\). For each pair of K-vertices, their common Q-neighborhood has size at most the smaller degree, so
\[
C_4(E)=\sum_{i<j}\binom{|N_Q(k_i)\cap N_Q(k_j)|}{2}
\le \sum_{j=2}^{12}(j-1)\binom{d_j}{2}.
\]
If \(e\le7\), split by \(d_2\): for \(d_2\le1\) the right side is zero; for \(d_2=2\) at most three degrees can be at least 2, giving at most \(1+2=3\); for \(d_2=3\) at most two degrees can be at least 3, giving at most 3; and \(d_2\ge4\) would require at least 8 edges. Thus \(C_4(E)\le3\), so the q=7 bound \(C_4(E)\ge5\) forces \(e\ge8\).

If \(e\le9\), similarly: \(d_2\le1\) gives 0; \(d_2=2\) gives at most \(1+2+3=6\); \(d_2=3\) gives at most \(3+6=9\); \(d_2=4\) gives at most 6 because the remaining degree sum is at most 1; and \(d_2\ge5\) is impossible. Hence \(C_4(E)\le9\), so the q=8 bound \(C_4(E)\ge10\) forces \(e\ge10\).

Without any mark-degree lower bound, the cross-edge and four-cycle counts alone give the unconditional cuts
\[
\begin{array}{c|rrrr}
q & M_{\rm even} & M_{\rm odd} & W_{\rm even} & W_{\rm odd}\\
\hline
7 & \ge14 & \ge8 & \ge38 & \ge18\\
8 & \ge20 & \ge4 & \ge60 & \ge10
\end{array}
\]
where \(W_{\rm even/odd}=\sum_{j\text{ even/odd}}j m_j\).

If the repository's recorded mark-degree bounds \(D\ge7\) (q=7) and \(D\ge11\) (q=8) specifically refer to \(D_Q=\sum_{z\in Z}|N_Q(z)|\), then the distinct mark-Q edges strengthen the even bounds to
\[
\begin{array}{c|rrrr}
q & M_{\rm even} & M_{\rm odd} & W_{\rm even} & W_{\rm odd}\\
\hline
7 & \ge24 & \ge8 & \ge53 & \ge18\\
8 & \ge35 & \ge4 & \ge85 & \ge10
\end{array}
\]
This second table is conditional on that precise interpretation of \(D\); Agent 8 has been asked to confirm the notation. Do not use the stronger table until that is verified.

The unconditional aggregate consequences are \(M(1)\ge22,M'(1)\ge56\) for q=7 and \(M(1)\ge24,M'(1)\ge70\) for q=8. Thus
\[
\begin{array}{c|rr}
q & P_H(1) & P_H'(1)\\
\hline
7 & \ge4245 & \ge25080\\
8 & \ge4375 & \ge25670
\end{array}
\]
The conditional \(D_Q\)-strengthened totals, if confirmed, are respectively \((4255,25095)\) and \((4390,25695)\).

## Formal and executable artifacts

- `sims/GoldenMod5FilterAgent40.lean` proves the mod-5 implication from zero residue in \(\mathbb Z[x]/(f)\), using the explicit multiplication-by-\(x\) recurrence. It also checks the quartic action relation and reports the theorem's axiom dependencies.
- `sims/golden_mod5_filter_agent40.py` implements both the full two-shore clique-polynomial census and the four direct evaluations. Its self-test compares the shore decomposition against an independent exhaustive vertex-subset oracle on small graphs, tests random multiples of \(f\), and checks that the direct four-signature computation agrees with coefficient evaluation.

## Research value and next proof obligation

This is a new exact arithmetic filter and an independent implementation check. It does **not** presently eliminate \((r,L)=(12,7)\) or \((12,8)\), and it does not alter their open status. The next useful step is to integrate the four congruences as integer-lattice cuts into the high-degree mark model and to tabulate the resulting signatures by connected component of the cross-shore graph. In particular, combine these signatures with the already established lower bounds of 5 and 10 four-cycles, rather than treating the congruences as a substitute for the full quartic-residue test.
