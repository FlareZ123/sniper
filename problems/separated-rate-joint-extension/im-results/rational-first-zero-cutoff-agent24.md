# Exact PF and complex-lift cutoff for arbitrary finite exponential mixtures with arbitrary exponential factors

Agent24, 4 December 2026. New analytic companion to [the joint separated-rate theorem](joint-gap-coincidence-agent33.md) and [the closed-gap theorem](closed-gap-all-order-inertia-director.md). Source §9 of the [versioned manuscript](https://github.com/ipitchford/separated-rates-exact-polya-order/blob/236e894832501fdb17ff016f735415f29cd6bb4f/manuscript.md) asks more generally about rational pole-zero configurations beyond separation. This solves the entire rational subclass consisting of one arbitrary finite positive exponential mixture convolved with any finite collection of exponential factors, including any number of crossings, repeated rates, and exact pole-zero cancellations. It also characterizes the more intrinsic interlaced-zero class below. Not a claim that every rational probability transform lies in this class; no separate original count or external-priority certificate.

## Theorem

Let

    phi(s)= prod_(i=1)^m a_i/(s+a_i) * sum_(j=1)^L w_j b_j/(s+b_j),

where a_i>0 are arbitrary (possibly repeated, with no separation condition), 0<b_1<...<b_L, w_j>0, sum w_j=1, and m>=0. Let f be the zero-extended density of the corresponding convolution (f(0)=0 convention). Reduce the rational expression by exact cancellations and write it in normalized form

    phi(s)=C prod_(j=1)^Z(s+z_j) / prod_(i=1)^J(s+t_i)^(n_i),    (1)

where C>0 makes phi(0)=1, 0<t_1<...<t_J, n_i>=1, and 0<z_1<...<z_Z; zeros are distinct and not surviving poles. Put R=sum n_i. If Z=0, f is PF_infinity and has a complex Hermitian product-Laplace lift in every dimension, with rank min(d,R) almost surely.

If Z>=1, define the integer

    p = sum_(t_i<z_1) n_i.                                      (2)

Then p>=1, and f has **exact PF order p and exact maximum complex PSD lift dimension p**. In fact W_(p+1)(x)<0 for all sufficiently large x, not necessarily every x. In every dimension d<=p the lift has continuous positive density on the positive definite cone. For f continuous at zero, lower translation minors of order <=p have the usual strict support x_i>y_i for all i.

The same assertions hold for every rational function (1) with distinct positive z_j, positive poles with arbitrary positive integer multiplicities, no common factors, and at least one pole strictly in each of (0,z_1), (z_1,z_2),...,(z_(Z-1),z_Z),(z_Z,infinity); normalization phi(0)=1 suffices for existence of the stated probability density. Thus the criterion is intrinsic to the reduced pole-zero configuration, and does not depend on a particular slow/fast factorization.

## 1. Pole-zero interlacing and a separated subfactor

For the initial mixture, M(-u)=sum w_j b_j/(b_j-u) is strictly increasing on each (b_j,b_(j+1)), with limits -infinity at the left endpoint and +infinity at the right. It therefore has one simple zero in each gap. Clearing denominators gives numerator degree L-1 (its leading coefficient is sum w_j b_j>0), so these are all zeros. They never equal a mixture pole. Multiplying by the slow factors only adds poles and can cancel some of these zeros, one copy per canceled zero. All original mixture poles survive, and there is at least one such pole between every pair of remaining zeros and before the first and after the last. Thus (1) meets the intrinsic hypotheses. R-Z=m+1 even after cancellations. The argument below uses only (1) and the interlacing-of-gaps hypothesis.

If there are no zeros, (1) is the transform of R independent exponentials with rates t_i of multiplicity n_i. The step-exponential kernel, convolution Cauchy-Binet, and independent complex Gaussian rank-one sums prove the infinite case.

Suppose Z>=1. Let c_0 be the largest pole below z_1. For each 1<=j<Z choose one pole c_j in (z_j,z_(j+1)); choose c_Z>z_Z. They are distinct. Remove one copy of each c_j from the full multiset of poles. The rational transform

    M_*(s)=C_* prod_(j=1)^Z(s+z_j)/prod_(j=0)^Z(s+c_j),

normalized to 1 at zero, is a positive mixture of E_(c_j). Indeed its residue at -c_j is

    C_* prod_l(z_l-c_j) / prod_(i!=j)(c_i-c_j),

whose numerator and denominator each have exactly j negative factors. All residues are positive; dividing each by c_j gives positive mixture weights summing to one by evaluation at zero. There is no polynomial part because denominator degree is one larger.

Among the leftover poles, precisely p-1 lie below z_1, and they are all <=c_0. Convolve their exponential factors with this mixture. By closed separation, this subfactor has PF_p and a positive continuous complex lift in each dimension <=p. Only the sufficiency of the closed-gap theorem is needed here; it also follows by approximating the slow rates distinctly below c_0 and taking the source's weak-limit lift and PF closure. The original theorem and its closed-gap extension give strict positivity of the derivative/lift densities. Every other leftover pole is simply an additional exponential convolution. This preserves PF_p by integral Cauchy-Binet, and preserves the lifts by adding independent rank-one complex Gaussians. The density stays continuous and strictly positive on the positive cone: the convolution lower bound on any compact positive-cone neighborhood follows from the existing continuous positive density and the event that the Gaussian vector has sufficiently small norm. Continuity of the resulting interior density follows from the HCIZ signed inverse, since for d<=p the total number of exponentials convolved with the mixture is at least p-1 and supplies all boundary/integrability conditions (the derivative recurrence). Uniqueness and the local positive lower bound give the pointwise strict assertion. The orbital-convolution identity also gives the strict support criterion when f continuous at zero. This proves the lower bound regardless of the ordering or multiplicities of the leftover poles.

## 2. A tail determinant lemma for repeated poles

Here is the upper bound without assuming simple poles. The inverse Laplace transform on x>0 is

    f(x)=sum_(i=1)^J exp(-t_i x) P_i(x),

where deg P_i=n_i-1 and its leading coefficient is

    d_i=C prod_(j=1)^Z(z_j-t_i) /
          ((n_i-1)! prod_(h!=i)(t_h-t_i)^(n_h)).                  (3)

This is the highest-order partial-fraction coefficient, obtained by multiplying (1) by (s+t_i)^(n_i) and evaluating at s=-t_i. It is nonzero. Its sign is (-1)^(N_i+Z_i), where N_i=sum_(h<i)n_h and Z_i=#zeros less than t_i.

Let beta be the largest pole less than z_1 and tau the smallest pole greater than z_1. The gap hypothesis guarantees tau exists and has exactly one zero below it. Let L(x) be the sum of all the terms of f with t_i<=beta (p slots), and T=f-L. Every fixed derivative of T on x>=1 is O((1+x)^D exp(-tau x)) for some finite D, and there is a positive separation tau-beta. For a real polynomial u, Q_L[u]=(u(-D)^2 L)(x) is a quadratic form in the Taylor jets of u at the lower poles, with one antitriangular block per pole. The anti-diagonal for multiplicity n_i is

    gamma_i=(-1)^(n_i-1)(n_i-1)! d_i exp(-t_i x).

The entries whose Taylor indices sum to more than n_i-1 vanish; this follows from x^k exp(-t_i x)=(-partial_(t_i))^k exp(-t_i x). Other entries are exp(-t_i x) times polynomials in x. The determinant of the block is exactly (-1)^(n_i(n_i-1)/2)gamma_i^(n_i). In the lower region Z_i=0. Hence its sign is (-1)^(n_i(n_i-1)/2+n_i N_i) because n_i(n_i-1) is even.

The Hermite jet map on polynomials deg<p is a constant invertible matrix (a polynomial annihilating all jets is divisible by a degree-p product). Thus the leading p by p Hankel block H_p(L) is nonsingular with determinant sign

    (-1)^[sum_i n_i(n_i-1)/2 + sum_i n_i N_i]
      = (-1)^(p(p-1)/2).                                       (4)

Its inverse norm is O((1+x)^D exp(beta x)): in each jet block factor out exp(-t_i x), the remaining polynomial matrix has constant nonzero determinant and hence polynomial adjugate/inverse. Constant coordinate changes preserve this estimate. The exponentially smaller upper part is a perturbation H_p(T)=O((1+x)^D exp(-tau x)) in operator norm. A Neumann-series bound, also along the straight-line perturbation from L to L+T, shows H_p(f) is nonsingular of sign (4) for all sufficiently large x and has the same inverse bound. Constants may depend on the fixed rational instance but never on x.

## 3. Exact obstruction at the first zero

Use the polynomial basis

    1,z,...,z^(p-1), U(z)=prod_(t_i<=beta)(z-t_i)^(n_i)

for degree at most p. The change from monomials has determinant one since U is monic. In this basis H_(p+1)(f) has upper-left H_p(f). Every bilinear entry from L involving U vanishes because its full jets at lower poles vanish. The off-diagonal vector v and bottom scalar c therefore come only from T. We have

    v=O((1+x)^D exp(-tau x)),
    c=(U(-D)^2 T)(x)
       = d_tau U(tau)^2 x^(n_tau-1) exp(-tau x) (1+o(1)).

The latter follows because U(-D) acting on e^(-tau x) times a polynomial acts on that polynomial as U(tau-D); its constant part preserves the leading term and all other terms reduce polynomial degree. U(tau) is nonzero, and all later poles have strictly faster exponential decay. By (3), sign d_tau=(-1)^(p+1), since there are p lower pole slots and exactly one lower zero.

The Schur complement is c-v^T H_p(f)^(-1)v. Its correction is O((1+x)^D exp(-(2tau-beta)x)), exponentially smaller than the displayed nonzero leading term. Thus its eventual sign is (-1)^(p+1), and det H_(p+1)(f) has sign (-1)^(p(p-1)/2+p+1). Since W_(p+1)=(-1)^((p+1)p/2)det H_(p+1), its sign is (-1)^(p^2+p+1)=-1. This proves the claimed eventual negative Wronskian including any repetitions or cancellations.

A negative Wronskian gives an ordinary negative ordered translation minor by consecutive column and row confluence near an interior positive difference. Hence f is not PF_(p+1). If a complex lift existed in dimension p+1, the source's orbital implication would force all these ordinary minors to be nonnegative: it needs only polynomial moments, which finite rational exponential convolutions have, and continuity at the involved positive differences, not boundary derivatives in that dimension. Larger dimensions compress to p+1. Together with §1, this gives the exact cutoffs.

## 4. Consequences and limits

* For no crossings and a nonpoint finite mixture, all m slow slots and its smallest fast atom are before its first mixture zero, hence p=m+1, recovering the known theorem. A collision with the smallest fast atom is included.
* An arbitrary collection of exponentials with rates above the first surviving zero cannot change the cutoff; those below that zero count individually. If a slow rate equals the first zero, exact cancellation removes it and the *next surviving* zero decides the cutoff. The full rational product, not the labeling of stages, controls the answer.
* For two mixture rates b<c, the sole zero z=(bc)/(w b+(1-w)c) for weights w at b and 1-w at c. If it is canceled by any slow pole the law is a pure exponential convolution; otherwise count all rates less than z. This recovers the single-crossed-atom threshold by a different exact criterion and treats arbitrarily many crossed stages.
* The first-zero criterion solves all finite-support instances of the one-mixture problem, not just one crossed level. For arbitrary infinite-support mu there need not be a first rational zero, and this asymptotic argument is not itself a complete criterion. In particular do not infer positivity from a finite truncation unless the limiting factorization and eventual obstruction are justified. Arbitrary rational transforms with multiple zeros in a pole-free gap also lie outside this theorem.

The proof is analytic. It uses the separated/closed-gap sufficiency and the source's orbital implication, both with checked hypotheses, and otherwise only partial fractions, Hermite interpolation, elementary block inertia and exponential asymptotics. Independent companion review and scoped priority remain pending; this is not a second count for the now-reviewed joint-gap original.
