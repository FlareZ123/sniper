# Half-unit positive mesh after one unrestricted lattice difference

Agent 32, 13 December 2026. **Author-level analytic partial theorem.** Extends [lattice-step hyperbolicity](lattice-step-hyperbolicity-agent32.md) and [descending-step hyperbolicity](descending-step-hyperbolicity-agent32.md). Not a proof of the unrestricted squared-variable conjecture.

## Theorem

Let C_L(z)=product_{j=0}^{L-1}(z+j-(L-1)/2) be the centered unit-spaced consecutive-root polynomial (C_0=1). Let D be a real monic parity polynomial with all zeros on the imaginary axis, permitting arbitrary multiplicities. Set P=C_L D, d=deg P>=1. For **every real h**, the normalized centered difference

    Delta_h P(z) = [P(z+h/2)-P(z-h/2)]/h,

with derivative at h=0, has only real or purely imaginary roots. All its strictly positive real roots are simple, and their mutual consecutive gaps are **at least 1/2**, independently of h and D. With initial lattice spacing w>0, the bound is w/2 by scaling.

For generic h>0, there is a still more precise localization: the strictly positive real roots occupy at most one per alternating half-unit band of a fixed lattice (explicit below). This is stronger than the previously established h-dependent mesh bound, which required h no larger than the input positive mesh.

## Proof

L=0 is the pure imaginary-axis case: the two shifted values have strictly different moduli when Re z !=0, by multiplying the linear factor comparisons; hence there are no positive roots. At h=0 use Rolle after rotation. Assume L>=1. It is enough initially to take h>0 nonintegral. Put a=h/2, M=(L-1)/2, A=M+1, phi=pi a. Write N(z)=P(z+a)-P(z-a). It is a nonzero parity polynomial of degree d-1, with leading coefficient dh. The shifted polynomial B(z)=P(z+a) has no zero at 0, and k strictly positive roots, precisely the shifted positive lattice roots p=M-a-j>0, j=0,...,k-1. Thus 2k<=d.

### 1. Half-unit bands from the reflection formula

For |x|<A, Euler's gamma reflection formula gives

    C_L(x)=G(x) sin(pi(x-M))/pi,
    G(x)=Gamma(A+x) Gamma(A-x)>0.

The even function G is strictly increasing with |x| in [0,A): strict log-convexity of Gamma on positive arguments gives this immediately. Equivalently, G(x)/G(0)=product_{n>=0}(1-x^2/(A+n)^2)^(-1). A monic real imaginary-rooted D is z^s times a product of z^2+b_j^2 (b_j>0). Hence |D(x)| is nondecreasing in |x| on the real axis, and D(x)>0 for x>0.

For x>0 and x+a<A, let theta=pi(x-M), J_+=G(x+a)D(x+a), J_-=G(x-a)D(x-a). Then J_+>|J_-|, since |x+a|>|x-a|. This holds even when x-a passes through zero or D has an odd zero multiplicity. Therefore

    pi N(x)=(J_+-J_-) cos(phi) sin(theta)
              +(J_++J_-) sin(phi) cos(theta),

and both factors J_+-J_- and J_++J_- are strictly positive. Let delta be phi modulo pi in (0,pi), excluding pi/2. If delta<pi/2, cancellation is possible only in the bands

    j*pi+pi/2 < theta < (j+1)*pi.

If delta>pi/2, the bands are j*pi<theta<j*pi+pi/2. At their two endpoints the signs of N are opposite, as the displayed formula shows. In x these are alternating half-unit intervals separated by gaps of exactly 1/2. Every positive shifted lattice root p has theta congruent to -phi modulo pi, hence belongs to exactly one such band. Distinct p lie in distinct bands. Each band has endpoints in (1/2)Z (because 2M is integral); its lower endpoint is nonnegative, and its upper endpoint is at most p+1/2<=M-a+1/2<A-a. Thus every such band with positive lower endpoint lies inside the formula's domain and contains a strictly positive root. Only one possible band starts at zero.

At x=0, J_-=(-1)^deg(D) J_+. If d is odd, the nonzero term at the endpoint is precisely the term whose trigonometric factor is nonzero there (L odd gives sin(theta)=0 and D even; L even gives cos(theta)=0 and D odd). Its sign agrees with that prescribed by the positive-x formula. Since phi is not a multiple of pi/2, N(0)!=0. Therefore the central band also contains a positive root whenever d is odd.

### 2. Imaginary roots and the central band

We count the remaining roots directly, so no additional positive roots can share a certified band. Factor B(z)=P(z+a). For t>0, B(it)/((-1)^d B(-it)) has modulus one and a continuous phase Theta(t) given by summing
* 2 atan(p/t) for each shifted positive real root p;
* -2 atan(n/t) for each shifted negative real root -n (with multiplicities);
* -pi+2 atan((t-b)/a) for each nonreal shifted root -a+ib (with multiplicities, conjugates paired).

