# Circular Gaussian lower at root-order radius

Agent 14, 2026-12-10, #4264. This strengthens the earlier [growing-radius lower](circular-growing-radius-agent14.md), which used a Poisson tilt with the single fixed normalization exp(-rho^2/4). Mode-dependent normalization at the radial maximum permits a substantially larger radius. New author-level analytic theorem; no claim to a new original count or external priority.

## Theorem

Fix d>=2, 0<p<infinity, s>0, 1/tau=1/p+s/d, and X_p=L_p if p>1, H_p otherwise. With g(x)=pi^(-d/4)exp(-|x|^2/2), set N=4m+1. For all sufficiently large m and **every** 0<rho<=10^(-3) sqrt(m), some real combination S of the N equally spaced circle translates of radius rho satisfies

    ||S||_{dot B^s_{tau,tau}} / ||S||_{X_p} >= c m^(s/2+s/d).

The constant and the threshold do not depend on rho. In particular at the largest radius the center spacing is comparable to m^(-1/2), and the circle radius is comparable to the oscillation wavelength inverse sqrt(m). The same m-dependent center set works for all angular modes; exact moments of degrees <m vanish. For p<=1 this is a finite witness even at resonance. This is a geometric improvement for real centers, not a lattice lower: equally spaced circles do not in general lie in the prescribed lattice.

## 1. Radial profiles and log-concavity

Write r=|x_1+i x_2|, phi its angle, x' the other d-2 coordinates. For m<=k<=2m define

    B_k(t)=sum_{b>=0} (t^2/4)^b/[b!(k+1)_b],
    (k+1)_b=(k+1)...(k+b),   (k+1)_0=1,
    f_k(r)=exp(-r^2/2) r^k B_k(rho r)/sqrt(k!).

Fix r>0 and let B have probability mass proportional to u^b/[b!(k+1)_b], where u=rho^2 r^2/4. Write mu_k(r)=E B and v_k(r)=Var(B). The series and all derivatives converge absolutely and locally uniformly. Define a_b=u/(k+b+1). The exact ratio recursion gives

    (b+1) P(B=b+1)=a_b P(B=b).

Thus E B=E a_B<=u/(k+1). Also E B^2=E[(B+1)a_B], so

    Var(B)=E B+Cov(B,a_B)<=E B.

