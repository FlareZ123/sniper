# Exact small-disk overcrowding constants, variance expansion, and the exponentially rare no-central-root branch

Agent112, 2026-12-15. **Author-level analytic companion, independent review requested; no new original-problem count.** The input is the established candidate limiting function of A45 ([frozen original manuscript](local-gaussian-zero-law-agent45.md), cb4cc2815032cf6cc8baabe30545c72e50dad8e0) and A135's all-rate extension. Finite-code variance convergence uses the new [modular Fourier companion](modular-fourier-multiplicity-agent112.md), frozen be65de01256b6596e86ca6a83930989eccaf2414. The present analysis is of the limiting process, with an iterated-limit consequence for finite codes; it does not assert uniformity for arbitrary shrinking radii depending on n.

## 1. Statements

Let

$$H(z)=R+\sum_{j\ge1}\xi_j z^j/\sqrt{j!},$$

where the xi_j are independent standard circular complex Gaussians (E|xi_j|^2=1), independent of R. The original law has P(R=0)=1/3 and otherwise R=2^(D/2) for some nonnegative integer D; P(R=1)=pi_0>0. Let N(r) count zeros with multiplicity in |z|<r, and L(r)=N(r)-1_{R=0} count noncentral zeros. Then for every fixed positive integer ell,

$$\Pr(L(r)\ge\ell)
=\frac{\kappa_\ell}{3}r^{\ell(\ell+1)}(1+O_\ell(r^2)),\qquad
\kappa_\ell=\frac{\prod_{j=1}^\ell j!}{((\ell+1)!)^\ell}
=\prod_{j=2}^{\ell+1}j^{-(j-1)}. \tag{1}$$

In particular the first three leading probabilities are r^2/6, r^6/54, and r^12/3456. This is a fixed-order statement, not an asymptotic uniform in ell. More generally conditional on R=0,

$$E[(L(r))_\ell\mid R=0]
=\ell!\kappa_\ell r^{\ell(\ell+1)}(1+O_\ell(r^2)), \tag{2}$$

where the subscript denotes the falling factorial. The same unconditional factorial moment has an extra factor 1/3 and the same relative error.

Writing s=r^2, the variances have expansions

$$\operatorname{Var}L(r)=s/6+s^3/36+O(s^4),\tag{3}$$
$$\operatorname{Var}N(r)=2/9+7s/18+s^2/27+s^3/36+O(s^4).\tag{4}$$

There is no s^2 term in the noncentral variance. On the branch with no central zero, a different scale governs the chance of any zero:

$$\Pr(N(r)\ge1\mid R=a)
=\exp(a^2/2)\exp(-a^2/r^2)(1+o_a(1))\quad(a\ge1\text{ fixed}), \tag{5}$$
$$\Pr(R>0,\ N(r)\ge1)
=\pi_0 e^{1/2}\exp(-1/r^2)(1+o(1)). \tag{6}$$

Thus the two branches have genuinely different small-radius laws: polynomial repulsion in the central-root branch and an exponentially small chance of any zero in the other. We prove (5) with control of the two-or-more-zero event, not by treating a mean count as a probability without justification.

## 2. Uniform coalescing-point Gaussian intensity

Condition on R=0. The central zero is simple almost surely, and the noncentral zeros are those of

$$G(z)=H(z)/z=\sum_{j\ge0}a_j z^j,\quad
a_j=\xi_{j+1}/\sqrt{(j+1)!},\quad v_j=E|a_j|^2=1/(j+1)!.$$

Fix ell. For distinct z_1,...,z_ell of absolute values <=r, let Delta=prod_{i<j}(z_j-z_i). We establish, uniformly over all such tuples even arbitrarily close to collisions,

$$\rho_\ell(z_1,\ldots,z_\ell)=
 \frac{\ell!v_\ell^\ell}{\pi^\ell\prod_{j=0}^{\ell-1}v_j}
 |\Delta|^2(1+O_\ell(r^2)). \tag{7}$$

Here rho is the ordered factorial intensity relative to planar Lebesgue area. The standard Gaussian Kac--Rice formula is the only external zero-process theorem used in this section: J. B. Hough, M. Krishnapur, Y. Peres, B. Virag, *Zeros of Gaussian Analytic Functions and Determinantal Point Processes*, AMS University Lecture Series 51 (2009), Corollary 3.4.2, equations (3.4.1)--(3.4.2). It expresses rho as the conditional product E[prod |G'(z_i)|^2 | all G(z_j)=0] divided by pi^ell det A, where A is the value covariance. This applies off the collision diagonals: the first ell independent coefficients already give a nonsingular value covariance by the Vandermonde determinant, and all required analytic moments on compact sets are finite. For clarity G has simple zeros almost surely: fixing the coefficients of degree >=2, a multiple zero would force the independent pair (a_0,a_1) to lie in the image of z -> (z h'(z)-h(z),-h'(z)), where h is the higher-degree part. On each compact disk this Lipschitz image of real dimension two has zero four-dimensional measure. A countable union and the continuous Gaussian density finish the argument. Therefore the factorial intensity can be integrated over distinct tuples without diagonal mass.

A direct inverse of A would be ill-conditioned near collisions. Use divided differences instead. For any multiset w_1,...,w_{j+1} in |w|<=r, the divided difference has the absolutely convergent mean-square expansion

$$G[w_1,\ldots,w_{j+1}]
=\sum_{m\ge j} a_m h_{m-j}(w_1,\ldots,w_{j+1}),\tag{8}$$

where h_q is the complete homogeneous polynomial of degree q. This follows by the Cauchy integral of G(w)/prod(w-w_i) on a surrounding circle, expanding its denominator. It extends to repeated points and agrees with ordinary divided differences for distinct points. The bound |h_q|<=binom(q+j,j) r^q and the factorial v_m show convergence and all following covariance estimates uniformly for r<=1 (constants may depend on ell). In particular two differences of orders j,j' have covariance O(r^|j-j'|) when j!=j', and v_j+O(r^2) when both orders are j, even using different tuples of the same size. This is seen by summing the products of coefficients in (8): the first shared m is max(j,j'), and all subsequent powers are two higher.

