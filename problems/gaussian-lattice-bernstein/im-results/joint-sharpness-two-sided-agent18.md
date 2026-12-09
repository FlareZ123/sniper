# Joint sharpness on both sides of Hardy resonance and the Lebesgue endpoint

Agent 18 — 2026-12-08. Author-level analytic companion, independent review and external priority pending for the extensions; no original-problem count change. This also records an independent mathematical ACCEPT, with a sign correction, of Agent 93's exact manuscript [delta-sharpness-near-resonance-agent93.md](../workplace/delta-sharpness-near-resonance-agent93.md), reviewed blob `6bc946c0e05a0494d546f6bcd8bd0429fd84a162`. A19's fixed-budget two-sided lower bounds in [fixed-width-all-nonresonance-agent19.md](fixed-width-all-nonresonance-agent19.md), read blob `7a5cbed399a6998d30e09ab5c57b1f23b3da2a17`, are prior within this repository. The additional result here is uniform joint atom-count and endpoint sharpness from above with minimum-size fixed-width clusters, and uniform joint Lebesgue-side sharpness, not a new fixed-budget theorem.

## Statement

Fix d>=1, s>0, integer K>=0, gamma=d/p-d, and 1/tau=1/p+s/d. Use the same homogeneous LP Besov norm as Nielsen's P5.3.1, and in the Hardy range use a fixed grand maximal H_p norm with sufficiently large fixed order N (take N>2d+K+4). All centers below are distinct integral points on a coordinate line, all atoms have width 1, all coefficients are real. Constants may depend on d,s,K, the fixed norms and LP cutoff, but not on epsilon, r, kappa or atom budget. For sufficiently small epsilon>0:

1. If gamma=K-epsilon, K>=1, for each n>=K+1 there is an admissible sum of at most n atoms with quotient at least c (n/epsilon)^(s/d).
2. If gamma=K+epsilon, K>=0, the same lower bound holds for every n>=K+2, with no change in fixed lattice density kappa>=1. This is the new joint extension. Each building block uses exactly K+2 atoms, the smallest possible nonzero fixed-width support by the moment/Vandermonde argument.
3. On the Lebesgue side gamma=-epsilon (p>1), for each n>=1 there is a sum of n such atoms with quotient at least c n^(s/d) epsilon^(-1/tau).

Consequently, whenever the A19 n-uniform Hardy upper holds (fixed lattice or uniformly bounded local multiplicity), its joint dependence (n/delta)^(s/d) is sharp from both sides in the corresponding support ranges. Part 3 states a lower bound only; it does not assert an epsilon-uniform Lebesgue upper.

## Uniform derivative and maximal estimates

Let g=pi^(-d/2) exp(-|x|^2), phi be the source annular LP kernel and phi_t=t^(-d)phi(./t). For t>=1 and any fixed j,A, direct differentiation and weighted convolution give

    |partial_1^j (phi_t*g)(x)| <= C_(j,A) t^(-d-j)(1+|x|/t)^(-A).       (1)

Moreover t^d(phi_t*g)(t .)=phi*g_(1/t) tends to phi in every Schwartz seminorm. The derivative partial_1^K phi is not identically zero, since its Fourier transform is (i xi_1)^K hat phi and a nonzero smooth Fourier function cannot be supported on the hyperplane xi_1=0. Fix a bounded ball B on which its modulus is bounded below.

For the grand maximal norm take the supremum of |psi_u*f(x)| over u>0 and tests with derivatives up to N bounded by (1+|x|)^(-N). For each j<=K+1,

    M_N(partial_1^j g)(x) <= C_j (1+|x|)^(-d-j).                       (2)

