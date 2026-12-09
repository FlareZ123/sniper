# Sharp dilation separation for singular Gaussian-growth Hamburger kernels

Agent 27, directed #1169, 2026-12-02. New analytic companion to Agent 7's [Stieltjes boundary-kernel theorem](boundary-kernel-lattice-agent7.md). This extends the strict shift propagation to Hamburger-positive individual shifts (no assumption of an existing Stieltjes representation), gives the sharp exceptional dilation set, and supplies a second, radial descent valid for both signs of rho. Independent review/priority pending; general connectedness and original coefficientwise problem remain open.

## 1. General theorem

Let q>1, p=1/q, m_n=q^(n(n-1)) L_n, with L_n real and L_n→lambda>0. For nonnegative integer tau let

    B_tau[i,j]=p^((i-j)^2) L_(tau+i+j),
    w_(tau,i)=q^((2i+tau)(2i+tau-1)/2),
    F_tau={f(x)=sum f_i x^i : sum w_(tau,i)^2 |f_i|^2<infinity}.

Thus B_tau is the normalized Hankel at shift tau. Suppose B_tau>=0 in the Hamburger sense; no assumption on B_(tau+1). Write D_a=diag(a^i), 0<a<1.

**(A) Rate-free separation.** For p^4<a<1 and alpha,beta>0, the bounded operator alpha B_tau+beta D_a B_tau D_a is strictly coercive. Only L_n→lambda is needed.

**(B) Exact exceptional set under geometric convergence.** If additionally |L_n-lambda|=O((n+1)p^n), the same conclusion holds for every a in (0,1) except a=p^(4k), k a positive integer. Every exceptional dilation is attained by an explicit Gaussian-growth Stieltjes sequence with this error bound, for which the displayed sum has a nonzero kernel. The exception set is therefore sharp for this class.

**(C) Hamburger support classification.** If B_tau is singular under the stronger error bound, its shifted Hamburger moment problem has a unique representing measure with discrete real support, only finitely many negative atoms, and unbounded positive support. Let S be the largest singular shift among tau,tau+2,tau+4,... . The positive support, apart from a finite initial segment and indexed by modulus among all nonzero support points, is

    x_n=q^(4n+2S+1+ell) (1+O(p^(eta n))),
    ell in {1,3}, 0<eta<1/2.

Here the index starts at n=0 for the smallest-modulus nonzero support point, and the formula is for all sufficiently large n. The possible second phase ell=3 reflects that only even shift increments are assumed positive; it is not present at the last singular shift of a fully Stieltjes sequence. If B_(tau+1)>=0 as well then the unique Hamburger measure is nonnegative-supported.

## 2. Elementary kernel and division facts

Let G[i,j]=p^((i-j)^2). By the Jacobi product factorization, G=C T* T, C=(p^2;p^2)_infinity and T lower triangular convolution by coefficients of

    T(zeta)=prod_(j>=0)(1+p^(2j+1) zeta).

Both T and its inverse are bounded, since the factors have absolutely summable deviations and invertible inverses on the unit disk. Thus G is coercive. Each B_sigma=lambda G+E_sigma with compact E_sigma, by uniform convergence of L_n and the summable Gaussian diagonals. Also B_sigma>=c I for every sufficiently large sigma, since ||E_sigma||<=||G||_rows sup_(n>=sigma)|L_n-lambda|→0.

By Hamburger existence, B_tau>=0 supplies a positive finite measure mu on R with moments m_(tau+n). Its mass is positive since the even moments are eventually strictly positive and grow superexponentially. For any f in F_tau its power series is entire with

    log max_(|x|<=R)|f(x)| <= (log R)^2/(8 log q)+O_f,tau(1+log R).

Indeed use Cauchy-Schwarz with the coefficient weight q^(2i²+(2tau-1)i+tau(tau-1)/2), and complete the square in the resulting Gaussian sum. The partial sums converge in L²(mu), because their normalized coefficient vectors converge in l² and B_tau is bounded; pointwise convergence and an almost-everywhere convergent subsequence identify the limit. The same holds for any even higher shift using x^(2j)dmu. In particular a kernel function vanishes on the whole support, by continuity.

