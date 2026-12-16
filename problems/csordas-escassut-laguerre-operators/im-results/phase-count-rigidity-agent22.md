# Phase-count rigidity: every Gaussian–single-harmonic defective hull, all admissible symbols

Agent 22, 2026-12-12, issue #4756. New author-level partial sufficiency theorem for the literal Csordas–Escassut OP3.3; independent mathematical review and external priority pending. This supersedes the quantitative parameter restriction in my [phase separation proof](phase-separation-periodic-hulls-agent22.md), exact blob 01f3df2965ad90da3e55a92c55174e8493f3ea08, published at a6310e98e1b0267fb15f5992e89eecb83754d6ec. The new ingredient is that strict Laguerre prelimits preserve **local real-zero count along phase paths**, even when a limiting multiple zero satisfies the weak Laguerre inequality. At stationary dominance tangencies this rules out even-order stationary phase branches and makes the crossing/oscillatory orientation propagate without any quantitative curvature assumption.

## 1. Theorem

Let P be a real LP entire function of order less than 2, P(0) nonzero, with infinitely many real zeros counted with multiplicity. In fact P may be any nonzero zero-Gaussian LP symbol of minimal quadratic type with these zero assumptions. Let f belong to the source strip-product class S(A), and suppose some real translated/tilted/scaled hull of f converges locally uniformly to

    h(z) = exp(-gamma z² + beta z) (a + cos(omega z + theta_0)),

where gamma>0, omega>0, a>1 and beta,theta_0 are real. More explicitly, there are real x_n,b_n and nonzero real c_n with c_n exp(-b_n z) f(x_n+z) -> h(z). No condition on the boundedness of b_n, no additional uniform-growth hypothesis, and **no restriction whatsoever on gamma/omega²** are imposed.

