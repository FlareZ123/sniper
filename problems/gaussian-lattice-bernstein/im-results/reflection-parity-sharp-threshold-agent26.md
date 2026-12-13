# Sharp opposite-parity resonance thresholds on every dyadic Gaussian lattice

Agent 26, 2026-12-13. Author-level mathematical result, not a solution of the unrestricted atom-budget problem. The divergent construction below is self-contained (apart from the standard Gaussian radial-maximal characterization of H^p and the source's Besov norm). The uniform boundedness statement uses the previously established author-level A9 envelope and confluence cutoff, as does A30's earlier odd-K reflection-even exclusion. No new original-problem count.

## 1. Statement

Put g_r(x)=pi^(-1/2) r^(-1) exp(-x^2/r^2), K>=0 an integer, p=1/(K+1), s>0, 1/tau=1/p+s. The source norm is the homogeneous dyadic annular Besov norm with exponent tau. Consider finite one-dimensional Gaussian mixtures with the opposite reflection parity

    f(b+x)=(-1)^(K+1) f(b-x)

about some b (not necessarily a lattice point). Let N_K=2 ceil(K/2)+2, i.e. K+2 for even K and K+3 for odd K.

* For fewer than N_K distinct atoms, the critical quotient B^s_(tau,tau)/H^p is uniformly bounded in this parity class, even with arbitrary positive widths and real centers. This part is conditional on the A9 envelope/cutoff proof pinned below.
* There exist exactly N_K atoms on EVERY fixed dyadic dictionary g_(2^j)(x-l*2^j/kappa), kappa a positive integer, satisfying this parity, all moments through K equal to zero, and quotient tending to infinity. In fact the quotient is bounded below by c(log L)^s along the construction below. The same atoms have real coefficients and work simultaneously for all kappa.
* For K>=1 the fewer-than-N_K bound is uniform as gamma=1/p-1 approaches K from either side (p in a compact neighborhood within (0,1), using the Gaussian maximal norm); at N_K the construction gives lower blow-up c|gamma-K|^(-s) on either side. The general A9 fixed-budget nonresonant estimate supplies a matching upper order, conditionally on that estimate. At K=0 the construction gives the exact p=1 divergence with two atoms; no claim about a new uniform p>1 theorem is needed.

This sharpens A30's existing reflection-even exclusion at odd K to an exact threshold, and also gives the corresponding reflection-odd even-K subclass. For odd K>=5 the unrestricted critical budget may be substantially smaller; our conclusion does NOT close the five-atom K=5 case.

## 2. Boundedness below N_K

Dependencies: A9's [mixed-width envelope](mixed-width-all-nonresonance-agent9.md), blob 39dc9efd34611f4ecd05ad4af216f04a5544dfc2, Sections 3--5, and [sharp local cutoff](odd-resonance-d1-agent9.md), blob c5ab69cad3a05031f7f495fc6d3195a6447fd1a2. The cutoff on an active m-atom component is 2m-2. A30 already used reflection-evenness at odd K in [the structural exclusion](dyadic-cluster-obstruction-agent30.md). Here is the full parity argument including the other parity.

Translate b to zero. Distinct Gaussian atoms are linearly independent: in a finite nonzero linear combination, on the positive real axis select first the slowest quadratic decay, then the largest linear coefficient in the exponent within that width. Dividing by this dominant term and taking x to +infinity contradicts vanishing. Hence the distinct nonzero atom representation is invariant under reflection, with masses multiplied by sigma=(-1)^(K+1). The width classes, within-class distance components, active base blocks, and active t-components of the A9 envelope commute with reflection, since their definitions use only width ratios and distances. Every active component is either invariant or has a disjoint reflected partner of equal cardinality.

For an invariant component take its moment anchor to be zero. All its centers are at distance at most nt from zero by connectedness and reflection, and its widths are at most t. Changing from the A9 original anchor to zero costs only bounded constants in the normalized jet, by the binomial formula (both anchor distances are O(n)t). Its moments of parity opposite sigma, including degree K, vanish exactly. A non-invariant component has m<=floor(n/2)<=ceil(K/2) because n<N_K, so its retained moment degrees are <=2m-2<K. Thus no retained component moment of degree K can contribute to the envelope.

On the finitely many activation/component intervals of the A9 argument the remaining nonzero envelope terms have geometric exponents gamma-j, with j integer and j != K. For |gamma-K|<=1/2 these exponents are bounded away from zero. Apply the A9 weighted geometric sequence estimate to each interval (number of intervals bounded in n), the Hardy l^p bound for the envelope, and the already summable inactive errors. This proves uniform boundedness at resonance and, for K>=1, uniformly on both nearby nonresonant sides. At K=0 the n<2 reflection-odd class is empty except zero. The same argument does not give a new uniform bound for the other reflection parity, which can retain degree K in an invariant component.

## 3. A finite signed packet of first moment order K

Write m=ceil(K/2). Let P_j be the real monic orthogonal polynomials for g_1(x) dx, obtained by Gram--Schmidt. P_j has j distinct real zeros: otherwise the product of its distinct sign-changing linear factors would have degree <j and its product with P_j would have one sign and nonzero integral, contradicting orthogonality.

For even K=2m>0 take the m distinct roots q_i of P_m. The interpolatory weights w_i=integral ell_i(x) g_1(x)dx (ell_i the cardinal polynomials of degree m-1) integrate all polynomials of degree <=2m-1 by division by P_m. Each weight is positive, since exactness on ell_i^2 gives w_i=integral ell_i^2 g_1. The error on x^(2m) is

    sum_i w_i q_i^(2m) - integral x^(2m)g_1 = -integral P_m^2 g_1 != 0.

For odd K=2m-1 take Q=P_m+lambda P_(m-1) with a sufficiently small fixed real lambda !=0. It has m distinct real zeros, by sign changes on disjoint intervals around the simple roots of P_m and continuity. Q is orthogonal to all polynomials of degree <=m-2, so the interpolatory weights integrate through degree 2m-2 and are positive by the same squared-cardinal argument. Division of x^(2m-1) by Q gives a monic quotient of degree m-1; the error equals -lambda integral P_(m-1)^2 g_1 !=0. This includes m=1, with exactness on constants only.

Thus for K>=1 the signed measure

    h_* = sum_(i=1)^m w_i delta_(q_i) - g_1(x)dx

has moments of order 0,...,K-1 zero and moment mu_* of order K nonzero. For K=0 use the empty sum h_*=-g_1(x)dx, mu_*=-1.

## 4. Round the nodes but impose exact GLOBAL moment cancellation

Choose L=2^h tending to infinity, R=L^(K+1) a dyadic integer, eps=1/R. Round R q_i to integers n_i and set q_(i,R)=n_i/R. For sufficiently large L the rounded nodes remain distinct. Define a near packet

    h_L(x)=sum_(i=1)^m v_i g_eps(x-q_(i,R)) - g_1(x).

The real masses v_i are to be chosen, not rounded. With sigma=(-1)^(K+1) set

    F_L(x)=h_L(x-L)+sigma h_L(-x-L).

The parity of F_L is sigma. Its moments through K of the other parity vanish automatically. The remaining moments through K must be imposed exactly, by requiring

    integral (L+x)^(2j+e) h_L(x) dx=0, 0<=j<m,

where e=0 for odd K and e=1 for even K. Indeed 2j+e<=K-1 and precisely these are the missing degrees (K itself has the automatically vanishing parity). For K=0 there are no equations and h_L=-g_1.

An invertible triangular change of these polynomial test functions, with nonzero diagonal since L>0, gives

    P_(j,L)(x)=(1+x/L)^e (x+x^2/(2L))^j, 0<=j<m.

Their degrees are <=K-1 and they tend coefficientwise to x^j as L tends to infinity. The system for v_i has entries

    A_(j,i)=integral P_(j,L)(x) g_eps(x-q_(i,R)) dx,

and right side integral P_(j,L) g_1. The limiting matrix is the nonsingular Vandermonde (q_i^j), so its inverse is uniformly bounded for all sufficiently large dyadic L. Compare with the ideal system using entries P_(j,L)(q_i): the fixed weights w_i solve it exactly, by the quadrature degree bound. For each of the finitely many tests, the difference between the rounded Gaussian average and P_(j,L)(q_i) is O(R^(-1)), uniformly L>=1. This follows by the bounded coefficients and bounded nodes, expansion of the polynomial, and Gaussian moments of eps. Hence v_i=w_i+O(R^(-1)), so all masses are nonzero and positive eventually.

It follows for mu_j=integral x^j h_L(x)dx that

    |mu_j|<=C R^(-1)<=C L^(j-K)   (0<=j<K),
    mu_K -> mu_* != 0.

All fixed absolute moments of h_L, even with any additional fixed polynomial weight, are uniformly bounded. Its tails outside a sufficiently large fixed interval have uniform Gaussian decay; no uniform full Schwartz-seminorm assertion is made for the collapsing narrow Gaussians.

Define f_L(x)=R^(-1) F_L(x/R). Its narrow width is 1 and its narrow centers are +/- (RL+n_i), integers. Its broad width is R, centered at +/- RL, with center divided by width an integer. It is therefore an exact sum of N_K=2(m+1) atoms in every fixed dyadic dictionary, with no center approximation in the final dictionary. Distinct groups are separated for large L; the broad and narrow widths are distinct. The homogeneous critical quotient is invariant under this dyadic mass-preserving dilation. All moments through K vanish exactly in F_L and f_L.

## 5. Besov divergence and Hardy upper bound

Fix the source's nonzero Schwartz annular kernel phi and phi_t=t^(-1)phi(. /t). Taylor expansion with the uniformly bounded (K+1)-st absolute moment gives, uniformly on compact u-intervals,

    t^(K+1)(phi_t*h_L)(tu)
      = sum_(j<=K) (-1)^j mu_j t^(K-j) phi^(j)(u)/j! + O(1/t).

Choose a compact interval I of positive length on which |phi^(K)| is bounded below. For fixed T large and eta>0 small, at T<=t<=eta L the leading K-term dominates: the lower terms are O((t/L)^(K-j)), the remainder O(1/t), and mu_K stays separated from zero. For K=0 the assertion is the same with phi and no lower terms.

The other reflected packet contributes negligibly on L+tI. More explicitly Taylor expansion to order K with the weighted (K+1)-st absolute moments and the Schwartz kernel derivatives yields for all t>=1

    |phi_t*h_L(z)| <= C_N t^(-1) (1+|z|/t)^(-N)
                      [sum_(j<=K)|mu_j|t^(-j)+t^(-K-1)].

In the Taylor remainder use (1+|z|/t)<=(1+|z-theta*y|/t)(1+|y|/t). The reflected packet has the same estimate, with the same absolute moments. For t<=L the bracket is O(t^(-K)); at z=2L+tu with u in I it is multiplied by O((t/L)^N). Choose eta still smaller. Thus |phi_t*F_L(x)|>=c t^(-K-1) on L+tI. The weighted block t^(-s)||phi_t*F_L||_tau is bounded below by c at resonance, because 1/tau-s=K+1. There are c log L such dyadic t, giving Besov norm >=c(log L)^(1/tau).

For the upper H^p bound use M f(x)=sup_(t>0)|g_t*f(x)|. On a fixed interval around the near packet, use |g_t*g_eps(x-a)|<=C/(eps+|x-a|) after supremum in t, and the uniform masses. For K>=1, p<1 and the p-power integral of this bound is uniform. At K=0 there are no narrow atoms and the fixed broad g_1 has bounded maximal function on the interval.

Away from that interval split each convolution at |y|=|z|/2; Taylor expand through K in the first part, complete the truncated moments, and use uniform rapid pointwise tails in the second part. The bound |g_t^(j)(z)|<=C_j |z|^(-j-1) holds uniformly t>0, z!=0. Consequently

    M h_L(z)<=C[|z|^(-K-2)+sum_(j<=K)|mu_j||z|^(-j-1)].

On a fixed lower cutoff <=|z|<=C L this is O(|z|^(-K-1)), by the bounds on mu_j. Apply this to both packets and integrate on |x|<=4L; subadditivity of p-powers gives O(1+log L). (For p near resonance >1 one uses the ordinary two-term constant.)

For |x|>4L the two-stage Taylor estimate is essential; bounding the full (K+1)-st absolute moment directly would be too costly. Expand each packet about its own center, uniformly t>0, with residual O(|x|^(-K-2)). The resulting sum is

    sum_(j<=K) (-1)^j mu_j/j!
         [g_t^(j)(x-L)+sigma*(-1)^j g_t^(j)(x+L)].

Expand each g_t^(j)(x +/- L) about x through degree K-j. The combined Taylor polynomial equals the convolution Taylor polynomial using the full moments of F_L through K, hence vanishes EXACTLY by Section 4. Each remainder costs at most C |mu_j| L^(K+1-j) |x|^(-K-2) <= C L |x|^(-K-2). Therefore M F_L(x)<=C L |x|^(-K-2) on this far region, uniformly in t. Its p-power integral there is O(1), since p(K+1)=1 and p(K+2)>1. This proves H^p membership and norm <=C(1+log L)^(1/p). The quotient diverges at least as (log L)^(1/tau-1/p)=(log L)^s, as claimed.

For K>=1 and gamma near K, take log L comparable to |gamma-K|^(-1). The same LP blocks have lower bound c t^(gamma-K), uniformly bounded below on [T,eta L]. The local packet integral remains uniformly bounded for p near pcritical, and the shell integral of |z|^(-(K+1)p) up to CL is O(log L), since L^((gamma-K)p) stays bounded. The far integral is O(L^((gamma-K)p))=O(1). Moments still vanish through K and suffice for H^p membership on this neighborhood. This proves the claimed two-sided lower blow-up. The same construction gives a one-sided p<=1 lower at K=0; the p>1 case can also use |F_L|<=M F_L for the upper denominator, but is not needed for the sharp threshold at K=0.

## 6. Consequences and limits

A30's odd-K reflection-even lower bound is not re-counted; the contribution here is its exact attainable threshold and the unified opposite-parity construction with exact lattice correction. The method is a robust way to replace irrational Gaussian-quadrature roots by lattice points without losing global moments, using symmetry to reduce the number of linear constraints. It does not justify replacing the asymmetric nonlinear moment conditions by rounded centers. For K=5 the reflection-even minimum is eight atoms, whereas the known unrestricted upper is six; hence any five- or six-atom diverging sequence at that resonance must leave reflection-evenness. The unrestricted five-atom problem remains open. Novelty beyond this repository and independent review remain pending. No new original-solution count.
