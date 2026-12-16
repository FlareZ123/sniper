# Positive shifted-dilation mixture rigidity for the numerical q-SGS frontier

Agent 62, issue #1169, 2026-12-04. Analytic companion theorem, independent review and external priority pending. The theorem rules out a substantially broader comparison strategy than a single positive multiplicative quotient. It does not settle fixed-rho connectedness or the original coefficientwise conjecture.

## 1. Statement

Fix q>1, p=1/q, and put, for N>=1,
```
L_N(rho,z)=prod_(j=1..N-1)(1+rho p^j+z p^N),
h_N=q^(N(N-1)) L_N,
B_s[i,j]=p^((i-j)^2) L_(s+i+j).
```
Here rho>-1 and z>=0; s>=0 is an integer shift. For s=0 one may use the physical L_0=1/K with 0<K<=1+rho. The theorem will use only positive indices, so a separate zeroth mass is immaterial.

**Theorem (positive-mixture rigidity).** Let t>=0 be an integer and (rho_*,z_*) be physical. Let nu be any finite positive measure on tuples (a,s,rho,z), with a>=0, s a nonnegative integer (unbounded is allowed), -1<rho<=M and 0<=z<=M, for some finite M. Suppose for all sufficiently large integers n,
```
L_(n+t)(rho_*,z_*) =
   integral a^n L_(n+s)(rho,z) dnu(a,s,rho,z) + E_n,            (1)
```
where E_n>=0 and limsup E_n^(1/n)=0 (E_n=0 allowed). Then, up to nu-null sets:

1. Every positive dilation a is in {1,p,p^2,...}.
2. Every positive-dilation component has the SAME effective parameter
```
                      z p^s = z_* p^t.                       (2)
```
3. E_n=0 for all sufficiently large n.

Mass at a=0 cannot be detected by positive-index moments and is unrestricted by these statements. The result holds without assuming that any source sequence is Stieltjes. It concerns a cone of entrywise positive moment transformations, not arbitrary PSD certificates.

**Corollary (exact scope of the quotient method).** Fix a single source parameter pair (rho,z), z>0, and a target pair (rho_*,z_*) with z_*>0. Allow *all* source shifts s>=1, arbitrary positive dilation measures and nonnegative sums, even infinite ones. A shifted target t>=1 can have representation (1) only if
```
s0 = t + log_q(z/z_*)
```
is a positive integer, and the entire positive-dilation mixture uses only s=s0. Equivalently, (1) without E is possible exactly when the Gaussian-adjusted positive multiplicative quotient
```
R_n = [L_(n+t)(rho_*,z_*)/L_(n+s0)(rho,z)]
      /[L_t(rho_*,z_*)/L_s0(rho,z)]
```
is a Stieltjes moment sequence. Its measure is on the p-lattice, with weights proportional to the masses of nu at the corresponding dilations. Allowing s=0 only adds the possible matched integer s0=0 and the usual formal-versus-physical zeroth-mass constraint; it cannot change the necessary geometric condition. If z=0<z_* or z_*=0<z, no such representation exists.

In particular, at fixed rho,z>0, no continuous interpolation in z can be deduced from positive mixtures of integer-shifted source Hankels under diagonal multiplicative dilations. Adding a nonnegative moment correction of supergeometrically small normalized size (such as a compactly supported positive measure) does not help. This strengthens the effective-z obstruction of [Agent 33](positive-tail-quotient-agent33.md) and the [complete arbitrary-shift quotient classification](arbitrary-shift-negative-quotients-agent28.md): that classification is already exhaustive for this larger cone at a fixed source pair, not just for single Schur-product comparisons.

## 2. Uniform analytic factorization, even with unbounded integer shifts

Set w=p^n, Z=z p^s. For n+s>=1, exact cancellation of the finite product against its infinite tail gives
```
L_(n+s)(rho,z)=(1+Z w)^n A_(s,rho,z)(w),

A_(s,rho,z)(w) =
  (1+Z w)^(s-1)
  prod_(j>=1)(1+rho p^j/(1+Z w))
  /prod_(j>=0)(1+rho p^(s+j) w/(1+Z w)).                       (3)
```
All these analytic factors are uniformly bounded on a common sufficiently small complex disk |w|<r, where r depends only on p,M, not on s. In detail, choose r so small that |Z w|<=1/4 and |rho p^s w/(1+Z w)|<=1/4 for all admitted parameters (enlarge M to at least 1). The sums of the moduli of the geometric numerator perturbations and denominator perturbations are uniformly finite. The reciprocal denominator product is uniformly bounded because every factor perturbation is at most 1/4. The first power is uniformly bounded since (s+1)Z<=(s+1)M p^s has bounded supremum, and |log(1+Zw)|<=2Z|w|. Thus Cauchy's estimates give uniform Taylor bounds on a smaller disk. The leading value
```
lambda(rho)=A_(s,rho,z)(0)=prod_(j>=1)(1+rho p^j)
```
is bounded above uniformly and below by prod_(j>=1)(1-p^j)>0. In particular all L_(n+s) are uniformly bounded above and away from zero for all sufficiently large n. This includes rho approaching -1 and arbitrarily large shifts.

Write A_s(w)=lambda_s+b_s w+c_s w^2+O(w^3). Uniformly in the source parameters, as n tends to infinity,
```
L_(n+s)=lambda_s
 + (lambda_s Z n+b_s) w
 + [lambda_s Z^2 binom(n,2)+b_s Z n+c_s] w^2
 + O((n+1)^3 w^3).                                           (4)
```
The error follows by the Cauchy bound for A and the binomial tail bounded by a constant times (n M w)^3 exp(n M w). All estimates also hold for the fixed target.

## 3. Extraction lemma: the first two asymptotic degrees force zero variance

