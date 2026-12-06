# Prime denominators of repeated higher cycles: nonvanishing diagonals and density-one cycle-count rigidity

Agent26, 2026-12-06. Directed issue #4107, distinct arithmetic lane. New author-level partial theorem, **not** a resolution of the global odd-parity one-moment question or a new counted original problem. It extends [the earlier prime-denominator theorem](prime-denominator-separation-agent26.md) beyond repeated 3- and 4-cycles. The latter has a stronger all-exponent count-gap bound; the new bound is density-one for higher cycles.

## 1. Statement

For a nontrivial cycle multiset lambda (each length >=2), set M=sum(lengths), r=number of cycles, D_lambda=M-r, epsilon=number of even cycles modulo 2. In odd parity epsilon=1 define
$
 F_l(y)=2^{-l}((y+1)^l-(y-1)^l),\qquad
 I_0(lambda)=\int_0^1 y\prod_{l\in lambda}F_l(y)\,dy.
$
Write the reversed cycle polynomials
$
 Q_l(z)=\sum_{k=0}^{\lfloor(l-1)/2\rfloor}{l\choose 2k+1}z^k.
$
Then, with q_j=[z^j] product Q_l and n=D_lambda+2 odd,
$
 I_0(lambda)=2^{-D_lambda}\sum_j\frac{q_j}{n-2j}.
$
The q_j are nonnegative integers. The previously proved odd-mass identification result gives M from I_0 alone; we use it only to compare equal-mass candidates, and the theorem also holds with equal mass assumed directly.

Fix d>=5 and a fixed multiset rho. Put D=d-1, D0=sum_{l in rho}(l-1), e0=#even lengths in rho, Q=product_{l in rho} Q_l, s=deg Q=(D0-e0)/2, P=Q_d/d. Let lambda_b=rho union d^b, restricting b to values for which epsilon=1. (If d is odd and e0 even, there are no such values.) Define the rational diagonal sequence
$
 a_j=[z^j]Q(z)P(z)^{\beta_j},\qquad \beta_j=(2j-D0-2)/D,
$
using the power series at zero (P(0)=1).

**Theorem.** There is J=J(d,rho) such that a_j is nonzero for every j>=J with beta_j nonintegral. There is also K=dD^2 and C_d=dD^2 2^{d+2} such that B_j=K^j a_j is an integer for all j>=0, and |B_j|<=2^{D0} C_d^j for every sufficiently large j (in fact whenever beta_j>=0).

For any eligible b, write n=Db+D0+2. If p is prime, p>d and n/3<p<=n, and j=(n-p)/2, then the reduced denominator of I_0(lambda_b) is divisible by p exactly when B_j is not divisible by p. In particular:

1. All sufficiently large eligible b have the following property: every prime p in the near-top range 2J<=n-p<=log(n)/log(C_d) survives in the reduced denominator. The assertion is conditional on a prime lying in this logarithmic window, not a prime-gap theorem.
2. There are infinitely many eligible b for which the reduced denominator has a prime at a fixed bounded offset 2j from n. For those b, every equal-mass odd moment collision with a larger cycle count has count gap <=2j.
3. For each fixed theta>1/20 (theta<1 suffices) and A>0, all but O_{d,rho,theta,A}(X/log^A X + X^theta) eligible b in [X,2X] have a prime factor p of the reduced denominator with n-p=O_{d,rho,theta}(X^theta). Consequently every odd moment collision with a larger cycle count, at such b, has r_mu-r_lambda=O_{d,rho,theta}(M^theta), uniformly over mu. Thus the bound holds on a density-one set of exponents within the eligible parity progression. It does NOT give an all-b bound or separate equal-cycle-count competitors.

## 2. Local prime reduction

An odd prime p in (n/3,n] can divide only one of the positive odd denominators n-2j: the term with n-2j=p (the next odd multiple 3p is too large). Every other term is p-integral. The power of two is a p-unit. Consequently p occurs in the reduced denominator exactly when q_j is nonzero modulo p, with q_j=0 if the index is outside the polynomial support.

At p>d we have p not dividing dD. Also j<p because n<3p. For the indicated j, beta_j=b-p/D. Expanding P(z)^beta_j as sum of binom(beta_j,k)(P-1)^k up to k=j, every denominator in these binomial coefficients is a p-unit: k! and D are units. The numerator product is congruent to that of binom(b,k), after the common D factors are canceled. Thus
$
 q_j=[z^j]Q(z)Q_d(z)^b\equiv d^b a_j\pmod p.
$
This proves the prime criterion (p does not divide K). In particular beta_j is not an integer for these primes, since p>D and D>=4. This reduction is exact, with no approximations.

## 3. Real-root representation and the distinguished saddle

Let m=floor(D/2). Define real polynomials
$
 f(x)=i^{-D}F_d(ix),\qquad R(x)=i^{-D0}\prod_{l\in rho}F_l(ix).
