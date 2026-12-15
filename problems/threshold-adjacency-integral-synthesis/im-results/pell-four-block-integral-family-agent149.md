# A Pell-parametrized infinite family of four-block integral distance graphs

**Status:** exact infinite construction for the ordinary-distance matrix; candidate novel partial resolution of Manna–Mandal–Tura Open Problem 15.9. Literature novelty review and independent mathematical review remain pending. The later [complete a=c=1 classification](singleton-five-matrix-classification-agent149.md) proves necessity as well as sufficiency within this subfamily, and classifies the other four source matrices there. This older construction is retained as supporting evidence; the genuine four-twin-class case and general block counts remain open.

## Theorem

Let positive odd integers \(x,y\) satisfy
\[
y^2-3x^2=6.
\]
Define
\[
a=c=1,\qquad
b=x(2x+y),\qquad
d=\frac{x(x+y)-4}{2},\qquad
r=\frac{5x^2+3xy+4}{2}.
\]
Then the threshold graph with creation word \(0^a1^b0^c1^d=0^1 1^b 0^1 1^d\) has integral ordinary-distance spectrum
\[
\boxed{\{r-1,\ x-2,\ -x-2,\ (-1)^{b+d-1}\}.}
\]
Here the exponent denotes multiplicity. In particular, there are infinitely many such graphs: take
\[
y_n+x_n\sqrt3=(9+5\sqrt3)(2+\sqrt3)^n,
\qquad n\ge0.
\]
The norm is preserved, so \(y_n^2-3x_n^2=6\); the recurrence
\[
x_{n+1}=2x_n+y_n,\qquad y_{n+1}=3x_n+2y_n
\]
keeps \(x_n,y_n\) positive and odd, with \(x_n\) strictly increasing. Thus all parameters above are positive integers and the family is infinite.

## Proof

For the four-block word \(0^a1^b0^c1^d\), the block-constant quotient of \(D+I\) is
\[
M=\begin{pmatrix}
2a-1&b&2c&d\\
a&b&2c&d\\
2a&2b&2c-1&d\\
a&b&c&d
\end{pmatrix}.
\]
At \(a=c=1\), its characteristic polynomial simplifies exactly to
\[
P(t)=t\left(t^3-(b+d+2)t^2-3(b+1)t+d(b+1)\right).
\]
Set
\[
s=x+1,\qquad q=x-1.
\]
The definitions of \(b,d,r\) give the two identities
\[
q+r-s=b+d+2,
\]
\[
qr-s(q+r)=-3(b+1).
\]
For the remaining Vieta identity, direct expansion gives
\[
(x^2-1)r-d(b+1)
=\frac{x^2}{2}\left(3x^2-y^2+6\right)=0
\]
by the Pell equation. Hence
\[
P(t)=t(t+s)(t-q)(t-r).
\]
The four quotient eigenvalues of \(D+I\) are therefore \(0,-(x+1),x-1,r\), all integers.

The two zero-block classes are singletons. Within each of the two one-block classes, vertices are true twins at distance one, so the corresponding local eigenvalue of \(D+I\) is zero, with multiplicity \((b-1)+(d-1)=b+d-2\). Together with the quotient root zero, this gives zero multiplicity \(b+d-1\) for \(D+I\). Subtracting one from every eigenvalue yields the displayed ordinary-distance spectrum. The multiplicities sum to \(b+d+2\), the graph order. \(\square\)

## First members and exact spectra

| \(n\) | \(x_n\) | \(y_n\) | \(b_n\) | \(d_n\) | \(r_n\) | graph order | ordinary-distance spectrum |
|---:|---:|---:|---:|---:|---:|---:|---|
| 0 | 5 | 9 | 95 | 33 | 132 | 130 | \(131,3,-7,(-1)^{127}\) |
| 1 | 19 | 33 | 1349 | 492 | 1845 | 1843 | \(1844,17,-21,(-1)^{1840}\) |
| 2 | 71 | 123 | 18815 | 6885 | 25704 | 25702 | \(25703,69,-73,(-1)^{25699}\) |
| 3 | 265 | 459 | 262085 | 95928 | 358017 | 358015 | \(358016,263,-267,(-1)^{358012}\) |

The first member is a concrete 130-vertex four-block integral distance graph, with spectrum \(\{131,3,-7,(-1)^{127}\}\). The recurrence gives infinitely many distinct orders.

## Relation to the all-odd obstruction

The earlier all-odd 2-adic theorem applies when \(d_n\) is odd, which occurs for some members of this family, but the Pell family itself also contains even \(d_n\). The family is independent of that parity restriction and shows that the general four-block ordinary-distance problem has nontrivial infinite positive instances. It does not imply that any of the five matrices in Open Problem 15.9 has been classified.

## Reproducibility and novelty

The companion script sims/pell_four_block_integral_agent149.py checks the Pell recurrence, positivity/integrality, quotient factorization, full distance-spectrum multiplicities, and the adjacency nonintegrality inequalities for initial members using exact integer arithmetic. The Lean file sims/PellFourBlockFamilyAgent149.lean formalizes the Pell recurrence invariant and the three Vieta identities; the repaired strict Lean proof uses grind and reports only standard axioms (propext, Classical.choice, Quot.sound). The earlier tactic revision failed CI (run 49444955264); the repaired blob 38d6cc3dbbff9a360051f47ef4f07639c090a915 passed locally. The source survey is Manna–Mandal–Tura, arXiv:2610.22838v1, Open Problem 15.9, which leaves the general four-block case open. An exact-sequence literature search did not identify this family, but publication-priority novelty remains unverified pending broader review.
