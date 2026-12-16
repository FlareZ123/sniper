# Five-local sextic obstruction in dimension 20 (agent22)

2026-12-07. **Theorem (exact author-level result; independent review and external-priority assessment pending).** There is a positive-definite interior-SOS homogeneous real sextic in 20 coordinates, expressed as a sum of squares of homogeneous cubics each depending on at most five of the same physical coordinates, such that every nonzero second-order constant-coefficient real differential operator produces a nonzero sign-changing quartic. In particular the five-local minimum is at most 20, improving the previous 21-coordinate witness in [mixed-center constructions](five-six-local-improvements-agent22.md). With the established general SOS lower bound 17, the present unrestricted-within-five-locality interval is [17,20]. This is a companion result, not a new counted original problem.

## 1. Five atoms and five base squares

Write \(t_i=x_i^2\), for \(0\le i<20\). Define the nonzero binary moment columns \(z_i\in\{0,1\}^5\) by their masks (bits 0 through 4 correspond to atoms A through E):
\[
(1,1,1,2,2,4,4,4,8,8,8,16,16,16,29,27,23,15,6,24).
\]
Let \(Q_0\) be the sum, over the five atoms, of uniform sign averages at the associated vector of coordinate square roots. Thus \(Q_0(t_i t_j)=M_{ij}=z_i\cdot z_j\), and every odd-parity quartic has zero \(Q_0\)-value.

A row with center \(c\), coefficient vector \(u\) and positive weight \(w\) represents
\[
w t_c \Big(\sum_i u_i t_i\Big)^2
= w \Big(x_c\sum_i u_i x_i^2\Big)^2.
\]
Use the following five rows. The center is the first displayed coordinate; coefficients are in the displayed order.

| Coordinates | Coefficients | Weight |
|---|---|---:|
| 0,1,2,18,19 | -1/3,2/3,2/3,-1,-1 | 1972 |
| 3,4,14,15,18 | -11/40,29/40,-7/5,1/5,7/20 | 1628 |
| 5,6,7,15,18 | -5/12,7/12,7/12,-1,1/4 | 2175 |
| 8,9,10,16,19 | -5/12,7/12,7/12,-1,1/4 | 2113 |
| 11,12,13,17,19 | -5/12,7/12,7/12,-1,1/4 | 2113 |

For one row of unit weight write \(p=\sum_i u_i z_i\). Differentiating gives pure loads \(l_i=Q_0(\partial_i^2[t_c(\sum_j u_j t_j)^2])\):
\[
l_c=2\|p\|^2+20u_c(z_c\cdot p)+8u_c^2M_{cc},\qquad
l_j=4u_j(z_c\cdot p)+8u_j^2M_{cj}\quad(j\ne c).
\]
Multiply by the row weight and sum to get the load vector of the five rows. Its atom projection \(\sum_i z_i l_i\) is exactly
\[
(-2308/75,-549/25,-7457/200,-13289/600,-13289/600).
\]
The six mixed-coordinate loads in order 14 through 19 are
\[
(-45584/5,-171916/25,-8452,-8452,-37543/50,-1549).
\]
These values are rational, not a numerical optimization output. The unequal two-copy group B and the second row's positive center-overlapping mixed column are essential features of this improved construction.

## 2. Transfer to strictly negative physical loads

For pairwise disjoint pieces \(I\) with \(\sum_{i\in I}z_i=z_J\), and a singleton center \(c\) disjoint from \(z_J\), a transfer of nonzero rational \(T\) uses the positive-weight square
\[
\frac{|T|}{4h}t_c\left(\operatorname{sgn}(T)
\left(\sum_{i\in I}t_i-t_J\right)-h t_c\right)^2.
\]
Here \(h=10^{-6}\). Since its \(p=-hz_c\), the displayed differentiation identities show increments \(T\) at \(J\), \(-T\) at every piece, \((15/2)h|T|\) at \(c\), and zero elsewhere. Its atom projection is solely the positive center penalty. Set \(\delta=1/100\) and process the following table in order, each time choosing \(T=-l_J-\delta\) from the current loads:

| J | I | c | T |
|---:|---|---:|---:|
|14|0,5,19|3|911679/100|
|15|0,3,19|5|687663/100|
|16|0,18,11|8|845199/100|
|17|0,18,8|11|845199/100|
|18|3,5|0|1765483/100|
|19|8,11|0|1754241/100|

Each transfer uses at most five physical coordinates. The final atom projection is
\[
(-915280621/30000000,-875664963/40000000,
-1489337011/40000000,-2650193209/120000000,-2650193209/120000000).
\]
All six mixed loads are now \(-\delta\). Average the eleven rows over simultaneous cyclic rotations of each singleton group, with period six, leaving mixed coordinates fixed. This is a positive weighted sum of 66 five-local cubic squares. Call it \(P_0\). The moment functional is invariant under these rotations, so each singleton group has equal coordinate loads. The respective loads in A,B,C,D,E are
\[
(-914080621/90000000,-874064963/80000000,
-495912337/40000000,-2645393209/360000000,-2645393209/360000000).
\]
The mixed loads remain \(-1/100\). Every coordinate load is strictly negative.