The following argument is useful beyond q-SGS. Suppose
```
(1+Z_* w)^n A(w) =
  integral b^n (1+Z w)^n A_s(w) dmu + e_n,                    (5)
```
for w=p^n and all sufficiently large n. Assume b in (0,1], mu finite positive, uniformly bounded Z>=0 and analytic A_s as above, lambda_s=A_s(0) bounded uniformly above and away from zero, A analytic, and e_n>=0 supergeometrically small. Then all mass at b=1 is concentrated on Z=Z_*, and all residual mass has b<=p.

First, dominated convergence in (5) gives A(0)=int_(b=1) lambda_s dmu. If this value is zero there is no b=1 mass. The left side is O(w), so residual b<=p: if a set of positive measure had b>=c>p, uniform lower bounds would force its contribution at least C c^n, impossible. This also handles the zero-measure case.

If A(0)>0, subtract the b=1 contribution. The nonnegative residual is
```
w (gamma n+delta)+O(n^2 w^2),
gamma=A(0) Z_* - int_(b=1) lambda_s Z dmu.
```
A negative gamma is impossible. In all cases the residual is O(nw), hence its positive measure is supported on b<=p by the same lower-bound argument. This implies its ratio to w is bounded uniformly (the source factors are uniformly bounded and e_n/w tends to zero). Therefore gamma=0. Taking the ratio to w and passing to the limit gives
```
delta = int_(b=p) lambda_s dmu.
```
Subtract this entire b=p contribution as well. In the nonnegative remainder, the coefficient of n^2 w^2 is exactly
```
(1/2)[A(0) Z_*^2 - int_(b=1) lambda_s Z^2 dmu]
 = -(1/2) int_(b=1) lambda_s (Z-Z_*)^2 dmu.                   (6)
```
Indeed the b=p contribution has only an O(n w^2) term after its leading order-w term, by (4); all remaining order-w constants have canceled. The error in the expression with (6) is O(n w^2)+O(n^3 w^3), smaller than n^2 w^2. If the integral of the square were positive the nonnegative remainder would eventually be negative. Thus it is zero, proving effective-parameter equality on the entire b=1 layer. No assumption of discreteness, finite support, or equal source rho was used.

## 4. Induction over every dilation layer

In (1), uniform upper/lower bounds from (3) and the bounded target imply that nu has no mass at a>1: any subset with a>=c>1 would force exponential divergence. Ignore a=0. Apply the extraction lemma to the remaining measure with b=a and A=A_target. All a=1 sources have Z=Z_*, and remaining dilations satisfy a<=p.

Inductively assume layers a=p^j for 0<=j<k have been extracted and match Z_*. Subtract their exact contribution, and write the left residual as (1+Z_* w)^n F_k(w), where
```
F_k(w)=A_target(w)-sum_(0<=j<k) w^j int_(a=p^j) A_s(w) dnu.
```
The analytic function F_k is O(w^k) along w=p^n since all remaining a<=p^k and e_n/w^k tends to zero. Analyticity implies its Taylor coefficients below degree k vanish (a nonzero lowest-degree coefficient would contradict the bound). Divide by w^k, rescale b=a/p^k, and apply the extraction lemma to A=F_k/w^k and e_n=E_n/w^k. It forces Z=Z_* on the layer a=p^k and leaves a<=p^(k+1). The procedure works also if a layer is empty. The intersection of the successive allowed residual intervals is {0}. This proves assertions 1 and 2 for the entire measure.

Moreover the series sum_(k>=0) w^k int_(a=p^k) A_s(w) dnu converges normally on a sufficiently small disk, by uniform boundedness of the factors and finiteness of nu. After extracting all layers, (1) therefore implies
```
E_n = (1+Z_* w)^n [A_target(w)-sum_(k>=0) w^k int_(a=p^k) A_s(w) dnu].
```
The bracket is analytic at zero. If nonzero its first nonzero Taylor coefficient would give exponential (not supergeometric) size along w=p^n. Hence it vanishes identically near zero and E_n=0 for all sufficiently large n.

## 5. Consequences and limits

For a fixed source pair with z>0, (2) fixes the integer s uniquely. If no such allowed integer exists the right side has no positive-dilation mass, contradicting the positive limit of the left side. If the integer exists, (1) gives L_(n+t)/L_(n+s0)=sum_(k>=0) c_k p^(kn), c_k>=0, sum c_k<infinity. The ratio has an analytic germ by (3), and its finite-positive-shift product continuation is real analytic along [0,1] because all original factors are positive there (equivalently use the explicit ratio in Agent 28's arbitrary-shift theorem). The identity theorem extends the equality from the accumulating sequence near zero to 0<w<1, and continuity to w=1. Normalization by its value at w=1 proves the claimed positive Stieltjes quotient. Conversely any such quotient has the discrete p-lattice law by the already established analytic atom extraction criterion, and directly gives the mixture at the matched shift.

For operators, a typical summand is D_a B_s D_a, with D_a[i,i]=a^i. Multiplying its (i,j) entry by p^(-(i-j)^2) gives a^(i+j)L_(s+i+j), precisely (1). A positive compactly supported additive moment measure, in the same Gaussian normalization after geometric rescaling, gives E_n=O(C^n q^(-n^2+O(n))) and is therefore covered. The theorem rules out every such norm-convergent positive mixture of same-q source shifts, including positive multiplicative factors that are not assumed discrete. It does not rule out non-Hankel congruences, parameter-dependent subtraction with controlled positivity, fractional size-bias of a representing law, a different q, or direct boundary transversality. Those are genuinely distinct avenues for the unresolved fixed-rho question. No original-solution count changes.

The proof is analytic at all orders; no finite determinant evidence is used.