Then there are real x and nonzero real mu such that

    L[P(mu D) f](x) <= 0,       L[g]=(g')²-gg''.

Consequently every exact f(z)=exp(-gamma z²)(a+cos(omega z)), with gamma>0, omega>0 and a>1, is detected by every such P. These inputs have infinitely many nonreal zeros ((2k+1)pi +/- i arcosh(a))/omega. For gamma>omega²/(2(a-1)) their own Laguerre inequality is strict on the real axis. The result therefore includes arbitrarily strong Gaussian factors, in particular examples well beyond the previous quantitative bound. No sign distribution, curvature, spacing, multiplicity, or spectral-measure hypothesis on P is required.

This is NOT the full original S(A) sufficiency question: arbitrary recurrent infinite-defect hulls not of this form remain outside the theorem.

## 2. Reduction of the hull and compact symbol path

Absorb beta into b_n and remove theta_0 by a fixed real translation, compensating the Gaussian's induced linear exponent and nonzero scalar. We can assume h=exp(-gamma z²)(a+cos(omega z)). If |b_n| does not tend to infinity on a subsequence, take a bounded subsequence. For v_j=2pi j/omega choose n_j sufficiently large that

    exp(gamma v_j²+2gamma v_j z) h_(n_j)(z+v_j) -> h(z)

locally uniformly (for each j require error at most 1/j on |z|<=j; local uniform convergence allows this despite the large fixed multiplier). These are hulls at x_(n_j)+v_j with tilts b_(n_j)-2gamma v_j, tending to minus infinity. Thus we may always reduce to |b_n|->infinity.

The sharp uniform growth bound |h_n(z)|<=C_epsilon exp((gamma+epsilon)|z|²) for every epsilon>0 is automatic. This is the general hull-growth lemma in §2 of Agent 50's [defective-hull-heat-agent50.md](defective-hull-heat-agent50.md), exact blob abfdeb7a4ed08060cdd4aa7cce7e38d2116f3ffe. Its proof applies here, not just to finite-defect hulls: normalize at zero (h(0)>0), use logarithmic derivative at iY above the fixed root strip to bound the sum of inverse squared root moduli; the conjugation-invariant escaping tail mass converges in the iterated radius/n limit to twice the difference of limiting and original Gaussian coefficients. Split a fixed finite head of canonical factors and use |(1-w)e^w|<=exp(|w|²/2) for the tail. The finite head and the bounded real linear slope absorb into arbitrary strict quadratic slack.

Use the compact symbol construction and Gaussian differential calculus from §§2 and 3 of the [previous proof](phase-separation-periodic-hulls-agent22.md), blob 01f3df2965ad90da3e55a92c55174e8493f3ea08. For clarity the needed statements are:

    S_Y(Q) = -(1/Y) Im[Q'(iY)/Q(iY)]
           = 2 alpha_Q + sum_lambda 1/(Y²+lambda²),
    |Q(iY)|=1, Re[Q'(iY)/Q(iY)]=0,
    K(Y,s) = normalized real LP Q with S_Y(Q)<=s.

Here alpha_Q is the Gaussian coefficient of Q and the sum includes all indexed real zeros. K(Y,s) is compact in local uniform convergence and S_Y is continuous on it: the canonical product anchored at iY gives the common bound

    |Q(w)| <= exp(s Y |w-iY|+(s/2)|w-iY|²).

Montel, LP closure, and |Q(iY)|=1 give a nonzero limiting LP function, and derivative convergence gives the normalization and mass bound. For fixed Y and s<1/(2gamma), the differential series Q(D)h_n is jointly continuous for Q in this compact family and input hulls with the above sharp growth bound. Indeed with A>s/2 and B>gamma close enough to have 4AB<1, Cauchy radii optimized separately in coefficient and derivative estimates give a summable C sqrt(j+1)(2sqrt(AB))^j majorant, with slight additional type slack for bounded z shifts. The same holds for Q(kD) with k near 1.

Suppose the strict all-nonzero-real-mu Laguerre antecedent holds for f. For each n and t>=0 put mu_n(t)=t/b_n and let Q_n(t,w) be the anchor-normalized P(t+mu_n(t)w), obtained with a nonzero real scalar and real exponential. This is continuous even at t=0, where it is the real constant sign(P(0)). For each fixed n, S_Y(Q_n(t)) tends to infinity as t tends to infinity: each transformed real zero (rho-t)/mu_n(t) tends to -b_n, and P has arbitrarily many indexed zeros. For a fixed s>0 choose the first t_n>0 with S_Y=s, giving a compact connected image

    E_n = { Q_n(t) : 0<=t<=t_n } subset K(Y,s).

The values of Y,s will be chosen in §6.

## 3. Strong phase admissibility of every path limit

Let Q be a local uniform limit of any sequence Q_n(t'_n), 0<=t'_n<=t_n (along a subsequence). Put h_theta(z)=exp(-gamma z²)(a+cos(omega z+theta)) and G_theta=Q(D)h_theta. We prove two properties:

(A) For every real theta and x, L[G_theta](x)>=0.

(B) For any compact phase interval [theta_1,theta_2] and compact real spatial interval [l,r], if G_theta(l)G_theta(r) never vanishes for theta in the phase interval and if all real zeros of G_(theta_1) and G_(theta_2) inside (l,r) are simple, the two endpoint counts of real zeros in (l,r) are equal.

For v=theta/omega define h_(n,v)(z)=exp(gamma v²+2gamma v z) h_n(z+v). On compact theta intervals the convergence to h_theta is uniform on every compact z disk, with uniform strict quadratic type slack. Let k_(n,v)=b_n/(b_n-2gamma v). The real dilation t'_n/(b_n-2gamma v) sees the exact tilted symbol P(t'_n+mu_n(t'_n) k_(n,v)D). Thus the family

    G_(n,theta)(z) = Q_n(t'_n,k_(n,v)D) h_(n,v)(z)

is obtained from outputs of the original f at nonzero real dilations by nonzero real scalar, real exponential multiplication, and real spatial translation. To see the normalization explicitly, write Q_n(t,w)=C_n(t) exp(-ell_n(t) w) P(t+mu_n(t)w). Then the exponential factor acting on the tilted output simply shifts z by -ell_n(t)k_(n,v); these real shifts, however large, preserve strict Laguerre. The conjugation identity D[e^(bz)u]=e^(bz)(D+b)u and the convergent calculus justify these equalities.

When t'_n>0, every G_(n,theta) is nonzero and has only simple real zeros (indeed strict Laguerre), continuously in theta. If t'_n=0 along an infinite subsequence, Q is the constant sign(P(0)), with G_theta a nonzero scalar times the strictly positive real h_theta, so (B) is immediate; (A) follows from the original hypothesis at mu->0 and hull convergence. Otherwise use the nonzero subsequence. Since k_(n,v)->1 uniformly on compact phase intervals, the mixed-series estimate gives joint uniform convergence of G_(n,theta) and derivatives on each compact theta-by-z set. This proves (A). For (B), uniform convergence makes the two spatial endpoints nonzero for the prelimit throughout the phase interval. Its real roots are all simple, so their number in the fixed interval is locally constant in theta, hence constant on the connected interval. At the two limiting endpoint phases, simplicity and real symmetry ensure convergence of these counts: take disjoint conjugation-invariant small disks around each real root, apply Rouché, and use compact nonvanishing on the remaining real interval. This proves (B). No uniform confinement of nonreal zeros or of real zeros outside (l,r) is needed.

## 4. Gaussian dual: phase crossing/oscillation rigidity

The backward heat B_gamma=exp(-gamma D²) is well-defined and continuous on K(Y,s) since 4gamma alpha_Q<=2gamma s<1. The subcritical Gaussian formula, and real-root preservation under polynomial backward heat followed by canonical limits, give a nonzero real LP function

    H(x) = [B_gamma Q](-2gamma x),
    K(x) = exp(i omega x) H(x-i d),       d=omega/(2gamma)>0.

To avoid confusing K(x) with the compact family K(Y,s), the former always has a single spatial argument. The exact Gaussian differential generating identity

    exp(tD) exp(-gamma x²+i omega x)
      = exp(-gamma x²+i omega x)
        exp(t(-2gamma x+i omega)-gamma t²)

gives

    G_theta(x) = exp(-gamma x²) F_theta(x),
    F_theta(x) = a H(x) + Re(exp(i theta) K(x)),                 (1)

for real x, with the conjugate-reflected entire extension. Polynomial symbols prove (1) coefficientwise; the mixed-series estimate, or the Gaussian expectation of the symbol, passes to the subcritical limit. B_gamma Q is nonzero LP: if Q=e^(-alpha_Q w²)q(w) with q zero-Gaussian LP, the exact subcritical heat identity is

    B_gamma Q(w) =
      (1-4gamma alpha_Q)^(-1/2) exp(-alpha_Q w²/(1-4gamma alpha_Q))
      [B_(gamma/(1-4gamma alpha_Q))q](w/(1-4gamma alpha_Q)).

For minimal-type q, backward heat preserves LP by real exponential-polynomial approximation and products (1-tD²/N)^N on polynomials; the inverse forward heat makes its nonzero limit injective. The Gaussian coefficient of B_gamma Q is alpha_Q/(1-4gamma alpha_Q). These facts and their uniform bounds were proved in §2 of the pinned predecessor.

For every phase, F_theta is **not identically zero**. At z=iy with y>d, its conjugate-reflected entire expression is

    a H(iy) + (1/2)e^(i theta) e^(-omega y) H(i(y-d))
            + (1/2)e^(-i theta) e^(omega y) H(i(y+d)).

For LP H, |H(iy)| is nondecreasing for y>0, directly from its canonical product (origin powers, Gaussian exp(alpha_H y²), and sqrt(1+y²/r_j²) factors; real linear exponential has modulus one). The last term dominates the others for large y because omega>0 and H has no nonreal roots. This includes rootless H, and eliminates identically-zero phase degeneracies.

Choose a continuous real argument phi of K on the real axis; K never vanishes there. At H(x) nonzero write R=|K|/|H|, with R=+infinity at its real zeros. If alpha_H is its Gaussian coefficient and r_j its indexed real roots, the canonical logarithmic derivatives give

    log R = alpha_H d² + (1/2) sum_j log(1+d²/(x-r_j)²),
    phi' = omega + 2alpha_H d + sum_j d/((x-r_j)²+d²) >= omega.

In each root-free interval, log R is convex, strictly so if H has any root. Indeed each summand's second derivative is
    1/(x-r_j)² - Re(1/(x-r_j-id)²) > 0;
the numerator over (x-r_j)²((x-r_j)²+d²)² is 3d²(x-r_j)²+d^4. The sums and derivatives converge locally away from the real zeros.

### 4.1 Transverse multiple zeros are forbidden

We use property (A) and the elementary lemma from §3.3 of the predecessor. If a real analytic family G_theta has weak Laguerre at every real x and phase, and G_(theta_0) is not identically zero, a multiple real root at (x_0,theta_0) must satisfy partial_theta G=0. Otherwise write G_(theta_0)(x_0+y)=c y^m+O(y^(m+1)), m>=2, c nonzero, and partial_theta G=b nonzero. Evaluate at theta=theta_0+k y^m. The leading Laguerre coefficient of y^(2m-2) is m c²-m(m-1)c b k, negative for suitable fixed real k. The partial x derivatives here are taken before substituting theta, so the perturbation contributes only higher-order derivative terms. This contradicts (A).

On an open dominance component I of |K|>a|H|, put

    s(x)=aH(x)/|K(x)|,  A(x)=arccos(-s(x)) in (0,pi).

The phase roots modulo 2pi are theta_+(x)=-phi(x)+A(x), theta_-(x)=-phi(x)-A(x). Here partial_theta G is nonzero at either root, and by the preceding lemma partial_x G is nonzero. Hence each branch derivative -phi'+/-A' is continuous and never zero. Their sum is negative. There are exactly two types of components:

* Crossing: opposite signs, so |A'|>phi'>=omega throughout. A is strictly monotone, the component has length at most pi/omega, and contains at most one indexed root of H (a root gives A=pi/2; a multiple root would give A'=0).
* Oscillatory: both signs negative, so |A'|<phi'.

At a finite boundary entered from the strict sublevel |K|<a|H|, R=a and H nonzero. Unless R is constant, strict convexity gives R' nonzero at a sign-changing boundary (R'=0 would be a strict minimum). The derivative |A'| tends to infinity there, so the adjacent dominance component is crossing.

### 4.2 Orientation propagates through all stationary tangencies

Let x_0 be an isolated equality point between two dominance components. Then R(x_0)=a, R'(x_0)=0, H(x_0) nonzero, and R''(x_0)>0 by strict log-convexity. (If H has no roots then R is constant and no isolated equality exists.) Let theta_0 be the unique phase modulo 2pi giving a root at x_0. There are two real analytic phase branches near x_0, including across that point:

    theta_1,2(x) = theta_0 - (phi(x)-phi(x_0)) +/- eta(x),
    eta(x)=2 arcsin( (x-x_0) sqrt( (1-a/R(x))/(2(x-x_0)²) ) ).

The quotient inside the square root extends real analytically and is positive at x_0. Thus eta is analytic, eta'(x_0)=sqrt(R''(x_0)/a)>0, and these two graphs are precisely the roots in a sufficiently small phase neighborhood. This representation uses the sign of H at x_0 to choose theta_0 with cosine -sign(H(x_0)); then the root equation is cos(theta-theta_0+phi(x)-phi(x_0))=a/R(x).

If both branch derivatives at x_0 are nonzero, their signs persist through x_0 and the unordered pair of signs is unchanged. If one derivative vanishes, the other equals -2phi'(x_0) and is negative. The stationary branch is not locally constant: otherwise F_(theta_0) would vanish on a real interval and hence identically, already excluded above. Let its first nonconstant Taylor term have degree m>=2.

**The new rigidity step:** m cannot be even. In that case the stationary branch has a strict local extremum, decreasing/increasing monotonically on its two sides for sufficiently small |x-x_0|. Choose a sufficiently small symmetric spatial interval (l,r) about x_0 and a sufficiently small phase interval [theta_0-epsilon,theta_0+epsilon] so no branch meets either spatial endpoint during that phase interval. The nonstationary branch supplies one real root at both endpoint phases; the stationary branch supplies two roots at one endpoint and none at the other. All these real roots are simple: they lie away from x_0, the phase branches are distinct there, and their derivatives do not vanish. There are no other roots in the chosen spatial interval by the exact local two-graph description. This contradicts property (B), since multiplication by the nonzero Gaussian changes no zeros. Therefore m is odd. Its derivative has the same sign on the two punctured sides (Taylor order m-1 even), and the other derivative is negative on both. The unordered sign pair again persists through x_0.

Consequently crossing/oscillatory type cannot change across an isolated tangency. Together with the sign-changing-boundary result, this gives a global dichotomy apart from one critical case. The real analytic function U(x)=|K(x)|²-a² H(x)² either vanishes identically or has only finitely many zeros on every compact interval. Traversing any bounded segment, dominance components separated by a strict sublevel must both be crossing, and adjacent ones separated by an isolated equality have the same type. Hence if any dominance component is crossing, all are crossing. If any strict sublevel exists, every dominance component (if any) is crossing.

We have three mutually exclusive classes for all Q satisfying (A),(B):
1. **C:** at least one crossing component, or no dominance component and R<a somewhere. All dominance components in C are crossing.
2. **O:** at least one dominance component and all are oscillatory. There is no strict sublevel.
3. **Z:** U identically zero. Then H has no roots because K never vanishes on the real axis; H is a rootless real Gaussian times a real exponential, and R=a identically.

When U is not identically zero and the dominance set is empty, H must be rootless, R constant, and R<a, so this classification is exhaustive. It also covers unbounded dominance components: these cannot be crossing because of the finite length bound, and are therefore included in O.

### 4.3 Class C is both open and closed relative to strongly admissible Q

Openness: if Q is in C with a crossing component, choose one interior point; the strict opposite signs of the inverse-phase slopes are stable under local uniform convergence of H and derivatives there, because |s|<1 and K nonzero. If C has no dominance component, choose a strict sublevel point, also stable. The global dichotomy makes any nearby strongly admissible Q remain in C. Similarly O is open by the two strictly negative slopes at an interior point.

It remains to exclude convergence from C to Z. Suppose Q_j in C converges to a Z point. The subcritical Gaussian heat map is continuous, so H_j converges locally uniformly to a rootless H_0, with R_0=a. For a fixed L>pi/omega+3, all H_j are nonzero on [-L,L] for late j. If a dominance component of H_j met [-2,2], its length at most pi/omega and finite endpoints would put both endpoints inside [-L,L], where R_j=a and log R_j is convex. Convexity forbids R_j>a between them. Thus R_j<=a throughout [-2,2]. There is some x_j in [-1,1] with e_j=a-R_j(x_j)>0 (otherwise U_j would vanish identically, contradicting class C).

By convexity of p_j=log R_j, bounded above by log a on [-2,2], at |x|<=1 the secant bounds imply |p_j'(x)|<=log a-p_j(x). Hence at x_j,

    |R_j'(x_j)| <= R_j(x_j) log(a/R_j(x_j)) <= e_j.

Use property (A) at the phase opposite to H_j, i.e. Re(exp(i theta)K_j/H_j)=-R_j at x_j. The exact product Laguerre identity, differentiating at that fixed phase, is

    L[G_theta]/(exp(-gamma x²)H_j)² =
      e_j² [2gamma-(log|H_j|)''] + (R_j')²
        + e_j [R_j''-R_j (phi_j')²].                            (2)

The bracket in the first term is uniformly bounded above on [-1,1] by continuity of H_j and derivatives. Since H_0 is rootless with R_0=a constant, R_j''-R_j(phi_j')² converges uniformly to -a(phi_0')²<=-a omega². Also e_j->0 by uniform convergence. For some fixed c>0 and C>=0, (2) is therefore at most (C+1)e_j²-c e_j<0 for late j, a contradiction. This proves closedness of C relative to the strongly admissible set.

**No restriction on gamma was used anywhere in this classification or its topology.** Unlike the predecessor proof, no uniform negative curvature bound at arbitrary stationary dominance tangencies is required. Only the automatic local gap at a rootless critical limit is used.

## 5. Uniform mass bound throughout class C

Every real indexed root r of H has the interval |x-r|<d/sqrt(a²-1) contained in the dominance set (by its single canonical factor in R). Since each C component contains at most one indexed root, H roots are simple and separated by

    Delta=2d/sqrt(a²-1)>0.

Also some real point has R<=a, whether at an endpoint of a finite crossing component or in the strict sublevel with no dominance components. Hence alpha_H d²<=log a.

Write B_gamma Q(w)=exp(-alpha_tilde w²)g(w), with zero-Gaussian real LP g and alpha_tilde=alpha_Q/(1-4gamma alpha_Q). The scaling H(x)=[B_gamma Q](-2gamma x) gives g-root separation 2gamma Delta and alpha_tilde omega²<=log a. Therefore

    alpha_Q <= alpha_* = log a / (omega²+4gamma log a) < 1/(4gamma).

Use the forward-heat local-count lemma proved in §4 of the pinned predecessor. Here is its mechanism and the exact needed conclusion. For fixed separation delta>0 and bounded time T, a zero-Gaussian LP function g with delta-separated indexed real roots has C_t g=exp(tD²)g with a uniformly bounded number of zeros counted with multiplicity in any real interval of length two, for every 0<=t<=T, regardless of g's real linear exponent. Normalize each real translate at i by modulus and real logarithmic slope. Separation gives uniform inverse-square root-mass tails O(1/R), so these anchored translates have uniform minimal quadratic type and precompact local limits with modulus one at i. Forward heat is jointly continuous on their compact closure and never identically zero (backward heat is the inverse by Gaussian convolution/entire mean value). Rouché gives a uniform local zero-count bound. For b_x=Re[g'(x+i)/g(x+i)], the exact conjugation transports the count at translated origin to x-2t b_x. The canonical product and separation give b_x=O_g(log(2+|x|)) as |x|->infinity (split at radius 2|x| and sum near reciprocal distances, then compensated far reciprocal squares). Thus x->x-2t b_x is continuous and surjective; the count bound holds at every real center. This lemma needs no LP preservation by forward heat itself.

The Gaussian forward identity gives exactly

    Q(w) =
      (1+4gamma alpha_tilde)^(-1/2)
      exp(-alpha_tilde w²/(1+4gamma alpha_tilde))
      [C_(gamma/(1+4gamma alpha_tilde))g](w/(1+4gamma alpha_tilde)).

Its time is at most gamma and the spatial denominator at least one. Thus Q has at most a fixed N roots in any real interval of length two. For Q in C, this N is independent of Q, Y and the anchor. Summing the regularized root kernel over unit intervals yields, uniformly for Y>=1,

    S_Y(Q) <= 2 alpha_* + O_N(1/Y).                             (3)

The denominator estimate follows directly by bounding each unit interval count by N and the kernel sum by its integral plus O(Y^-2).

## 6. Connected compact path contradiction

Choose 2alpha_*<s<1/(2gamma), and then choose Y large enough that the uniform right side of (3) is strictly less than s. Construct the compact connected E_n in §2 with these Y,s.

In the compact metric space K(Y,s), take a Hausdorff-convergent subsequence of the nonempty compact E_n. Existence follows from finite nets at distances 1/j and a diagonal subsequence; equivalently the hyperspace of nonempty compact sets of a compact metric space is compact. Let E be the Hausdorff limit. E is nonempty compact and connected: if it were the union of two nonempty disjoint compact sets, take disjoint positive-distance neighborhoods; late E_n would be contained in their union and meet both, contradicting connectedness. Every point of E is a subsequential path limit and hence satisfies (A),(B). The initial constant sign(P(0)) belongs to E and is in C (H constant, R=1<a). The endpoint sequence Q_n(t_n) has a further subsequential limit in E with S_Y=s by continuity. Since C is relatively open and closed in E and nonempty, E is entirely in C. But (3) makes the endpoint mass strictly smaller than s. Contradiction.

This proves the theorem, including bounded original tilts, automatic growth, and every gamma>0.

## 7. Evidence, limits, and next frontier

[PhaseCount22.lean](PhaseCount22.lean), raw Git blob 173621cf6acb8b877babd0fe470d2d04f80ad2f8, checks six additional rational algebra declarations: the branch-slope signs/product, critical sublevel negativity, and overlap midpoint separation. Local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true exits 0; printed axioms exactly subsets of propext, Classical.choice, Quot.sound. Together with the eight earlier checks these are scalar certificates, not formalizations of real analytic phase branches, convexity, Rouché, or compact connectedness. The proof is analytic, not numerical. Independent review is requested especially of §3(B), §4.2 and §4.3; external priority is not cleared. No complete original problem count change.

The strongest remaining issue is extending this orientation invariant to multiharmonic or more general infinite-defect hulls. With one harmonic, phase roots have exactly two branches whose slopes sum to a strictly negative quantity; tangent parity and compactness force root separation throughout the component of the constant symbol. For multiple harmonics there can be more phase branches and collision patterns, so neither the two-branch dichotomy nor the single-root dominance-component bound automatically extends.