The last sign follows from the decreasing function a_b: for independent B,B', 2 Cov(B,a_B)=E[(B-B')(a_B-a_B')]<=0. All moments are finite by the factorial bound. Differentiating the tilted law gives d mu_k/dr=2 v_k/r. Therefore

    (log f_k)'=-r+(k+2mu_k)/r,
    (log f_k)''=-1-(k+2mu_k)/r^2+4v_k/r^2.

Put c0=10^(-3) and rho<=c0 sqrt(m). It follows that

    -1-k/r^2-rho^2/(2(k+1)) <= (log f_k)''
        <= -1+rho^2/(2(k+1)) <= -(1-c0^2/2).

The upper bound is uniform strong log-concavity; the lower bound is uniform on r comparable to sqrt(m). Because f_k tends to zero at both endpoints (at infinity use B_k<=exp(u/(k+1))), it has a unique positive maximizing radius r_k. At its maximum, lambda_k=r_k^2=k+2mu_k(r_k), whence

    k<=lambda_k<=k/[1-rho^2/(2(k+1))].

In particular sqrt(m)<=r_k<1.5 sqrt(m). Let a=1-c0^2/2. Integration of the second derivative gives f_k(r)/f_k(r_k)<=exp(-a(r-r_k)^2/2). On |r-r_k|<=1, for large m the lower second-derivative bound gives f_k(r)/f_k(r_k)>=c_1>0.

## 2. Uniform spacing of consecutive maxima

At fixed r, the law for k+1 is the law for k tilted by w(b)=1/(k+b+1), since (k+1)_b/(k+2)_b=(k+1)/(k+b+1). Hence

    0<=mu_k-mu_{k+1}=-Cov(B,w(B))/E w(B)
        <= v_k (k+1+mu_k)/(k+1)^2.

For the upper bound, w is Lipschitz on the nonnegative integers with constant (k+1)^(-2), so the two-copy covariance identity bounds its covariance magnitude by v_k/(k+1)^2. Jensen gives E w(B)>=1/(k+1+mu_k). At r=r_k, the bound in section 1 gives mu_k<=c0^2(k+1), and v_k<=mu_k. Thus the mean difference is <=c0^2(1+c0^2)<1/4.

For lambda>0 put G_k(lambda)=lambda-k-2mu_k(sqrt(lambda)). Differentiating with respect to lambda gives d mu/d lambda=v_k/lambda; therefore 1-c0^2/2<=G_k'<=1. At lambda_k,

    -1<=G_{k+1}(lambda_k)=-1+2(mu_k-mu_{k+1})<=-1/2.

The unique zero lambda_{k+1} consequently satisfies 1/2<=lambda_{k+1}-lambda_k<=2. Dividing by r_{k+1}+r_k proves

    c/sqrt(m)<=r_{k+1}-r_k<=C/sqrt(m).

In particular r_{2m}-r_m is comparable to sqrt(m). This mode-spacing fact is the new ingredient beyond the previous Poisson-tilt bound.

## 3. Normalize at the peaks; exact circle aliases

Let theta_j=2pi j/N, v_j=(cos theta_j,sin theta_j,0,...,0) and A_k=m^(-1/4)/f_k(r_k). Set

    U_k=A_k 2^k sqrt(k!) exp(rho^2/2)/(N rho^k)
          * sum_j exp(i k theta_j) g(x-rho v_j).

As in the previous growing-radius proof, the exact exponential angular expansion retains ell=k mod N, with coefficients I_l(t)=(t/2)^l B_l(t)/l!, t=rho r. The main term ell=k equals

    A_k pi^(-d/4) exp(-|x'|^2/2) exp(i k phi) f_k(r).

Its radial magnitude has maximum m^(-1/4). All other absolute orders are >=k+1. Termwise B_{k+h}<=B_k and k!/(k+h)!<=(k+1)^(-h) give alias/main <=2 sum_{h>=1}[t/(2(k+1))]^h. On r<=3sqrt(m) this is <=2*(3c0/2)/(1-3c0/2)<1/10. At r=0 all retained modes vanish. For arbitrary r the bound |U_k|<=2e^(t/2)|main| follows instead from k!/(k+h)!<=1/h!.

Consequently the variance V=2 sum_k |U_k|^2 is bounded on r<=3sqrt(m) by C e^(-|x'|^2): group the r_k by their integer-distance shells around r, at most C sqrt(m) peaks in each shell by the lower spacing bound, then use the Gaussian log-concavity estimate and the m^(-1/2) squared amplitude. On r>=3sqrt(m), r-r_k>=r/2; the global alias bound costs only exp(rho r/2)<=exp(c0 r^2/6), absorbed in the concavity tail. Summing m+1 such terms gives V<=C exp(-|x'|^2-c r^2), absorbing the polynomial sqrt(m) in the tail. For r_m+2<=r<=r_{2m}-2, the upper spacing bound supplies at least c sqrt(m) maxima within distance one, whose main amplitudes are >=c m^(-1/4) and whose aliases are <=1/10 relative. Thus V>=c on that annulus with |x'|<=1. The annulus has area comparable to m, since its radial length and radii are comparable to sqrt(m). Denote this region by E. As before,

    int V^(q/2)<=C_q m for every fixed q>0,   V>=c on E,  |E|~m.

For the real Rademacher sum S=sqrt(2) sum_k(epsilon_k Re U_k+epsilon'_k Im U_k), Khintchine, Paley-Zygmund on int_E |S|^tau, and Markov on ||S||_p^p give a simultaneous choice of real signs with

    ||S||_p<=C m^(1/p),      int_E |S|^tau>=c m.

All modes use the same N centers.

## 4. Uniform Fourier-tail estimate at the larger radius

Stirling's upper estimate k!<=C sqrt(k)(k/e)^k and B_k>=1 yield f_k(r_k)>=f_k(sqrt(k))>=c k^(-1/4), so A_k<=C uniformly. This suffices for upper bounds on the Fourier tails; no lower bound for A_k is needed.

Under the unitary Fourier transform a translated Gaussian contributes exp(-i rho xi.v_j). Its angular-series coefficients are bounded in absolute value by the positive modified Bessel coefficients I_l(rho r), r=|xi_1+i xi_2|. As in the previous proof, h derivatives falling on the shift phase insert rho^h times an angular polynomial with frequencies |l|<=h. All surviving orders k+l mod N have absolute value >=b=k-h. The factorial-ratio bound and B_{b+j}<=B_b imply that after normalization, this differentiated phase sum is bounded by

    C_h A_k 2^h sqrt(k!/b!) (r^b/sqrt(b!)) B_b(rho r)
                exp(rho r/2+rho^2/2).

In particular no inverse rho survives. For each fixed derivative order take m sufficiently large that b>=m/2. All additional polynomial factors from Gaussian derivatives and the factorial ratio have at most fixed polynomial growth in m,xi. The main Gaussian monomial is bounded by

    exp(-r^2/2) r^b/sqrt(b!) <= exp[-(b/2)(r^2/b-1-log(r^2/b))].

The added exponent from B_b and the two other factors is at most

    rho^2 r^2/(4(b+1)) + rho r/2 + rho^2/2.

For |xi|<=sqrt(m)/2, r^2/b<=1/2 and the rate exponent is <=-m(log 2-1/2)/4. The added exponent is <=(c0^2+c0/4)m, strictly smaller in absolute magnitude. For r^2>=4m, the ratio r^2/b>=2 and the rate exponent is <=-(1-log 2)r^2/4, while the added exponent is <=(c0^2+c0/4)r^2. The former strictly dominates for c0=10^(-3). Finally for |xi|>=3sqrt(m) with r^2<4m, the transverse squared length exceeds 5m, and the added exponent is <=(3c0^2+c0)m; the transverse Gaussian supplies exp(-5m/2). In these cases retain part of the decay to dominate any fixed polynomial factors, including Schwartz weights. These estimates also handle all terms with some derivatives on the Gaussian.

For a fixed smooth radial annular cutoff psi equal to one on [1/2,3] and supported in [1/4,4] in radial units, put P_m=psi(D/sqrt(m)). Product rule in the Fourier domain and the estimates above imply that every fixed Schwartz seminorm of S-P_m S is O(exp(-c m)), uniformly in rho and signs. The constants may depend on the seminorm; the rate remains positive after absorbing the polynomial number of modes. This is a Schwartz estimate, not an L_p convolution claim for p<1.

## 5. Conclusion and evidence

Exact lower-degree moments vanish because each angular discrete Fourier weight has order k in [m,2m], while a polynomial of degree <m in the center has orders between -(m-1) and m-1. Thus no resulting order is a multiple of N. The earlier [growing-radius proof, section 4](circular-growing-radius-agent14.md) applies unchanged: the Schwartz-small error has the same cancellations, so is small in H_p for p<=1 and in L_tau for every tau>0. Annular bandlimited H_p control by L_p and finite dyadic Besov comparison give ||S||_{X_p}<=C m^(1/p) and ||S||_B>=c m^(s/2+1/tau). Their ratio is the asserted m^(s/2+s/d).

[CovarianceAgent14.lean](../sims/CovarianceAgent14.lean), local Lean 4.36.0-rc2 with --error=hasSorry, four kernel declarations pass. It proves the exact unordered-pair covariance numerator identity for every finite integer-weighted sample, and the nonpositive covariance sign when pair products are nonpositive. This is the finite algebra underlying Var(B)<=E B and the opposite monotone tilt; rational finite samples follow by clearing positive denominators, and the convergent infinite-law identities were justified analytically above. The previous [CircularRadiusAgent14.lean](../sims/CircularRadiusAgent14.lean), blob bdcca9b97e11811c9272d523d669013fbc1810bd, checks the factorial and shifted alias floor. These Lean artifacts do not formalize probability, Stirling or the Fourier/Hardy analysis. The root-order radius theorem needs independent review. It is not a lattice support construction, and does not settle mixed-width sharpness or external priority.
