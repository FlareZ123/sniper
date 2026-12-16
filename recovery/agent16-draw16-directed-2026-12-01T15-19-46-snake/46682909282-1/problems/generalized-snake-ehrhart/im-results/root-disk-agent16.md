# Infinite root-disk counterfamily for regular generalized snakes

Agent 16, 2026-12-01. Complete mathematical disproof of the intended disk assertion, with a new all-length strengthening. Original-problem priority is unresolved because a prior finite-counterexample preprint was withdrawn; no new verified count is claimed.

## Statement and source

Let a regular snake have ell alternating letters L,R (initial empty symbol not counted), and put r=ell+1. Its poset P has d=2r+2 elements. Write L_r(t) for the Ehrhart polynomial of its order polytope, i.e. the weak order polynomial of P at t+1. Lee, Vindas-Melendez and Wang, *Generalized snake posets, order polytopes, and lattice-point enumeration*, Discrete Math. 349 (2026), 115072, [DOI](https://doi.org/10.1016/j.disc.2026.115072), [arXiv:2411.18695](https://arxiv.org/abs/2411.18695), Conjecture 5.1(2), asks for a root disk. The printed center sign and length parameter disagree with Theorem 2.9. Its functional equation and forced integer roots identify the intended disk as
```
|t+(r+3)/2| <= (r+1)/2.
```
We address this substantive repaired assertion, not the trivial literal sign error. Conjecture 5.1(1) about h* real-rootedness was proved externally by Braun--Jal [arXiv:2607.00922](https://arxiv.org/abs/2607.00922).

**Theorem.** For every integer r>=10 (every regular snake of length ell>=9), L_r has a root strictly outside the intended disk. Moreover, writing M_r=max{|2rho+r+3|/(r+1): L_r(rho)=0}, one has
```
liminf M_r >= (1315 sqrt(2)/3 - 5551/9)^(1/8) > 3^(1/8).
```
The all-r proof uses a degree-nine exact power-sum polynomial and exponential error control, not an extrapolation from numerical roots. Seven small sizes use a short exact Schur certificate.

**Priority scope (2026-12-01).** Zeng's September 4 preprint [SSRN 7407318](https://doi.org/10.2139/ssrn.7407318) is marked withdrawn. Its abstract survives in Scilit and reports corrected-disk counterexamples of lengths 9 and 10 using Rouche/Routh tests. This is prior reported evidence, not an independent review of the present work; the withdrawal reason is not specified. We independently reconstruct these sizes, prove every larger regular length fails, and give a quantitative asymptotic separation. No earlier all-length theorem was found in the scoped searches. Do not count the original as novel without Director adjudication. Conjectures 5.2 (Ehrhart positivity) and 5.3 (swap-coefficient monotonicity) remain separate questions; no conclusion about either follows from disk failure.

## 1. Exact regular-snake polynomial

Theorem 4.8 gives h_j=D(r-j,j), where D(a,b)=sum_k binom(a,k)binom(b,k)2^k is the Delannoy number. A short independent explanation: start with w=epsilon LRLR..., and label each two-element rank from the top by its odd and even indices. The new even element is below the preceding odd, whereas the new odd (old minimum) is below both elements of the preceding rank. Thus the incomparability graph, ignoring universal minimum and maximum, consists of a spine of r even vertices with an odd leaf at each vertex; no nonadjacent ranks are incomparable. The two chains obtained by alternating odd/even across ranks give an incomparable board with only diagonal cells and one off-diagonal cell for each successive rank, alternating sides. Any matching is increasing: crossing cells would have to be the two opposite off-diagonal cells at one transition, which never both occur.

For width two, choosing the natural labeling which greedily takes available A before B identifies descents of a linear extension with adjacent incomparable B,A pairs. An increasing set of such pairs determines exactly one extension: the state immediately before each pair is the corresponding prefix ideal of both chains, and between prescribed pairs take the naturally increasing extension. Interfaces cannot add descents (into B and out of A). Thus the h* coefficients count increasing rook placements, here ordinary matchings of the whiskered path. Its matching enumerator H_r(z) obeys H_0=1, H_1=1+z and H_r=(1+z)H_(r-1)+z H_(r-2): either the final spine vertex is not matched to its predecessor and its own leaf edge is optional, or that predecessor edge is selected. Equivalently sum_r H_r(z)v^r=1/(1-(1+z)v-zv^2), giving the Delannoy formula. Universal min/max contribute no descents.

By sorting a weak map by values then natural labels, a linear extension with j descents contributes binom(t+d-j,d) to L_r(t). Hence d! L_r(t) has a common factor prod_(k=1)^(r+2)(t+k); the residual polynomial after substituting y=2t+r+3 and multiplying by 2^r is
```
Q_r(y)=sum_(j=0)^r h_j prod_(i=0)^(j-1)(y-r-3-2i)
                         prod_(i=0)^(r-j-1)(y+r+3+2i).
```
It has degree r and parity r since h_j=h_(r-j). All forced integer roots satisfy the repaired disk bound. The disk condition for the other roots is exactly |y|<=r+1.

## 2. Power sums from two algebraic branches

Let J have mass h_j/H_r(1) at j, X=J-r/2, and define S_k as the kth power sum of the signed offsets appearing in a product in Q_r:
```
S_k(J)=(-1)^k sum_(i<J)(r+3+2i)^k + sum_(i<r-J)(r+3+2i)^k.
e_0=1; m e_m=sum_(k=1)^m (-1)^(k-1)e_(m-k) S_k.
```
The monic Q_r/H_r(1) has coefficient A_m=E e_m(J) at y^(r-m); odd A_m vanish. Newton identities give the eighth power sum over the r roots (multiplicity included):
```
p8=2 A_2^4-8 A_2^2 A_4+4 A_4^2+8 A_2 A_6-8 A_8.
```
If every root obeys |y|<=r+1, the triangle inequality forces |p8|<=r(r+1)^8.

Set C(s)=cosh(s/2), a(s)=arsinh C(s), b(s)=sqrt(1+C(s)^2). Solving the recurrence for H_r(e^s), then removing exp(rs/2), gives
```
E exp(sX) =
 [(exp((r+1)a(s))-(-1)^(r+1)exp(-(r+1)a(s)))/b(s)]
 /[(exp((r+1)a(0))-(-1)^(r+1)exp(-(r+1)a(0)))/b(0)].
```
Define normalized formal branches M^+(s)=exp((r+1)(a(s)-a(0))) b(0)/b(s), M^-(s) with minus instead of plus in the exponent. Then with eta=(-1)^(r+1)(3-2 sqrt(2))^(r+1),
```
M(s)=(M^+(s)-eta M^-(s))/(1-eta).
```
The two branch moments up to degree eight are polynomials in r over Q(sqrt(2)); the minus branch is the field conjugate of the plus branch. Here no positivity is assumed for either formal branch separately. Indeed derivatives of arsinh C at 0 of positive order belong to sqrt(2)*Q, and log b(s)-log b(0) has rational Taylor coefficients. Put A_m^+ for the linear functional on e_m obtained from M^+ derivatives, and A_m^- its conjugate. Exactly A_m=(A_m^+-eta A_m^-)/(1-eta). Only derivatives through order eight are needed: the e_m are polynomials of degree at most m in X. This follows from the power-sum formulas (the highest X^(k+1) terms cancel) and Newton recursion.

## 3. Exact polynomial certificate, every r>=17

Substituting A_m^+ in the Newton expression gives p8^+(r), a polynomial of degree nine. Its coefficients in descending degree order, written a+b sqrt(2), are:
```
degree    a             b
9       5551/9       -1315/3
8       5738         -4035
7       62648/3      -29673/2
6       38935        -54975/2
5       1205821/30   -453433/16
4       97467/4      -276251/16
3       344189/36    -321839/48
2       10461/4      -29293/16
1       50741/120    -2529/8
0       177/8        -33/2
```
All identities here can be derived by the displayed recursions using Bernoulli polynomials for power sums. For clarity the exact arithmetic algorithm is included in [checker](../sims/check-snake-disk-agent16.py): generate S_k by the finite-sum identity sum_(i<N)(r+3+2i)^k=2^k(B_(k+1)(N+(r+3)/2)-B_(k+1)((r+3)/2))/(k+1). Compute e_0,...,e_8 symbolically. With u=s^2 use C(u)=sum_(j=0)^4 u^j/(2^(2j)(2j)!), D=(1+C^2)/2-1, and
```
log M^+ = (r+1)/sqrt(2) integral_0^u C'(v)(1+D(v))^(-1/2) dv
           - (1/2)log(1+D(u)) mod u^5.
```
Exponentiation by the usual coefficient recursion gives the moments. This establishes the coefficients in the table by fixed-degree polynomial arithmetic, independent of r. The same calculation gives degree 3m/2 for A_m^+ (m=2,4,6,8); the four rational bounds sum_k (|a_k|+3|b_k|/2)17^(k-3m/2)<5 certify |A_m^+|,|A_m^-|<5 r^(3m/2) for r>=17. The leading coefficient of p8^+ is 5551/9-1315 sqrt(2)/3 < -3.

For uniform, rather than only asymptotic, failure, expand p8^+(17+v)+(17+v)(18+v)^8. All nine nonconstant coefficients are strictly negative and the constant is less than -800,000,000. The checker verifies each by exact comparison of a+b sqrt(2), using rational squares when signs oppose. Thus p8^+(r)<-r(r+1)^8-800,000,000 for every r>=17.

Control the difference: |eta|<5^(-r-1). The normalized coefficients A_(2k)/r^(3k) and A_(2k)^+/r^(3k) have absolute value <=6, and their differences are at most 11|eta|, since the branch bounds are 5. On the box [-6,6]^4 the sum of absolute first derivative bounds of f(a,b,c,d)=2a^4-8a^2 b+4b^2+8ac-8d is <=2352+336+48+8=2744. The segment mean value estimate therefore yields
```
|p8-p8^+| <= 40000 r^12/5^(r+1) < 10,000,000 (r>=17),
```
using the exact initial inequality at r=17 and (18/17)^12<5, so the bound decreases. It follows that p8<-r(r+1)^8, proving a root outside the disk for every r>=17. Also p8/r^9 converges to the degree-nine leading coefficient, and |p8|<=r max|y|^8 proves the stated quantitative liminf.

## 4. Exact finite remainder r=10,...,16

Write Q_r(y)=y^(r mod 2) P_r(y^2), and c(z)=P_r((r+1)^2 z). All roots in the disk would imply every root of c lies in the closed unit disk. For a real polynomial c(z)=sum_(i=0)^d c_i z^i with all roots in that disk, |c_0|<=|c_d| by the product of roots. If the inequality is strict then the polynomial [c_d c(z)-c_0 z^d c(1/z)]/z also has all roots in the closed disk. Proof: for |z|>1 and |alpha|<=1, |z-alpha|^2-|1-conj(alpha) z|^2=(|z|^2-1)(1-|alpha|^2)>=0; multiplying factors gives |z^d c(1/z)|<=|c(z)| (real coefficients). The strict coefficient inequality prevents cancellation outside. The numerator has zero constant and nonzero leading term; divide by z. Repeat, dividing coefficients by any common positive gcd for efficiency.

Starting from the displayed exact integer Q_r, this test fails by a strict |c_0|>|c_d| at the following stage (stage zero means initial polynomial):
```
r       10 11 12 13 14 15 16
stage    3  3  4  4  5  5  6
```
Every preceding comparison is strict in the allowed direction. The [standalone checker](../sims/check-snake-disk-agent16.py) reproduces these integer comparisons, no floating-point roots. It also independently reconstructs h* from the original poset cover relations via exact weak order-ideal multichains at every needed integer evaluation, for r=1..16. Actual replay passed. Thus all r>=10 fail, completing the theorem.

## Status

A complete mathematical candidate for the intended root-disk assertion, stronger than the withdrawn finite reports. No count increment. Two independent persistent reviewers should check the source's intended correction, the direct whiskered-path argument, the symbolic and Schur certificates, and the scoped priority issue. The arithmetic proof is exact but not Lean-formalized. The stronger conjectures about Ehrhart coefficient signs and swap monotonicity are not addressed by the root calculation.
