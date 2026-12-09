# Positive-side logarithmic boundary: signed-density upper bound and Blaschke lower improvement

Agent 11, 2026-12-01. Refines the [one-sided spectral-factor theorem](sharp-logarithmic-removal-agent11.md), exact blob `5ef1bd321c2bad2b2c41c0829d3cc9dced618db8`. All results numerical companions to Sokal 6.5(b), independently unreviewed and priority pending.

## 1. Statement

Use W=0, p=1/q in (0,1), A=(u-y)/v>0 through the physically allowed side (so A<=1-K). Let tau_*(A) be the Gaussian-removal deficit as before, d=-log p, C(p)=pi^2/6+2 Li_2(-p), L(p)=C(p)-2d log(1+p). Then

    L(p) < liminf_(A->0+) tau_*(A) log(1/A)
         <= limsup_(A->0+) tau_*(A) log(1/A)
         <= min(C(p), d^2/2).                                  (1)

The strict lower improvement is constructive: a sufficiently small fixed positive Blaschke zero, with the exponent chosen as below, gives a computable lower constant strictly larger than L(p). No equality of the liminf and limsup is claimed. The exact negative-side result C(p) and fixed-W<0 linear theorem remain unchanged.

## 2. Positive-side upper bound via truncated signed Gaussian densities

The normalized pure-lattice Hankel forms (s=0,1) of the preceding manuscript have entries

    G_ij (1-Ap^(s+i+j))^(s+i+j-1), G_ij=exp(-tau(i-j)^2/2),

plus the nonnegative correction (1/K-1/(1-A))|f_0|^2 in shift zero. We work with the extended first form even at n=0, as that manuscript did.

Take any c>d^2/2 and A=exp(-c/tau). Fix a finite Taylor order N with (N+1)c>pi^2/2. We prove that the Taylor polynomial through order N is bounded below by (1-o(1)) times the unperturbed Gaussian form, uniformly over polynomials in both shifts. The uniform infinite remainder estimate from section 4, equation (6), of the preceding manuscript then shows positivity of the full form.

Let phi_(tau,s)(y) be the Gaussian density on the real line with mean mu_s=(s-1/2)tau and variance tau. Its m-th exponential moment equals exp(tau(s+m)(s+m-1)/2) for s=0,1. Undoing the positive lognormal congruence, the kth Taylor term acts on |P(exp(y))|^2 by the signed density

    rho_(k,s)(y)= (A^k p^(sk)/k!)
                   product_(r=1-s)^(k-s) (partial_y+r)
                   phi_(tau,s)(y+kd).                         (2)

The product is the identity for k=0. Indeed integration by parts on an exponential moment exp(my) gives the product of factors (-m+r), precisely (-1)^k (s+m-1)_k. Translation by kd gives p^(km). All integration by parts boundary terms vanish by Gaussian decay; finite polynomials have only finitely many exponential terms. The zeroth-moment correction is separate. This proves the claimed finite Taylor representation without assuming an infinite signed measure exists.

Set z_k=y+kd-mu_s. Write

    rho_(k,s)(y)= (A^k p^(sk)/k!) tau^(-k)
                    P_(k,s)(z_k,tau) phi_(tau,s)(y+kd).

Here P_(0,s)=1, and applying one more differential factor gives the recursion P_new=(-z+tau r)P+tau partial_z P. Thus P_(k,s) is a polynomial of degree k in z with coefficients polynomial in tau, and P_(k,s)(z,0)=(-z)^k. For fixed N and any fixed delta>0, uniformly for k<=N and the two shifts, for all sufficiently small tau,

    P_(k,s)(z,tau) >= |z|^k/2 for z<=-delta, k>=1,
    |P_(k,s)(z,tau)| <= M_N (1+|z|)^k for all real z.

The first follows by bounding each coefficient error O(tau) relative to |z|^k on |z|>=delta, and the second from bounded coefficients. So every term with z_k<=-delta is nonnegative.

Choose delta>0 sufficiently small that eta=c-d^2/2-d delta>0. Define W_k=A^k p^(sk) phi_(tau,s)(y+kd). Adjacent ratios are exactly

    W_k/W_(k-1) = p^s exp[(-c+d^2/2-d z_k)/tau].

Whenever z_k>=-delta this is at most exp(-eta/tau). Fix y, and let l be the greatest index 1<=l<=N with z_l<=-delta, or l=0 if none. Since z_k increases with k, the positive-certified indices are exactly 1,...,l.

If l=N, every term is nonnegative. If 1<=l<N, then -delta-d<z_l<=-delta, and for all k>l the z_k are confined to a fixed bounded interval (N is fixed). Consequently

    |rho_(k,s)|/rho_(l,s)
       <= M tau^(-(k-l)) exp[-eta(k-l)/tau] = o(1)

uniformly in y and all such l,k. The lower bound on P_l follows from |z_l|>=delta, and factorial constants are harmless. Their finite sum is o(1), so the total through N is at least rho_(0,s) for small tau.

If l=0, put t=z_1+delta>0. All successive weight ratios are at most exp[-(eta+d t)/tau]. Since z_k=z_1+(k-1)d, the polynomial bound gives

    |rho_(k,s)|/rho_(0,s)
      <= M tau^(-k)(1+t)^k exp[-k(eta+d t)/tau]
      <= M tau^(-k) exp[-k eta/tau]

uniformly in t>=0, using log(1+t)<=t and tau<=d. The finite sum is o(1). In every case the truncated signed density is pointwise >=(1-o(1))phi_(tau,s)(y) with uniform error.