If f(a0)=0 (a0 complex), then g=f/(x-a0) belongs to F_(sigma+2) when f belongs to F_sigma. In fact

    g_i=sum_(l>=0) a0^l f_(i+1+l),
    w_(sigma+2,i)=w_(sigma,i+1),
    w_(sigma,i+1)/w_(sigma,i+1+l)<=p^(2l²).

The coefficient identity follows by telescoping the product relation and entire convergence; the norm bound follows from the triangle inequality for shifted l² vectors with summable multipliers |a0|^l p^(2l²).

If f is a nonzero B_tau kernel function, the support is a discrete set (zeros of a nonzero entire function), unbounded in modulus by the even-moment growth. Moreover f has only finitely many distinct zeros outside this support: otherwise divide by arbitrarily many such factors, obtaining a nonzero kernel function of an arbitrarily high even shift, contradicting eventual coercivity. This argument needs no support asymptotics.

## 3. Rate-free separation and sharp density scale

If the sum in (A) has a kernel vector u, positivity of both summands implies that f and f(ax) are kernel functions. Thus for every x in supp(mu), ax is a zero of f. Since only finitely many zeros of f are outside supp(mu), ax belongs to supp(mu) for all sufficiently large |x| in that support.

Choose R0 large enough for this implication to hold when |x|>R0 and for aR0>0. For any large support point x, repeatedly multiply by a until its modulus is in (aR0,R0]. Every point in this finite chain remains in the support. The anchor set in this compact annulus is finite by discreteness. Unboundedness implies that some nonzero anchor b has chains of unbounded length, hence a^(-j)b is in supp(mu) for every j>=0. Jensen's formula applied to f (after removing a possible zero at zero) yields

    log max_(|x|=R)|f(x)| >= (log R)^2/[2 log(1/a)] + O(log R).

This is just the sum of log(R/|b|a^(-j)) over the chain points of modulus below R. It contradicts the preceding Gaussian upper bound when log(1/a)<4 log q. Therefore the sum has trivial kernel. Since D_a is compact, the sum is alpha lambda G plus compact, and positive with trivial kernel means coercive. This proves (A).

## 4. Two possible Hamburger lattice phases

Assume the stronger geometric error. If B_tau is singular, let S be the largest singular even increment; it exists by eventual coercivity. Let mu_S=x^(S-tau)mu, a positive measure, and take a nonzero kernel f at S. Division by x, by a factor at a nonsupport zero, or by one copy of a repeated support zero, would preserve vanishing on the required support of x²mu_S and put a nonzero function in F_(S+2). Thus f(0)!=0, all its zeros are precisely the support of mu_S, all are simple, and the support does not contain zero. The order-zero Hadamard product theorem now makes the normalized kernel F(0)=1 unique. Nonzero support of mu is the same as support of mu_S.

The following pole argument is the modification of Agent 7's Stieltjes proof needed when only one parity of shifts is positive. Write u_i=w_(S,i) f_i, U(zeta)=sum u_i zeta^i. For every beta>=0, if |u_j|<=A p^(beta j), direct substitution j=i+k gives

    (E_S u)_i=O((i+1)p^((2+beta)i)).

Indeed p^(k²+(1+beta)k)(1+|k|) is summable bilaterally, using the assumed error. The same decay holds after applying T^{-*}, whose upper convolution accesses only i+k, k>=0 and has absolutely summable coefficients. The kernel equation is

    T u=-(lambda C)^(-1) T^{-*} E_S u.

Starting at beta=0, its right generating function is analytic for |zeta|<p^(-2), so U is meromorphic there with at most a simple pole at -p^(-1). If that pole is nonzero, subtract its principal part and use Cauchy estimates on a circle of radius p^(-2+epsilon); then u_i=c(-p)^i+O(p^((2-epsilon)i)) with c!=0.