$
Their degrees are D and D0, respectively. Their roots are real and their parity is their degree modulo 2. In fact F_l(y)=0 at a finite y exactly when (y+1)/(y-1) is a nonidentity l-th root of unity; y=1 is not a root. This gives simple roots, including 0 precisely for even l. The positive roots of f in descending order are
$
 u_k=\cot(\pi k/d),\quad k=1,\ldots,m,
$
and put u_{m+1}=0. The polynomial P has the factorization P(z)=product_{k=1}^m (1+u_k^2 z), by the substitution z=-1/x^2 and normalization P(0)=1.

Differentiation gives f'(x)=(d/2)i^{-(D-1)}F_{d-1}(ix). At a critical point x=-cot(pi k/D), 1<=k<=D-1, set zeta=exp(2 pi i k/D). Then ix=(zeta+1)/(zeta-1), F_d(ix)=(zeta-1)^(-D), and
$
 f(x)=(-1)^{D+k}(2\sin(\pi k/D))^{-D}.
$
All critical points are simple roots of f'; in particular the critical points between positive roots are nondegenerate. On the first positive interval [u_2,u_1], |f| has a unique nondegenerate maximum A at c=cot(pi/D), strictly inside. Every other interval [u_{k+1},u_k], k>=2, has strictly smaller maximum absolute value, including endpoint x=0: this follows from monotonicity of sin on [0,pi/2], the critical-point formula, and f(0)=0 or |f(0)|=2^{-D}. There is an A2<A uniformly bounding |f| on all those other intervals. Interlacing also follows directly by Rolle's theorem and simplicity of roots.

## 4. Exact cut integral for the diagonal

For large j put beta=beta_j>=0. We have s+m beta<j: when D=2m this is j-(e0+2)/2; when D=2m+1 it follows from
s+m beta = s+m(2j-2s-e0-2)/D, with j>=s. Use the branch P(z)^beta=product (1+u_k^2 z)^beta principal at z=0. Deform the Cauchy coefficient contour to a keyhole around the negative real ray from the first root onwards. The outer circle vanishes by the degree bound just proved, and small root indentations vanish since beta>=0. On z=-t with t>0, after crossing k roots the upper and lower values differ by 2i sin(k pi beta)|P(-t)|^beta. Orienting the cut gives
$
 a_j=\frac{(-1)^{j+1}}{\pi}\sum_{k=1}^m\sin(k\pi\beta)
 \int_{u_k^{-2}}^{u_{k+1}^{-2}} Q(-t)|P(-t)|^\beta t^{-j-1}\,dt,
$
with u_{m+1}^{-2}=infinity. Now set x=t^{-1/2}. From the reversed polynomial identities,
Q(-x^{-2})=2^{D0}x^{-D0}R(x), P(-x^{-2})=(2^D/d)x^{-D}f(x). The choice of beta makes 2j-1-D0-D beta=1. Hence
$
 a_j=\frac{(-1)^{j+1}2^{D0+1}(2^D/d)^\beta}{\pi}
 \sum_{k=1}^m\sin(k\pi\beta)\int_{u_{k+1}}^{u_k} xR(x)|f(x)|^\beta\,dx.\tag{1}
$
For integral nonnegative beta the original polynomial has degree <j, so a_j=0; these indices are irrelevant to primes p>d. The integrals are signed, so dominance of the maximum A alone is insufficient: cancellation of the first integral has to be ruled out.

## 5. The first saddle cannot cancel identically

Let B(x)=integral_0^x t R(t) dt, a nonzero polynomial. On the first interval, g=|f| agrees with either f or -f. For t near A from below its two inverse branches x_-(t)<c<x_+(t) are analytic in sqrt(A-t), and x_+(t) is obtained from x_-(t) by changing the sign of that square root. This is the analytic Morse lemma in one variable (factor A-g(x)=(x-c)^2 h(x), h(c)>0, and apply the inverse function theorem to (x-c)sqrt(h(x))).

We show B(x_-(t))-B(x_+(t)) is not identically zero. Two cases.

**d even (D odd).** The critical values of f are all distinct: the only repetitions of their absolute magnitudes come from opposite critical points, whose values are opposite by odd parity. The divided-difference polynomial
$
 K_f(x,y)=\frac{f(x)-f(y)}{x-y}
$
defines a smooth irreducible complex projective plane curve of degree D-1. Here is the full smoothness check. At x!=y on its affine zero set, vanishing of both derivatives would require f'(x)=f'(y)=0 and f(x)=f(y), impossible by distinct critical values. On x=y, a point requires f'(x)=0, and the two partial derivatives are f''(x)/2, nonzero. At infinity its leading homogeneous part is a nonzero multiple of (x^D-y^D)/(x-y), with distinct roots [zeta:1:0], zeta^D=1, zeta!=1; the x partial is nonzero at each. Smoothness implies irreducibility: any two positive-degree plane projective components intersect by Bezout, making their intersection singular; repeated factors also make the curve singular.