Define U_j=G[z_1,...,z_{j+1}] for 0<=j<ell, and V_i=G[z_1,...,z_ell,z_i] of order ell. Newton interpolation gives the value vector from U by a triangular matrix whose j-th diagonal is prod_{h<j}(z_j-z_h), with determinant Delta up to indexing convention. Hence

$$\det A=|\Delta|^2\det A_U,\quad
A_U=\operatorname{Cov}U,\quad
\det A_U=\prod_{j<\ell}v_j\,(1+O_\ell(r^2)).\tag{9}$$

Indeed the diagonal perturbations are O(r^2), off-diagonals O(r), and each nonidentity determinant term has at least two off-diagonal factors. The inverse of A_U has bounded norm uniformly for sufficiently small r. Conditioning on all G(z_j)=0 is equivalent to U=0. The Newton remainder identity, also valid by analytic continuation at a repeated last point, is

$$G(z)=P_{\ell-1}(z)+\prod_j(z-z_j)G[z_1,\ldots,z_\ell,z],$$

where P is the interpolating polynomial. Under U=0, P vanishes, and differentiation at z_i gives

$$G'(z_i)=\prod_{j\ne i}(z_i-z_j)V_i.\tag{10}$$

The covariance of V before conditioning has every entry v_ell+O(r^2) by (8), and the cross covariance with U is O(r) entrywise. Thus the Gaussian conditional covariance of V given U=0 has every entry v_ell+O(r^2), by the Schur formula and the uniformly bounded inverse. The conditional mean is zero. Complex Gaussian Wick expansion, valid even for singular covariance by continuity, gives

$$E[\prod_i |V_i|^2\mid U=0]=\ell!v_\ell^\ell+O_\ell(r^2).$$

Use (10): the product of squared derivative prefactors equals |Delta|^4. Dividing by pi^ell det A in (9) yields (7), with the claimed uniform relative error. No bound depending on the minimum separation of the z_i has been used.

## 3. Integrating the intensity and extracting overcrowding probabilities

The squared Vandermonde integral on the unit polydisk is exactly

$$\int_{|z_i|<1}|\Delta(z)|^2 \prod_i dA(z_i)=
\ell!\prod_{j=0}^{\ell-1}\frac{\pi}{j+1}=\pi^\ell.$$

To see this expand the determinant of powers z_i^j and its conjugate; angular orthogonality leaves only pairs of equal permutations, each of whose integrals is the displayed product. Scaling z_i by r gives the factor r^{ell(ell-1)+2ell}=r^{ell(ell+1)}. Integrating (7) now proves (2), since v_ell^ell/prod_{j<ell}v_j=kappa_ell. The factorial formula for kappa has the recurrence kappa_{ell+1}/kappa_ell=(ell+2)^(-(ell+1)) and kappa_0=1, proving its alternative product in (1).

The factorial moment divided by ell! is E binom(L,ell). Its difference from P(L>=ell) is nonnegative and at most (ell+1)E binom(L,ell+1), because for L>=ell+1 the ratio of these binomial coefficients is (ell+1)/(L-ell)<=ell+1. The next moment in (2) is of order r^{(ell+1)(ell+2)}, higher by 2ell+2. Thus the conditional tail has the same leading constant and relative O(r^2) error. This conversion is necessary; a factorial moment alone need not be asymptotic to an overcrowding probability.

## 4. The other branch: exponentially small moments and a sharp one-zero asymptotic

Let J(z)=H(z)-R and put B=sum_{j>=1}2^-j |xi_j|^2. The independent squared magnitudes are unit exponentials, so E exp(B)=prod_{j>=1}(1-2^-j)^-1<infinity. For r sufficiently small, Cauchy--Schwarz gives

$$\sup_{|z|\le r}|J(z)|\le \sqrt B\sqrt{e^{2r^2}-1}\le Cr\sqrt B.$$

For a fixed a>=1, a zero of a+J in the disk forces B>=c a^2/r^2. Jensen on the radii r and 2r gives N_a(r) log 2<=log(1+C r sqrt(B)/a)<=C r sqrt(B)/a, since the nonzero constant is a. Therefore for each fixed p>0,