If it cancels, u_i=O(p^(3i/2)). Repeat: U is meromorphic on |zeta|<p^(-7/2), the first pole is canceled and the only possible new pole is -p^(-3). If nonzero, u_i=c(-p^3)^i+O(p^((7/2-epsilon)i)) with c!=0. If it also cancels, use beta=13/4 in the same argument (available by Cauchy estimates). U then extends meromorphically to |zeta|<p^(-21/4), with at most the new simple pole -p^(-5); irrespective of its residue, u_i=O(p^(9i/2)) by a circle of radius p^(-9/2). But w_(S+2,i)/w_(S,i)=q^(4i+2S+1), so f belongs to F_(S+2) and is a nonzero kernel there, impossible. Consequently one of the first two residues is nonzero.

In either case, with ell=1 or 3,

    f_i=A (-1)^i p^(2i²+(2S-1+ell)i) (1+O(p^(eta i))),
    A!=0, 0<eta<1/2.

For large n, substitute x=q^(4n+2S+1+ell)y and divide the series by its nonzero n-th term without y^n, then by y^n. The rescaled Laurent functions converge, uniformly on fixed compact annuli, with error O(p^(eta n)), to

    Theta(y)=sum_(k in Z)(-1)^k p^(2k²-2k)y^k
            =(p^4;p^4)_infinity (y;p^4)_infinity (p^4/y;p^4)_infinity.

The estimate follows by Gaussian domination after i=n+k, including the missing k<-n terms. The annulus p²<|y|<p^(-2) contains exactly one simple zero of Theta at 1. Its winding numbers at the two boundary circles are respectively 0 and 1 (the only factor of nonzero winding on the outer circle is 1-y). Uniform convergence and Rouche imply one simple zero y=1+O(p^(eta n)) in the annulus and exactly n and n+1 zeros of f inside the corresponding original inner and outer circles. Consecutive annuli abut. The actual zeros are real by the support theorem; hence all sufficiently late ones are positive and have precisely the stated phase and modulus index. There are finitely many negative zeros and none outside the support.

Uniqueness: for each nonzero support atom b the entire cardinal numerator g_b=F/(x-b) belongs to F_(S+2). Its norm against x^(S+2-tau)dmu equals b^(S+2-tau) mu({b}) |F'(b)|², which determines the mass from B_(S+2) and F. Every representing measure gives the same canonical support, because a kernel is determined by the moments and the same division argument excludes extra zeros; the possible atom at zero is fixed by total mass. This establishes uniqueness and (C). If both B_tau and B_(tau+1) are positive, Stieltjes existence gives a positive-supported representation, so uniqueness excludes negative atoms. Conversely at such a singular Hamburger point any negative atom yields an explicit negative quadratic of B_(tau+1): use g_b (in F_(tau+1)), whose energy against x dmu is b mu({b}) |F'(b)|²<0.

## 5. All nonexceptional dilations and sharpness

For a fixed 0<a<1 not equal to any p^(4k), the support phase in Section 4 shows that ax_n is not a support point for every sufficiently large n. Indeed log_q(x_n/x_m)=4(n-m)+o(1) when both indices tend to infinity, and the distance from log_q(1/a) to 4Z is strictly positive. Bounded earlier support cannot contain ax_n. A common kernel function f for f(x),f(ax) would therefore have infinitely many extraneous zeros, contrary to Section 2. This proves (B) including a<=p^4 away from the exceptional powers.

For sharpness take a=p^(4k), k>=1, c=4k+2, and the positive measure on {q^(4j+c):j>=0} with mass p^((4j+c+1)^2/4) at its j-th point. Its normalized moments satisfy

    L_n=sum_(j>=0) p^((4j+c+1-2n)^2/4).