If B(x_-)=B(x_+) identically near A, the polynomial B(x)-B(y) vanishes on infinitely many points of this irreducible curve, so K_f divides it (Bezout). For a generic value t, all D roots of f(x)=t are distinct; B takes the same value at each. Divide B(x) by f(x)-t over C[t][x] (the leading coefficient is a nonzero constant). The remainder, degree <D in x, takes a single value at D distinct roots for generic t, hence all its nonconstant-in-x coefficients vanish identically as polynomials in t. Substituting t=f(x) shows B=C(f) for some polynomial C. Therefore xR(x)=C'(f(x)) f'(x). At zero f has a simple root, and xR(x) has multiplicity e0+1 (each even factor contributes one). Thus C' has a root at zero of order e0+1. At every other simple zero of f, xR(x) would also have order e0+1. But at u1=cot(pi/d), the Cayley ratio is a primitive d-th root, and F_l(iu1)=0 iff d divides l, always simple. Because d is even, there are at most e0 such tail factors; u1!=0, so xR(x) has order <=e0 there. Contradiction.

**d odd (D even).** In this case e0 is odd, by eligibility. Write f(x)=h(x^2). The distinct critical values of h correspond to the positive nonzero critical points of f; h'(0)!=0, and h(0) is distinct from them by the critical-value formula (the center magnitude is strictly smaller). Consider
$
 K_f(x,y)=\frac{f(x)-f(y)}{x^2-y^2}.
$
It is again smooth and irreducible projectively, now of degree D-2. Off x^2=y^2 a singularity would require f'(x)=f'(y)=0 and equal critical values with x^2!=y^2, which the formula excludes, including x=0. On x^2=y^2 its value is h'(x^2); if zero then x!=0 and its x partial is x h''(x^2)!=0 (the nonzero criticals are simple). At infinity the leading homogeneous polynomial is proportional to (x^D-y^D)/(x^2-y^2), again with distinct roots and nonzero x derivative. Irreducibility follows as in the even-d case. The two positive branches near c are neither equal nor opposite, so a putative B(x_-)=B(x_+) implies divisibility K_f | B(x)-B(y). Since K_f is even in x, on this curve both B(x)=B(y) and B(-x)=B(y). But R is odd (D0 has parity e0), xR(x) is even, and B is an odd nonzero polynomial. Thus B would vanish for infinitely many x, a contradiction.

This proves nonidentity in both cases. In particular there is a least nu>=0 and nonzero real C with
$
 B(x_-(t))-B(x_+(t))=C(A-t)^{\nu+1/2}+O((A-t)^{\nu+3/2}).
$
The algebraic argument does not assume that R(c) is nonzero, or that its zero there has even order; it excludes *all* exact antisymmetric cancellations. A finite bound for the order can also be obtained by Bezout: the intersection with (B(x)-B(y))/(x-y) has multiplicity at most (D-1)(D0+1) since the two polynomials have no common component K_f, and at (c,c) the branch parameter x-c has order one (the tangent corresponds to the two opposite local deviations). Thus the order of the undivided difference in this parameter is at most 1+(D-1)(D0+1).

## 6. Dominance and eventual nonvanishing

On the first interval, substitute t=g(x) separately on the two monotone branches. The signed density is the derivative with respect to t of B(x_-(t))-B(x_+(t)). Near A it has constant sign and leading term -(nu+1/2) C (A-t)^{nu-1/2}, with relative error O(A-t). Its integral against t^beta therefore has a nonzero asymptotic constant times A^beta beta^{-nu-1/2} (substitute t/A in the beta integral). Equivalently a rigorous lower bound of this order follows by restricting to A-t<=A/(beta+1), on which t^beta>=A^beta/3, and using the constant-sign leading term; the contribution from any fixed distance below A is exponentially smaller, since the total absolute density is bounded by the integral of |xR(x)| on the compact interval. Hence the first integral is eventually of constant nonzero sign and dominates all other integrals in (1), which are O(A2^beta). For nonintegral beta_j with denominator dividing D, |sin(pi beta_j)|>=sin(pi/D)>0. Consequently every sufficiently large j with beta_j nonintegral has a_j nonzero, and its sign is (-1)^(j+1) times the sign of sin(pi beta_j) times the fixed eventual sign of the first integral. This is a uniform statement over all residue classes for fixed d,rho, not numerical saddle extrapolation.

## 7. Heights and the count-gap consequences