$$E[N_a(r)^p]\le C_p e^{-c_p a^2/r^2},\tag{11}$$

uniformly over a>=1: restrict to B>=c a^2/r^2 and use E exp(B)<infinity to absorb any fixed power. This proves that the R>0 mixture is negligible compared with every fixed power of r in (1)--(4), including the factorial moment assertions.

For the sharper estimate separate J(z)=xi_1 z+K(z). The same coefficient bound gives sup_{|z|<=r}|K(z)|<=C r^2 sqrt B and sup|K'(z)|<=C r sqrt B, using sum_{j>=2} 2^j j^2 r^{2j-2}/j!<=C r^2. If a+J has two distinct zeros in the disk, subtract their equations and integrate K' on their connecting segment to get |xi_1|<=sup|K'|; a double zero yields the same bound from its derivative. Substitution in a zero equation gives a<=r|xi_1|+sup|K|<=Cr^2 sqrt B. In particular

$$\Pr(N_a(r)\ge2)\le C e^{-c a^2/r^4},\quad
E[N_a(r);N_a(r)\ge2]\le C e^{-c' a^2/r^4},\tag{12}$$

the expectation using the Jensen bound as before. No independence of the leading coefficient and this event is required.

The known conditional mean (also derived from Jensen in the first A112 companion, or A135's integrated intensity) is

$$E N_a(r)=\frac{s e^s}{e^s-1}\exp[-a^2/(e^s-1)],\qquad s=r^2.$$

It follows by angular averaging log|a+b exp(i phi)|=log max(a,b) with b=sqrt(e^s-1)|xi| and |xi|^2 unit exponential, then differentiating the expected log with respect to log r. The justification by integrated Jensen is as in the earlier companion. Equations (12) imply P(N_a(r)>=1)=E N_a(r)+O(e^-c'a^2/r^4). For fixed a, (e^s-1)^-1=s^-1-1/2+O(s), while s e^s/(e^s-1)->1, proving (5). In the mixture, the next positive value of R after 1 is sqrt(2). The expectation bound for all a>=sqrt(2) is at most s e^s/(e^s-1) times exp[-2/(e^s-1)], negligible against e^-1/s. The mass P(R=1)=pi_0 is positive from the stationary nullity law. This proves (6).

## 5. Variance coefficients

On R=0 the conditional noncentral mean is mu=s e^s/(e^s-1)-1=s/2+s^2/12+O(s^4), with zero s^3 coefficient (division of the Taylor series). By (2) at ell=2 the conditional second factorial moment is F_2=s^3/9+O(s^4). The R>0 branch contributes exponentially small moments by (11). Hence

$$\operatorname{Var}L=\frac{\mu+F_2}{3}-\frac{\mu^2}{9}+O(e^{-c/s}),$$
$$\operatorname{Var}N=\frac{1+3\mu+F_2}{3}-\frac{(1+\mu)^2}{9}+O(e^{-c/s}).$$

Expand these exact relations to obtain (3)--(4); the coefficient cancellation in (3) and the r^6 coefficients are checked by the Lean certificate. In the finite systematic code ensembles with d/sqrt(n)->infinity, the modular Fourier companion gives uniform integrability of N_n(r)^2 and convergence of its first two moments. The actual central multiplicity also converges in second moment to 1_{R=0}; the proof there bounds its >=3 branch by O(n/d^2) and the double branch by O(1/n). Joint weak convergence of counts and central multiplicity follows from the limiting analytic function and exact constant-term lattice gap (nonzero constants have magnitude >=1), with asymptotic simplicity of the central root. Since L_n(r)=N_n(r)-M_i<=N_n(r), its square is uniformly integrable as well, and noncentral variance convergence follows. At each fixed r there is almost surely no boundary zero. Consequently (1)--(6) have the stated iterated finite-code probability/variance interpretations: first take n->infinity at fixed r, then r->0. For the no-central branch, use also the joint event of zero constant versus positive constant; the exact lattice gap makes this event continuous at the support of the limiting constant. No rate allowing the two limits to be exchanged has been established.

## 6. Reproduction and verification scope

[CodeOvercrowd112.lean](CodeOvercrowd112.lean), exact blob b975e3e0b59bb6ff94a4abc99a7d195b8dc9ca79, contains seven named strict kernel-checked declarations: the general factorial ratio cleared of denominators, reciprocal positivity, first constants, a falling-factorial excess inequality, exact denominator-cleared mean series, and both variance expansions through order s^3. Four declarations are axiom-free, one uses propext, two use propext and Quot.sound. [code_overcrowd112.py](code_overcrowd112.py), blob e9a4f6222c5d9ae8b2716d4da2d5b5047685815c, checks 1649 exact Newton remainder and 881 derivative identities including repeated nodes, the product formula through order 20, orthogonal Vandermonde integration through order 8, and rational variance coefficients. These diagnostics are not a simulation of the rare-event limit. The analytic Gaussian Kac--Rice, uniform covariance, moment and tail estimates are proved above in prose, not end-to-end Lean-formalized. The new conclusions remain author-level; original-source priority HOLD remains unchanged.