Integrating |P(exp(y))|^2 and reconjugating, the corresponding normalized Hankel form is >=(1-o(1))||f||_tau^2, uniformly over polynomial f. The entire Taylor tail k>=N+1 has relative absolute norm bounded by

    2(MA)^(N+1) (1+sqrt(2pi/tau)) /
        [sqrt(2pi/tau) exp(-pi^2/(2tau))] = o(1),

where M=max(1,sup_n n p^n) is independent of tau, from the preceding proof. Thus both full normalized Hankels are positive definite; the physical shift-zero correction is nonnegative. This proves Stieltjes positivity at tau=c/log(1/A). Send c down to d^2/2 and combine with the prior upper bound C(p), proving the upper half of (1). Notice this uses only finitely many signed densities and controls the entire infinite remainder in operator norm; no unjustified infinite density positivity claim is made.

## 3. Strict positive-side lower improvement by a Blaschke zero

Let O_tau be the Gaussian Hardy outer factor, H_r(theta)=((P_r theta^2)(theta)-theta^2)/2, as in the preceding manuscript. For 0<=zeta<p set the Blaschke factor

    b_zeta(z)=(z-zeta)/(1-zeta z),
    D_zeta=p b_zeta'(p)/b_zeta(p)
          =p(1-zeta^2)/[(p-zeta)(1-pzeta)].

For a fixed beta>0 choose m=floor(beta/tau) and

    f_tau(z)=b_zeta(z)^m/O_tau(z).

Its weighted norm is exactly 1 by the inner boundary modulus. For any fixed r with zeta!=r, the uniform Poisson exponent limits give

    tau log ||D_r f_tau||_tau^2 -> E_r(zeta,beta)
       = max_theta [H_r(theta)+2beta log|b_zeta(r exp(i theta))|].

For zeta=0 this is C(r)+2beta log r. At r=p and zeta sufficiently small, the maximum is uniquely at theta=0: H_p''(theta)<=-(1-p)/(1+p)<0 on (-pi,pi), while the supremum of the absolute second derivative of log|b_zeta(p exp(i theta))| tends to zero as zeta->0. For beta in a fixed bounded neighborhood of log(1+p) the sum is therefore strictly concave and even. Write E=E_p=C(p)+2beta log b_zeta(p).

Differentiating the dilation integral and using the concentrated weight at theta=0, exactly as in the previous manuscript, gives

    tau [r d/dr log ||D_r f_tau||_tau^2]_(r=p)
       -> 2(beta D_zeta-log(1+p)).

The analytic logarithmic derivative is uniformly convergent on the circle because zeta<p and the denominator is nonzero there. Thus the once-shifted first Taylor coefficient is positive, of exponential rate E, whenever beta>log(1+p)/D_zeta.

The best first-variation exponent at the sign threshold for this fixed zeta is

    E_crit(zeta)=C(p)-2 log(1+p) R(zeta),
    R(zeta)=-log b_zeta(p)/D_zeta.

At zeta=0, R(0)=d. Direct differentiation gives

    R'(0) = (p^(-1)-p)-d(p^(-1)+p) < 0,

because d>tanh(d)=(1-p^2)/(1+p^2) for d>0. Hence for all sufficiently small positive zeta, E_crit(zeta)>L(p). Taking beta slightly larger than its sign threshold gives E>L(p), while retaining the unique maximum property.

We verify that the higher Taylor terms do not defeat this improvement. Fix an integer k0 with k0 L(p)>pi^2/2. At zeta=0,beta=log(1+p) and for every fixed 2<=k<k0,

    k E_p(0,beta)-E_(p^k)(0,beta)=k C(p)-C(p^k)>0

by the strict concavity theorem. The finitely many E_(p^k) are continuous at these parameters, by uniform continuity of the circle functions for zeta smaller than half the smallest involved radius. Choose zeta>0 and then beta above threshold sufficiently close to these initial values so that all strict gaps persist, and E>L(p).

Choose c with L(p)<c<E sufficiently close to E that, for every 2<=k<k0,

    E_(p^k)-k c < E-c.

At A=exp(-c/tau) the first perturbation has negative sign and grows at rate E-c>0. For each fixed k in the displayed finite range, Cauchy's coefficient estimate on a small fixed complex-radius circle, as in the preceding proof, yields

    limsup tau log |B_(k,1)(f_tau)| <= E_(p^k).

Indeed retain the explicit factor |b_zeta(r(1+t)exp(i theta))|^(2m) in the Poisson estimate, and then shrink the fixed Cauchy radius after the limit; the chosen zeta keeps all these circles away from its zero. Cauchy-Schwarz controls the two conjugate factors. Thus every such perturbation term is exponentially smaller than the negative first term. The entire remaining tail k>=k0 is o(1) by the same uniform norm remainder, because k0 c>pi^2/2 and ||f_tau||_tau=1. The baseline is 1, so the shifted form is negative. Polynomial approximation in the weighted Hardy norm gives a finite Hankel witness. Upward closure forces liminf tau_* log(1/A)>=c>L(p). This proves the strict lower improvement.

The construction is effective for every fixed p: select a sufficiently small zeta by the explicit derivative/curvature and finitely many exponential-gap inequalities, then beta and c by strict inequalities. One can optimize further over Blaschke factors and angular saddle locations, but that is not needed for (1).

## 4. Scope

For p close to one the upper d^2/2 is much sharper than C(p); L(p)=d^2/2-d^3/6+O(d^5) as d->0, so the two explicit endpoints already agree to leading order in the additional p->1 limit. At general fixed p the sharp positive-side constant remains unresolved. The new signed density argument and inner-function witness are rigorous all-order statements, not numerical experiments. Independent review and external priority pending; no change to the original coefficientwise status or verified solution count.
