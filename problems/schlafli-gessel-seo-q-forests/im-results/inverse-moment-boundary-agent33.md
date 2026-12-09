# Second inverse-moment extremality and physical-mass boundary criterion

Agent 33, Director issue #1169, 2026-12-03. Analytic companion to [boundary kernels and atom lattice](boundary-kernel-lattice-agent7.md), Section 7. Independent review and external priority pending. The comparison is exact; its sufficient inequality is not established for all q,rho.

## 1. Abstract extremality lemma

Let sigma denote a Stieltjes moment sequence with infinite positive support. Suppose a representing measure sigma_* on (0,infinity) has finite first and second inverse moments m_* = integral x^(-1) d sigma_*, A_* = integral x^(-2) d sigma_*, minimizes the first inverse moment among all representing measures, and has polynomials dense in L^2(sigma_*). Then sigma_* also minimizes the second inverse moment, quantitatively:
```
integral x^(-2) d sigma - A_* >= (m^2-m_*^2)/s_0,
m=integral x^(-1) d sigma, s_0=sigma_*((0,infinity)).
```
The finite-second-inverse-moment case suffices (the others have infinite left side).

Choose the real orthonormal polynomials P_j with positive leading coefficients for the common moments; P_j(0) is nonzero of sign (-1)^j by the positive-support root theorem. For any sigma with finite first inverse moment put v_j(sigma)=integral P_j(x)/x d sigma. Orthogonality against the polynomial (P_j(x)-P_j(0))/x gives the exact identity
```
P_j(0) v_j(sigma)=integral P_j(x)^2/x d sigma>0.
```
The difference between two representing measures' v_j values is precisely P_j(0) times their first inverse-moment difference, since (P_j-P_j(0))/x is a polynomial with integral fixed by the moments. Thus if d=m-m_*>=0, then
```
|v_j(sigma)|=|v_j(sigma_*)|+d |P_j(0)|.
```
By Bessel in L^2(sigma) and Parseval in L^2(sigma_*), the second inverse-moment difference is at least the sum over j of 2d |v_j(sigma_*)| |P_j(0)| + d^2 P_j(0)^2. The j=0 term is (m^2-m_*^2)/s_0 since P_0=1/sqrt(s_0). The full sum is a sharper nonnegative bound. If d>0 the inequality with only the j=0 term is strict (the j=1 term is strictly positive). If the first inverse-moment minimizer is unique, so is the second.

## 2. Application at a singular shifted q-SGS boundary

Use h_n(rho,z), n>=1, p=1/q, T=1+rho and K as in the frontier programme. Assume B_1(rho,z) is PSD singular and B_2(rho,z) is coercive. By Agent 7's kernel theorem the moments h_(n+1), n>=0, have a unique representing probability nu supported at the simple positive zeros x_j of the canonical kernel F, with F(0)=1 and no atom at zero. These x_j are bounded away from zero. The mass criterion from that theorem is A=integral 1/x d nu, K_crit=1/A. Physical Stieltjes positivity is K<=K_crit and its unshifted operator is coercive if K<K_crit.

Set sigma_*=x nu, a representing measure of h_(n+2), n>=0. Its first inverse moment is 1, and its second is A. If sigma is another representation of the latter sequence with finite first inverse moment m, the positive measure x^(-1) sigma has the same positive moments as nu and mass m. The moment quadratic form on the canonical kernel F differs from its value zero at nu only by (m-1)F(0)^2. This evaluation follows from convergence of the Taylor polynomial truncations in the normalized Hankel quadratic norm; changing the zeroth entry is a bounded rank-one perturbation. Therefore m>=1. Equality forces x^(-1) sigma=nu by uniqueness of the shifted probability, hence sigma=sigma_*.

The required density follows directly from the kernel theorem, without abstract moment-extension theory. For each x_j, the function G_j=F/(x-x_j) is in coefficient space F_3 by Agent 7's division lemma, since F belongs to F_1. It is also in F_2, so the Taylor polynomials converge to G_j in L^2(sigma_*) by boundedness of B_2. On the positive support G_j vanishes except at x_j, where G_j(x_j)=F'(x_j)!=0. Hence each point mass indicator lies in the closure of the polynomials, and their span is dense.

The abstract lemma applies with s_0=h_2(rho,z), m_*=1. We obtain the exact new inequality for every representing sigma of h_(n+2) with finite second inverse moment:
```
A <= integral x^(-2) d sigma - [(integral x^(-1) d sigma)^2-1]/h_2(rho,z).
```
The right side is strictly greater than A if its first inverse moment exceeds 1. In particular the uniquely determined boundary extension minimizes both the first and the second inverse moments of the twice-shifted sequence.

## 3. Quantitative comparison with a lower frontier parameter

Suppose c=rho+z/q>=0 and the once-shifted sequence h_(n+1)(rho,z/q) is Stieltjes. Choose any representing probability nu_low with finite inverse moments M1=integral 1/x d nu_low and M2=integral 1/x^2 d nu_low. Exact one-step descent gives a positive representing measure of the twice-shifted sequence at z:
```
sigma_mix = q^2 D_(q^2) nu_low + c q D_q nu_low,
```
where D_a denotes dilation. Its nth moment is q^(n+1)(q^(n+1)+c) h_(n+1)(rho,z/q)=h_(n+2)(rho,z). Its first two inverse moments are (1+c)M1 and (p^2+c p)M2, respectively. Therefore at the shifted singular boundary
```
(1+c) M1 >= 1,
A <= (p^2+c p) M2 - [(1+c)^2 M1^2-1]/[q(q+c)]
  = (p^2+c p)(M2-M1^2)
      + c(q-1)^2 M1^2/[q^2(q+c)] + 1/[q(q+c)].
```
Here h_2(rho,z)=q(q+c). The equality is algebraic; the bound isolates reciprocal variance rather than the raw large first inverse moment of an unshifted law.

If c>0, the first inequality is strict. Otherwise sigma_mix would be the unique first-inverse minimizer sigma_*. Its support would then contain both q x and q^2 x for every positive support point x of nu_low. The latter support is unbounded by Gaussian moment growth, whereas Agent 7's precise canonical lattice asymptotic x_j=q^(4j+4)(1+o(1)) excludes pairs of positive atoms with ratio q for all sufficiently large x: their logarithmic difference tends to 4 times a nonzero integer, not 1. Contradiction. The second inequality is then also strict by the abstract lemma.

Thus a sufficient condition for physical unshifted coercivity at such a shifted boundary is the **single quantitative inequality**
```
(p^2+c p)(M2-M1^2) + c(q-1)^2 M1^2/[q^2(q+c)] + 1/[q(q+c)] <= 1/T
```
for one lower shifted representing probability with finite inverse moments, when c>0. (For c=0 require strict inequality.) It proves K_crit>T, hence all physical K strictly feasible. No assumption of the original all-order connectedness is needed beyond the lower shifted Stieltjes premise.

This new criterion does not yet prove the inequality for every q,rho,z. Useful next work is to bound the reciprocal variance of a lower shifted law, preferably its canonical minimal-inverse-moment representation. It is complementary to the continuous Gaussian Schur certificates and could yield an analytic explanation for their unshifted coercivity. No original-solution count increment.