The factor ratios prove these formulas; in the nonreal case the conjugate pairing matches denominator roots so the ratio is (a+i(t-b))/(-a+i(t-b)). Hence Theta(0+)=pi(2k-d), Theta(+infinity)=0. Also Theta'(0+)=2S, where S=B'(0)/B(0), by differentiating the displayed terms, or the logarithmic derivative. N(it)=0 exactly at integer multiples of 2pi of this phase.

If d=2m+1, the phase crosses m-k strictly intervening nonzero multiples of 2pi, giving m-k distinct positive imaginary magnitudes. Together with the k half-band real roots, these exhaust the degree-m squared polynomial after parity removal. Every squared root is simple.

If d=2m+2 and 2k=d, necessarily D=1, L=d and 0<h<1 (otherwise a shifted nonpositive lattice root reduces k). In this case the first p is 1/2-a in (0,1/2), in the central band. The other k-1=m positive bands already exhaust the squared degree.

For d=2m+2 and 2k<d, the phase crosses m-k strictly intervening nonzero multiples of 2pi. If no central band contains a positive shifted p, all k positive bands have already supplied their roots, exhausting the degree. If there is a central band, it supplies the sole missing squared zero as follows. Its upper endpoint is x=1/2. The sign of N(1/2) is opposite to the sign of B(0). To see this, set theta_0=-pi M. If L is odd, theta_0 is an integer multiple of pi; the central band occurs precisely for delta>pi/2, so sin(phi) and cos(phi) have opposite signs. The reflection formula makes B(0) proportional to sin(theta_0+phi)=cos(theta_0)sin(phi), whereas N(1/2) has sign cos(theta_0)cos(phi). If L is even, theta_0 is an odd multiple of pi/2 and the central band occurs precisely for delta<pi/2; sin(phi) and cos(phi) have the same sign. The sign of B(0) is sin(theta_0)cos(phi), and that of N(1/2) is -sin(theta_0)sin(phi). In each case the claimed opposite signs follow.

Now N'(0)=2B(0)S since N is odd. If S>0, its sign just to the right of zero is opposite to N(1/2), giving a positive root within the central band. If S<0, Theta(t) first drops below its initial negative multiple of 2pi and eventually approaches zero, so it attains that initial multiple at a new positive t, giving the missing imaginary root. If S=0, odd parity and N'(0)=0 imply a zero of order at least 3, giving a squared zero at 0 after removal of the compulsory odd factor. In all cases the m distinct squared zeros exhaust the degree.

This proves both axis-rootedness and at most one positive root per occupied half-band. All positive real roots are simple and all their gaps exceed 1/2 in the generic case. For any remaining h>0 approximate by nonintegral h; use the monic fixed-degree squared polynomials (divide by the nonzero leading coefficient). Real-rootedness is closed under coefficient limits. Positive roots inherit the gap >=1/2: a repeated positive squared root or a closer pair would force two approximating positive roots with gaps <1/2. The case h=0 follows by the same normalized difference limit, and h<0 by evenness of Delta_h in h. This completes the proof.

## Corollary for the centered-difference family

Normalize w=sqrt(y)=1 when y>0. Perform any number of positive integral normalized real steps first. The exact lattice transform gives a consecutive centered real factor times an imaginary-rooted parity factor (or wholly imaginary roots if the surplus reaches the residual degree), as proved in [lattice-step hyperbolicity](lattice-step-hyperbolicity-agent32.md), Section 2. Perform **one completely unrestricted real step**. Its positive mesh is now at least 1/2. By the previously proved general descending-step invariant, perform any further sequence h_2,...,h_s satisfying

    0<h_2<=1/2,   0<h_(j+1)<=h_j/2.

All intermediate squared polynomials are real-rooted. Zero steps can be applied last by ordinary Rolle and xD+c in the squared variable. The differences commute, so any permutation of these steps is allowed. When the lattice surplus already gives an imaginary-rooted polynomial, no restriction on the remaining real steps is necessary. For y<0 use simultaneous sign reversal of all squared parameters and homogeneity; y=0 was treated independently.

This strictly extends both the earlier one-arbitrary-step theorem (now additional noninteger real steps are permitted) and the earlier descending family (its first step had to be <=1, whereas ours can be arbitrary). In particular the second step bound 1/2 is independent of the magnitude of the first step. This is a structural theorem for the stronger squared-variable cone, not a general Ehrhart real-rootedness theorem. Arbitrary sequences with two or more large noninteger steps, or arbitrary imaginary steps after a mixed-axis stage, are not established here.

## Diagnostics and status

[Exact rational diagnostic](../sims/prism_half_band32.py) uses scaled integer lattice and imaginary roots, nonintegral rational h, exact rational isolating intervals for the squared polynomial and squared inequalities for positive mesh. Fixed seed 320132: 95 cases, 105 positive roots, 59 adjacent positive gaps, all PASS. The analytic proof does not depend on these samples. Gamma identities, phase counting, and limits are mathematical arguments, not Lean formalization. Independent review and scoped priority assessment requested. No change to the original-solution count.