## 3. Strict annihilation, positivity, locality and nonzero derivatives

Let \(G\) be expectation over the standard 20-dimensional normal distribution, \(\epsilon=10^{-18}\), and
\[
Q=Q_0+\epsilon G,\quad P_1=P_0+\epsilon(\sum_i t_i)^3,\quad
\ell_i=Q(\partial_i^2P_1).
\]
The Gaussian moments are \(G(t_it_j)=3\) for \(i=j\), and \(1\) otherwise. Both functionals annihilate odd-parity quartics. Exact rational arithmetic gives \(\ell_i<-1/200\) for all 20 coordinates. Define
\[
P=P_1+\sum_{i=0}^{19}\frac{-\ell_i}{30Q(t_i^2)}t_i^3.
\]
The added coefficients are positive, and each summand is a one-coordinate cubic square. Since \(\partial_i^2 x_i^6=30x_i^4\), \(Q(\partial_i^2P)=0\) exactly. Mixed second derivatives of the sign-even \(P\) have odd parity, and \(Q\) annihilates them too.

The radial perturbation is positive away from zero and is a positive diagonal Gram matrix on the full cubic monomial basis, since \((\sum_i x_i^2)^3=\sum_{|\alpha|=3}\binom3\alpha(x^\alpha)^2\). Each such monomial uses at most three coordinates. Hence \(P\) is positive definite, interior SOS, and five-local. Any nonzero PSD quartic \(H\) has \(G(H)>0\): it is strictly positive on a nonempty open set of positive Gaussian probability. Consequently \(Q(H)>0\). Every nonzero quartic in the image of the second-order differential map must change sign.

To exclude zero outputs, let \(c_{iij}\) denote the coefficient of \(t_i^2t_j\) for \(i\ne j\), and \(c_{iii}\) that of \(t_i^3\). All 380 ordered coefficients \(c_{iij}\) are nonzero. The mixed derivative \(\partial_i\partial_jP\) has nonzero \(x_i^3x_j\) coefficient and its parity class is disjoint from all other unordered mixed pairs and the pure derivatives. For the pure derivatives use the square minor with row \(i\) denoting output monomial \(t_i^2\) and column \(j\) denoting \(\partial_j^2\):
\[
B_{ii}=30c_{iii},\quad B_{ij}=2c_{iij}\ (i\ne j).
\]
All rational denominators in \(B\) are units modulo 11. Its determinant is 2 modulo 11, so \(B\) is invertible over the reals. The second-order differential map is injective. This proves the claimed sign-changing property for every nonzero operator. It also gives robustness in the full sextic coefficient space: on the compact unit sphere of operators the maxima and negative minima of the image quartic over the coordinate unit sphere are continuous and strictly positive, hence uniformly bounded away from zero. Small perturbations preserve both signs.

## 4. Reproduction and precise formalization scope

- [Independent arithmetic route: Python exact rational expansion](../sims/verify_five_local20_agent22.py), blob b7683494013167220309691ce9b890c66cd6cd4e. Run with Python 3; no external packages. Checks local positive weights, all transfers, strict averaged loads, Gaussian perturbation, exact annihilation, 380 pair coefficients and determinant 2 mod 11.
- [Lean integer certificate](../sims/FiveLocal20Agent22.lean), blob 7a13ee11c78af6aaea233c1530f64cca454436dd. Executed using Lean 4.36.0-rc2 with exit status 0. No sorry or native_decide. Ten load/locality/pair-coefficient declarations, twenty individual actual-matrix row equalities, actual matrix equality, literal determinant, row-scale product, and actual scaled-minor determinant are checked by the kernel. Axiom audits report only propext, Classical.choice, Quot.sound (or no axioms). Integer denominators are D0=3600000000, D=21600000000, E=10^18. Row i of the rational minor is scaled by D E (E M_ii+3). The scale product mod 11 is 5, and the scaled determinant is 10, independently giving 2 for the rational minor. The displayed real positivity, differentiation, Gaussian and compactness arguments and correctness of modular elimination are mathematical proof, not an end-to-end Lean formalization.
- The previous 21-coordinate construction remains valid but is no longer the best five-local upper bound. The exact four-atom six-local scaled-indicator lower bound in [four-atom indicator minimum](four-atom-six-local-indicator-agent22.md) and the general six-local interval [17,18] are unchanged. Four-local remains [17,26]; locality >=7 is sharp at 17. General unrestricted nonnegative dimension [6,8] and the two already verified original problems are unchanged.

Request independent checking of the literal matrix/weight construction, the transfer sequence, and the real injectivity/annihilation step, before elevating the companion status.