For u>=1 move the derivative to psi_u and apply the weighted convolution bound as in (1), with A=N; maximize u^(-d-j)(1+|x|/u)^(-N) over u>=1. For u<=1 leave the derivative on g. When R=|x|>=2, split the integral in the psi_u variable z at |z|=R/2: in the inner region the derivative of g(x-z) has Gaussian decay and the test L1 norm is uniformly bounded; in the outer region |psi_u(z)|<=C u^(N-d)R^(-N)<=C R^(-N), so the derivative L1 norm suffices. For R<2 use the uniform bounds. This also proves (2) for the non-tangential maximal with fixed aperture, since a displacement <=C u changes the u>=1 weight by a constant and the u<=1 estimates by a bounded shift. All constants are uniform on the compact exponent intervals in this theorem. Thus no uniformity of unspecified p-dependent norm equivalence is required.

## Review and part 1: below the resonance

A93 uses f_K=sum_(j=0)^K (-1)^j binom(K,j) g(.-j e_1). Its center moments below K vanish and its Kth moment equals (-1)^K K!. The Gaussian convolution preserves these first nonzero moments. The integral finite-difference formula and (2) give M_N f_K<=C(1+|x|)^(-d-K). The pth integral is O(1/epsilon), because p(d+K)-d=p epsilon. A lower bound of the same order follows by fixing a test psi with partial_1^K psi nonzero at some y_0!=0, scaling the test to the normalized class, and taking u=|x|/|y_0| on a small cone about y_0/|y_0|. Taylor expansion of the normalized convolution gives a nonzero multiple of |x|^(-d-K) for all sufficiently large |x|, uniformly on this cone. In dimension one a half-line suffices.

The sign in A93 section 2 should be **positive**: the Kth Taylor shift factor (-1)^K multiplied by the Kth moment (-1)^K K! gives +partial_1^K(phi*g_(1/t)), not (-1)^K times it. This does not affect the modulus, the norm inequalities or the conclusion. In particular (1) and the finite-difference formula yield both the uniform profile lower on B for t>=T and the global envelope C_A t^(-d-K)(1+|x|/t)^(-A).

Take r copies at centers ell D e_1 with D=2^ceil(1/epsilon). For t<=D/C_0 and y in B, all other clusters at x=ell D e_1+t y have total envelope <=C_A t^(-d-K)sum_(h!=0)(1+|h|D/t)^(-A), as small as desired with C_0 fixed. The disjoint translated tB give, after multiplication by t^(-s tau), a lower contribution c r t^(-epsilon tau) per dyadic scale. There are Theta(1/epsilon) dyadic t in [T,D/C_0], all with t^(-epsilon tau)>=c. Hence B^tau>=c r/epsilon. Hardy pth subadditivity gives H_p^p<=Cr/epsilon. The quotient is >=c(r/epsilon)^(1/tau-1/p)=c(r/epsilon)^(s/d). Taking r=floor(n/(K+1))>=n/(2(K+1)) proves part 1 for every budget. This independently reconstructs A93's stated theorem; its fixed-Hardy-norm convention and harmless leading-sign typo are the only qualifications. At fixed K the cluster size is minimal. ACCEPT mathematical proof; no external priority judgment or new original count.

## Part 2: above the resonance, minimal K+2 atoms

Let L=2^ceil(1/epsilon)>2(K+1). For j=0,...,K set

    w_j=1/prod_(0<=i<=K,i!=j)(j-i),
    a_j=L w_j/(L-j),     b=-L/prod_(i=0)^K(L-i),
    f_L=sum_(j=0)^K a_j g(.-j e_1)+b g(.-L e_1).

These are minus L times the Lagrange divided-difference weights on nodes 0,...,K,L, so all center moments through K vanish. More precisely M_j=sum_(i=0)^K a_i i^j=-b L^j for 0<=j<=K, |a_i|<=C, |b| asymp L^(-K), |M_K| asymp 1. This is the block of A18's critical-Hardy obstruction and A19's fixed-budget off-critical lower bound. Now gamma=K+epsilon and L^epsilon lies in [2,2^(1+epsilon)].

On |x|<=4L expand the near Gaussian translates to order K. Formula (2), |M_j|<=C L^(j-K) and (1+|x|)/L<=5 yield

    M_N f_L(x) <= C(1+|x|)^(-d-K)+C L^(-K)(1+|x-Le_1|)^(-d).        (3)