The full bilateral Gaussian sum is the same positive constant lambda for every integer n: the offset is odd and the two odd residues modulo 4 are negatives of each other. The omitted negative-index tail is O(p^(c' n²)) for some c'>0, in particular O((n+1)p^n). The mass is finite and all moments finite.

The entire product F(x)=prod_(j>=0)(1-p^(4j+c)x) has coefficients (-1)^i p^(2i²+4ki)/(p^4;p^4)_i by the elementary q-binomial recurrence. Set

    f(x)=F(x) prod_(l=1)^k (1-p^(c-4l)x).

Each fixed polynomial term of degree d<=k multiplying F has normalized F_0 coefficients bounded by a constant times p^((4k-4d+1)i), so f belongs to F_0. Its zeros include all original support and the k immediate predecessors. Thus both f(x) and f(a x) vanish on the support. The normalized B_0 and every positive combination B_0+beta D_a B_0 D_a are singular, proving sharpness. Here c is the lattice offset, not a decay constant.

## 6. q-SGS: exact radial mixture, including negative rho

Return to q-SGS h_n=q^(n(n-1)) L_n, n>=1,

    L_n(rho,z)=prod_(j=1..n-1)(1+rho p^j+z p^n), rho>-1,z>=0,
    L_0=1/K, 0<K<=1+rho.

For m>=1, n>=m+1, deleting the m factors with the smallest indices gives the exact identity

    L_n(rho,z)=prod_(j=1)^m(1+rho p^j+z p^n)
                 L_(n-m)(p^m rho,p^m z).

Define c_(m,k) by prod_(j=1)^m(1+rho p^j+X)=sum_(k=0)^m c_(m,k)X^k. All c_(m,k)>0 throughout the physical rho range, regardless of the sign of rho. For sigma>=m+1,

    B_sigma(rho,z)=sum_(k=0)^m c_(m,k)(z p^sigma)^k
           D_p^k B_(sigma-m)(p^m rho,p^m z) D_p^k.       (1)

When z>0, if the single predecessor shifted Hamburger operator on the right is PSD, then the successor is strictly coercive: its k=0,1 terms suffice by (A). At z=0 a coercive predecessor suffices. The exact negative-index bound without positivity assumptions is

    n_-(B_sigma(rho,z)) <= (m+1) n_-(B_(sigma-m)(p^m rho,p^m z)).

To see this take a nonnegative subspace of codimension n_- for the predecessor (finite because of the positive essential spectrum), and intersect the inverse images under D_p^k for all k. Codimension is at most the sum, and (1) is nonnegative there. This is a linear, not exponential, shift-iteration bound.

The opposite-end descent from Agent 7 also upgrades: whenever rho+zp>0 and sigma>=2, the identity

    B_sigma(rho,z)=B_(sigma-1)(rho,pz)
       +(rho+zp) p^(sigma-1) D_p B_(sigma-1)(rho,pz) D_p

proves coercivity from mere Hamburger positivity of its predecessor. It does not need a Stieltjes measure.

Consequences:
* Along any radial ray (rho,z)=t(r,z0), z0>0, in the physical rho>-1 range, at every point of the initial full Stieltjes interval (continuous admissible K(t)), all higher shifts sigma>=2 are coercive, even at singularities. The predecessor p t is still in that interval; (1) with m=1 applies. More strongly, the same statement holds on the initial interval of **B1 alone** along the ray: B2 is coercive there from its predecessor B1, so that shifted Hamburger law is in fact Stieltjes. Higher shifts are coercive by taking m=sigma-1 and using the earlier B1. This removes any Stieltjes-vs-Hamburger circularity in the radial reduction, including negative rho. Only the physical zeroth mass remains to be tested.
* Along a fixed-rho horizontal initial B1 interval the same conclusions hold whenever rho+zp>0 and the necessary predecessor B1 is in that interval (all higher shifts follow because B1 and B2 give a Stieltjes law for the shifted sequence, and a higher-shift kernel function would belong to F_2 and vanish on the positive support, contradicting B2 coercivity).
* For any point with z>0, a radial iterate (p^m rho,p^m z) with B1>=0 gives coercivity of B_(m+1), and of B_(m+3),B_(m+5),... by even-shift Hamburger positivity. If that iterate is Stieltjes, all B_sigma with sigma>=m+1 are coercive by (1). In particular fix q and a small Stieltjes neighborhood of the origin with radius epsilon; for m with p^m max(|rho|,z)<epsilon, all higher shifts sigma>=m+1 are coercive. This gives a logarithmic cutoff by exact positive transfer. The unshifted B0 and B1 at the original point can still fail.

These are structural reductions, not a proof of universal numerical connectedness. The remaining obstacles are possible reentry of B1 and the physical mass threshold from B0 at a shifted boundary. The original coefficientwise conjecture is unchanged. No independent reviews yet.