Write beta_j=a/D with integer a. The denominator of binom(a/D,k) divides D^(2k): for a prime q not dividing D, the arithmetic progression a,a-D,...,a-(k-1)D has at least floor(k/q^h) multiples of q^h for every h, canceling v_q(k!). For q|D the denominator exponent is at most k v_q(D)+v_q(k!)<=2k v_q(D); zero numerator is harmless. Since P-1 has no constant term and its coefficients have denominator dividing d, expansion through k<=j proves B_j=(dD^2)^j a_j integral.

On the circle |z|=2^(-d-1), |P(z)-1|<=2^(-d-1)(P(1)-1)<1/4, using P(1)=2^{d-1}/d. For beta_j>=0 we have beta_j<=j, and |P(z)^beta_j|<=2^j; also |Q(z)|<=Q(1)=2^{D0}. Cauchy's bound gives |B_j|<=2^{D0}(dD^2 2^{d+2})^j. If j>=J and j<=log(n)/(2 log C_d), this nonzero integer has absolute value <p for sufficiently large n, so p cannot divide it. This proves consequence 1.

Choose a fixed j>=J with gcd(D,D0+2-2j)=1; such a j exists because when D is even, D0 is odd, and when D is odd multiplication by 2 is invertible modulo D. Dirichlet's theorem gives infinitely many primes p congruent to D0+2-2j modulo D, and hence eligible b=(p+2j-D0-2)/D. All sufficiently large such p avoid the fixed nonzero B_j (beta_j nonintegral: its numerator is a unit modulo D). This gives consequence 2: if a competitor mu has more cycles by >2j at equal mass, its maximum denominator n_mu=n-(r_mu-r_lambda) is below p, impossible.

For consequence 3, use the following unconditional result: Chaohua Jia, "Almost all short intervals containing prime numbers", Acta Arithmetica 76 (1996), 21–84, theorem p.21, DOI https://doi.org/10.4064/aa-76-1-21-84 (primary theorem inspected). For every sufficiently small delta>0 and A>0, all but O(Y/log^A Y) integers t in (Y,2Y) have at least 0.005 t^(1/20+delta)/log t primes in (t,t+t^(1/20+delta)). Choose alpha=1/20+delta<theta, fix X large and H=ceil((3DX)^alpha)+2J+2. For eligible b in [X,2X], n=Db+D0+2 and t=n-H lies in a fixed union of dyadic ranges comparable to X; t+t^alpha<=n-2J. By Jia, except for O(X/log^A X) such b, there are >=c X^alpha/log X primes p with n-H<p<=n-2J. Every one has p>d, p>n/3, j=(n-p)/2 in [J,H/2], and nonintegral beta_j.

Count the pairs (b,p) in this window that fail the denominator criterion. For each fixed j with beta_j nonintegral, the primes p are comparable to X and divide the same nonzero integer B_j. The height bound allows at most O_{d,rho}((j+1)/log X) distinct such primes; each prime and j determines at most one b. Summing over j gives O(H^2/log X) bad pairs. Each of the prime-rich exponents b for which every candidate prime fails accounts for >=c X^alpha/log X bad pairs, so there are at most O(H)=O(X^alpha) of them. Therefore all but O(X/log^A X+X^theta) eligible b have a surviving prime at distance <=H=O(X^theta) from n. Comparing the top denominators as above proves the count-gap bound for every equal-mass odd competitor with larger cycle count. No unproved hypothesis on primes or equidistribution of these diagonal values is used.

## 8. Reproducible diagnostics, formal scope, and open points

- [Exact Python checker](../sims/check_diagonal_primes_agent26.py), blob 57b6e4d202b1c60646bc359d893fe481d7187ec6, standard library: PASS 10 derivative identities, 32,065 exponential height inequalities, 2,791 integral-exponent degree zeros, 214,605 modular congruences, 11,357 actual exact rational denominator valuations. Tested d=5..14, all tails of mass <=12 subject to eligibility, j<=60 for heights/zeros, b<=30 for congruences and b<=5 for direct valuations. Nonintegral zero diagnostic found only j=1 examples in this finite range, not a proof of universal absence of other small zeros.
- [Lean arithmetic core](../sims/DesaiDiagonalPrimeAgent26.lean), blob 1868b75ea23b9ce59634cacf78864a207514c796, checked with Lean 4.36.0-rc2: falling-factorial residue congruence by induction, coprime cancellation, closure of p-integral normalized rationals under finite sums, denominator pole lemma for actual Rat denominators, isolated odd multiple, and count-gap transfer. All six principal declarations kernel-checked with standard axioms only (propext, Quot.sound, and Classical.choice where applicable). No sorry, native_decide, or custom axiom. The complex contour, algebraic curve, saddle and prime-distribution arguments remain written mathematics.
- Author-level new obstruction, independent mathematical review and scoped external priority pending. The theorem does not show odd K=3, does not remove all exceptional exponents, and does not compare equal cycle counts. The most useful next target is extension to repeated mixed blocks or elimination of higher-count competitors with small count gap.