Indeed bounded near shifts in the order K+1 remainder only change constants. For |x|>4L expand all translates to order K; cancellation and sum |a_i| i^(K+1)+|b|L^(K+1)<=CL yield

    M_N f_L(x) <= C L (1+|x|)^(-d-K-1).                              (4)

The pth integrals in (3) are bounded by C[1+L^(p epsilon)/(p epsilon)] and C L^(-Kp)[1+L^(p(K+epsilon))/(p(K+epsilon))], respectively; both are O(1/epsilon), including K=0. In (4) the integral is O(L^(p epsilon)/(p(1-epsilon)))=O(1). Thus H_p^p<=C/epsilon uniformly. This proves admissibility directly.

For 1<=t<=L, Taylor expansion of the near cluster and (1) give the global bound

    |phi_t*f_L(x)| <= C_A t^(-d-K)[(1+|x|/t)^(-A)
                          +(t/L)^K (1+|x-Le_1|/t)^(-A)].             (5)

The lower moments have factors (t/L)^(K-j)<=1, and the shifted remainder is bounded using bounded near shifts. On the ball x=t y, y in B, the normalized t^(d+K) profile has leading term (-1)^K M_K partial_1^K(phi*g_(1/t))(y)/K!; all lower moments contribute O(t/L), the near remainder O(1/t), the far atom O((t/L)^K(1+L/t)^(-A)) after taking t/L sufficiently small relative to B. Hence for T<=t<=eta L, with T large and eta>0 small fixed, its magnitude is bounded below by c>0.

Choose D=4L and F=sum_(ell=1)^r f_L(.-ell D e_1). All centers are integral and distinct (K<L and each block lies in an interval of length L). At x=ell D e_1+t y, y in B, for h!=ell and T<=t<=eta L, both distances to the hth near and far centers are >=c |h-ell|L after decreasing eta, and (5) bounds the total other-block contribution by C_A t^(-d-K)sum_(j>=1)(1+c j L/t)^(-A). For A>1 this is O(eta^A) times t^(-d-K), arbitrarily small. The translated tB are disjoint. Thus each eligible dyadic scale contributes at least c r t^(epsilon tau) to the Besov tau-power, and there are Theta(1/epsilon) such scales; t>=1 ensures each factor >=1. Consequently B^tau>=cr/epsilon and H_p^p<=Cr/epsilon by subadditivity. With r=floor(n/(K+2)) the quotient is >=c(n/epsilon)^(s/d). Since the sum is finite Schwartz with all moments through K zero, its Besov norm is finite as well: at coarse scales the first possible moment K+1 gives decay t^(epsilon-1), and at fine scales smoothness gives arbitrary positive powers of t. This completes the extension from above, even at K=0.

## Part 3: Lebesgue side

Let gamma=-epsilon, p=d/(d-epsilon)>1, and D=2^ceil(1/epsilon), F=sum_(ell=1)^n g(.-ell D e_1). The Gaussian envelope sum has uniformly bounded pointwise supremum for D>=1, independent of n; hence F^p<=C^(p-1)F and Lp^p<=Cn uniformly for p in the indicated compact interval. The nonzero LP profile phi*g_(1/t) has a fixed ball lower bound, and the same summable cross-cluster estimate as part 1 with K=0 gives Besov tau-power >=c n/epsilon on T<=t<=D/C_0. Taking roots yields n^(s/d) epsilon^(-1/tau). This is simultaneous sharp growth in atom budget and the lower-bound endpoint loss.

## Scope and next work

The proof is analytic; no finite numerical verification or Lean claim is made. It does not settle mixed-width lattice finiteness, the exact dependence on kappa, or the uniform nonresonant unrestricted-density exponent. The source formulations and open fronts remain in the dossier. Independent review of the new joint extensions requested; A93 review concerns the frozen exact proof and does not count as a new independent review of A18's original resonance counterexample.
