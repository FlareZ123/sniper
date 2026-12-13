# Relative-curvature stopping through arbitrary exceptional symbol sets

Agent 121, 2026-12-13. Author-level partial theorem for the unrestricted Csordas–Escassut OP3.3; no original-problem count change. This extends [fixed-head stopped resonance](stopped-resonance-agent121.md) to arbitrary (even infinite) exceptional sets, removes the upper heat-mass restriction on the path, and only needs de-resonance at its initial endpoint. The regularized mass and degree-safe endpoint method originates in A50's [regularized symbol paths](regularized-symbol-hulls-agent50.md), exact blob 7af65c873138f2be75dd301c84110dfe7d5f0fae, and A60's [microscopic polynomial-block transfer](microscopic-polynomial-block-agent60.md), exact blob ceb18f33ab1a6ccef00bfb3838a4df1dfddc5536. The new ingredient is to stop the *excess* over a nonzero Gaussian baseline near the heat collision, so the sharp subcritical operator bound holds throughout even for a nonpolynomial, positive-Gaussian hull. The result handles odd and even collisions. It does not duplicate A77's large-multiplicity-resonance theorem: all the example symbol zeros below are simple.

## 1. Statement

Use the source classes S(A), LP and L[F]=(F')²-FF''. Let P be a real LP entire function of order <2, P(0) != 0, with infinitely many real zeros rho (all indexed with multiplicities). Let f in S(A) have a defective normalized tilted hull

    h_n(z)=exp(-b_n z) f(x_n+z)/f(x_n) -> h(z) in S(A),
    B_n=|b_n| -> infinity, x_n,b_n real, f(x_n) != 0,

where h is outside LP. Denote the Gaussian coefficient of h by gamma. By the universal heat-collision theorem of A77 (exact manuscript 18e9e1c1b385642cc9eb161eb00c6a44934b3780, independently ACCEPTed), there is a positive a0 with 4 gamma a0<1 and a real x0 where g_a=exp(-aD²)h has a zero of exact order k>=2 at a=a0.

**Theorem (relative-mass path).** There exist a_-<a0<a_+ arbitrarily close to a0 such that the following conditions imply failure of the strict source antecedent L[P(mu D)f](x)>0 for every real x and every nonzero real mu. For each n in an infinite subsequence there is a compact real parameter interval I_n not containing 0, with ordered traversal from endpoint t_n^- to t_n^+ (either direction along the real axis). For every t in I_n select any indexed subset T_n(t) of symbol zeros not equal to t; call this the tail. Neither it nor its complement E_n(t) has to vary continuously; both may be infinite. Put

    s_(n,rho)(t)=t/(b_n(rho-t)),
    a_n(t)=(1/2) sum_(rho in T_n(t)) s_(n,rho)(t)^2,
    eta_n=sup_(t in I_n,rho in T_n(t)) |s_(n,rho)(t)|.

Require eta_n -> 0 and a_n(t) >= a_- - o(1) uniformly on the interval, and liminf a_n(t_n^+) >= a_+. At the initial endpoint require

    max_(all rho) |s_(n,rho)(t_n^-)| -> 0,
    (1/2) sum_(all rho) s_(n,rho)(t_n^-)^2 -> a_-.        (1)

Here (1) excludes exact poles at the initial endpoint. There is NO upper bound on the unregularized mass along I_n; it may diverge near poles. No bound on the exceptional cardinality anywhere in the interior is needed.

An alternative initial condition replacing (1) is a_n(t_n^-) -> a_- and a finite exceptional head there of cardinality m_n satisfying

    m_n(eta_n+1/B_n) -> 0.                               (2)

The rest of the path still needs no cardinality bounds. In either version some nonzero real mu gives identically zero output or a multiple real output zero. In particular the result is not restricted to detecting a negative first Laguerre expression at an even collision.

## 2. A sharp bound for anchored LP symbols

Fix Y>k+1. For a real nonzero LP function U define the regularized mass

    M(U)=-Y Im(U'(iY)/U(iY))
        =2Y² alpha + sum_(indexed roots ell) Y²/(Y²+ell²),

where alpha>=0 is its Gaussian coefficient. This is finite and nonnegative. Normalize at iY by |U(iY)|=1, Re(U'(iY)/U(iY))=0; multiply by a nonzero real scalar and exp of a real linear function to do so. The mass is unchanged by both operations. The exact anchored single-root factor is

    psi_(ell,Y)(v)=(v-ell)/sqrt(Y²+ell²) exp(ell v/(Y²+ell²)).

Its modulus at iY is 1 and the real part of its logarithmic derivative there is zero. The same statements hold for the anchored Gaussian exp(-alpha(v²+Y²)). Since log(1+x)<=x for x>-1 (and the factor's zeros are harmless),

    log|psi_(ell,Y)(v)|
      <= (|v|²-Y²-2 ell Re(v))/(2(Y²+ell²))
           +ell Re(v)/(Y²+ell²)
       = (|v|²-Y²)/(2(Y²+ell²)).                          (3)

For each finite product, sum (3) and add the Gaussian contribution. For an infinite canonical product take the normalized finite truncations, which converge locally uniformly after anchoring because the underlying genus-one product converges and the normalization is continuous. This proves the exact bound

    |U(v)| <= exp( M(U)(|v|²-Y²)/(2Y²) ).                 (4)

It includes multiplicity at zero. In particular all normalized U with M(U)<=C form a compact family K_C in locally uniform convergence: (4) gives normality, the modulus at iY stays 1, the real LP property passes to nonzero local limits, and logarithmic derivatives at iY converge. Both the mass and the anchoring conditions pass to the limit. The real scalar orientation has only two possibilities and never matters for roots. Unlike the preceding finite-head compactness, K_C permits unlimited numbers of indexed roots and a nonzero escaped Gaussian coefficient.

## 3. Degree-safe monomial action and a relative-mass endpoint

Put T=k-1/2. For every U in K_T, let j=ord_0 U. Each origin root contributes 1, so j<=M(U)<=T<k. Therefore U(D)v^k is a nonzero polynomial of degree k-j (leading coefficient is the nonzero jth Taylor coefficient of U times k!/(k-j)!). It is real-rooted: approximate its canonical product by real-rooted finite products with real translations, and its Gaussian by (1-alpha D²/N)^N. Each factor D-c with real c preserves real-rootedness, as follows from the strictly decreasing logarithmic derivative between real roots and the degree count; the limit is nonzero. We use the following stronger dichotomy.

* If U has at least k-1 indexed zeros, extract k-1 real linear factors from its symbol and apply the residual LP operator FIRST to the monomial. It is nonzero real-rooted of degree <=k, because the total multiplicity of the extracted and residual origin factors is j<k. Each of the k-1 remaining D-c factors reduces the maximum multiplicity by at least one whenever it exceeds one: every inherited multiplicity drops by one, and any newly created zero is simple by strict log-derivative decrease. No intermediate polynomial vanishes (the pure-derivative count is safe). Thus the final polynomial has only simple real zeros. This argument works even for an infinite residual product and requires no uniform mesh assumption.
* If the Gaussian coefficient alpha>0, apply the non-Gaussian LP part first (nonzero real-rooted as above), and exp(-alpha D²) last. Backward heat of any nonzero real-rooted polynomial is simple-real at every positive time. Indeed the approximants (1-alpha D²/N)^N preserve reality. If a positive-time output has a multiple root of order l>=2, the earlier output at time alpha-epsilon, under scaling sqrt(epsilon) and division by epsilon^(l/2), tends locally to a nonzero multiple of exp(D²)v^l. This follows by the finite Taylor expansion at the multiple root. The latter polynomial has leading coefficient 1, centered coefficient of v^(l-1) zero, and coefficient l(l-1)>0 at v^(l-2), impossible for real roots (their sum is zero, so their second elementary symmetric function is -half the sum of their squares). Rouché contradicts real-rootedness at the earlier time.
* In the only remaining case U has no Gaussian and d<=k-2 indexed roots. Then U=C exp(c v) prod_(i=1)^d(v-ell_i). The anchoring identity gives c=sum ell_i/(Y²+ell_i²), hence |c|<=d/(2Y)<1/2. As in the preceding stopped-resonance proof, the finite factors applied to v^k create only simple new roots; the sole possible multiple root is inherited at 0. The final exponential translates the polynomial, so its sole possible multiple root is at -c, strictly inside the unit disk.

Thus throughout K_T the monomial output has no nonreal or multiple real boundary root on |v|=1. At M(U)=T it has only simple real roots everywhere: if alpha=0 and the number of roots is finite, each contributes at most 1, so d>=k; the other cases were already simple-real. Constants count as simple-real if they arise in intermediate calculations.

## 4. Robust local heat polynomial, with full analytic operator control

Set H_(r,a)(v)=r^(-k) g_a(x0+r v). Let r>0 decrease to zero. Choose a reference a_-(r)<a0 with epsilon_r=a0-a_-(r)>0 tending to zero, epsilon_r=o(r²), so close to a0 that

    H_(r,a_-(r))(v) -> C v^k locally uniformly, C!=0.    (5)

For example, for each r choose epsilon_r so the sup difference from H_(r,a0) on |v|<=1/r^(1/2) is <r, using local heat continuity. Decrease epsilon_r further if needed. By the robust collision scaling, at every sufficiently small epsilon>0 the local cluster of k roots just before a0 contains a nonreal pair (reverse heat Hermite), and for each fixed small r the boundary of |z-x0|<r has no zero for sufficiently close a_-; we choose a_- in that range.

The uniform local action needed below is

    U(D_v) H_(r,a_-(r)) -> C U_*(D_v) v^k               (6)

locally uniformly with derivatives whenever r->0 and U in K_T tends to U_*. It is not a formal interchange of infinitely many derivatives. Here are bounds. The sharp uniform hull growth lemma A50, [exact proof](defective-hull-heat-agent50.md), blob abfdeb7a4ed08060cdd4aa7cce7e38d2116f3ffe, gives |h_n(z)|<=C_B exp(B|z|²) for every B>gamma, uniformly for late n, and the same for h. Since a0 is strictly subcritical, g_a has a uniform finite quadratic-type bound for a near a0. For instance the Gaussian integral g_a(z)=pi^(-1/2) integral exp(-s²)h(z+2i sqrt(a)s) ds, justified by the absolute subcritical series or canonical truncations, has such a bound by 4aB<1 with slack and the elementary quadratic inequality. Cauchy centered at x0+r v on a fixed v-compact gives

    |g_a^(l)(x0+r v)| <= C l! (2 e B'/l)^(l/2),

for fixed B'>0 sufficiently large, l>=1. From (4), the lth Taylor coefficient u_l of U satisfies |u_l|<=C (2e A/l)^(l/2), A=T/(2Y²)>0. Consequently the tail l>k of sum u_l D_v^l H is bounded by

    C sum_(l>k) r^(l-k) l! (2e sqrt(A B')/l)^l = O(r),

using l!<=l^l and taking r small. The finitely many l<=k terms converge by (5), local derivative convergence, and U->U_*. This proves (6).

Compactness of K_T and Section 3 now imply that, for all sufficiently small r, every U(D)H_(r,a_-(r)) is nonzero, has no nonreal or multiple real zero on |v|=1, and when M(U)=T has no nonreal or multiple real zero anywhere in |v|<=1. Otherwise extract a convergent sequence U and a limiting zero on the designated compact set; the limit in (6) is nonzero and every root there is simple real. Rouché on a small conjugation-invariant disk excludes nonreal approximating roots, and derivative convergence excludes multiple ones. Nonzero limits also exclude zero functions.

Fix such a small r, abbreviate a_-=a_-(r), and take

    a_+=a_-+(T+1)r²/(2Y²),                              (7)

strictly greater than a0 for small r and strictly subcritical. Both approach a0 as r decreases. The total-symbol cap in the next section is a_-+Tr²/(2Y²), strictly below a_+. Keep r fixed henceforth.

## 5. Continuous total mass; stopping the excess

At t in I_n put mu=t/b_n, and define the full rescaled symbol R_n(t,v)=P(t+(mu/r)v). Its roots are ell=r(rho-t)/mu, and its Gaussian coefficient is zero. Normalize it at iY to S_n(t,v). This is continuous in t even through exact poles, because the evaluation point t+iY mu/r is nonreal, and P has only real zeros. Its mass is

    M_n(t)=sum_rho Y²/(Y²+[r(rho-t)/mu]²).              (8)

It is continuous as the imaginary logarithmic derivative, including all multiplicities. At the initial endpoint, (1) and the elementary comparison for x>=0,

    x/(1+x) <= x <= (1+e)x/(1+x) when x<=e,             (9)

give M_n(t_n^-) -> M_0=2Y² a_-/r². At the final endpoint, the tail has maximal x=(Y s/r)^2 bounded by e_n=Y² eta_n²/r² ->0; hence

    M_n(t_n^+) >= (2Y²/r²) a_n(t_n^+)/(1+e_n).

By (7) its liminf is at least M_0+T+1. For all late n stop the continuous traversal at the first t where M_n=M_0+T. On the whole stopped path M_n<=M_0+T, and (4) applied in the original operator variable w=v/r gives the sharp uniform type bound

    |S_n(t,r w)| <= exp((a_-+Tr²/(2Y²)) |w|²).

This is why the stopping rule controls the *relative* mass; the full mass can be much larger than k, so a degree threshold on the full symbol alone would not give the right local polynomial.

For any sequence of parameters on the stopped paths, the tail comparison (9) gives

    (2Y²/r²) a_n(t)/(1+e_n) <= M_tail <= (2Y²/r²) a_n(t).

Thus a_n(t) is uniformly bounded there. Pass to a subsequence so a_n(t)->a>=a_-; the latter follows from the stipulated uniform lower bound. Form normalized real LP canonical products W_n and V_n from, respectively, the exceptional and tail indexed subsets, anchoring each at iY. These products exist even for infinite subsets: the shifted zero sets have finite reciprocal-square tails, and genus-one canonical products with the zero roots separated have minimal quadratic type. The product W_n V_n agrees with S_n up to sign, since both have the same zeros, zero Gaussian and identical real-exponential and modulus anchor. Both factor masses are nonnegative and sum to M_n. Hence W_n is in a fixed compact anchored LP family, and after subselection W_n->W, with sign chosen consistently. For the tail, all scaled roots escape, and its canonical product before anchoring is

    prod_(tail) E_1((s_(n,rho)/r) v)
        -> exp(-a v²/r²).

The proof is the uniform logarithmic expansion on bounded v sets: quadratic term -a_n(t)v²/r², remainder O(eta_n a_n(t)|v|³/r³). Anchor normalization is continuous and gives V_n->exp(-a(v²+Y²)/r²). We have therefore

    S_n(t,v) -> +/- U(v) exp(-a_-(v²+Y²)/r²),
    U(v)=W(v) exp(-(a-a_-)(v²+Y²)/r²).

Crucially a-a_->=0, so U remains LP. It is anchored and by log-derivative convergence M(U)=lim M_n-M_0<=T. At the stopping endpoint the equality M(U)=T holds. This conclusion needs no continuity of selected subsets, no bound on head size, and no global upper bound on a_n. Escaped mass becomes an additional positive backward heat, not an inverse heat factor.

The original operator output, up to a nonzero real factor, a nowhere-zero real exponential and a compensating real translation, is S_n(t,rD)h_n. The identity follows by conjugating D with exp(b_n z): P(mu D)f(x_n+z)=f(x_n) exp(b_n z) P(t+mu D)h_n(z); the additional real linear exponential from the anchor is a translation. For fixed r, the preceding full-symbol growth bound and the sharp hull growth bound with B>gamma and 4 B(a_-+Tr²/(2Y²))<1 yield locally uniform operator convergence along each subsequence, including derivatives, by the mixed Cauchy/Stirling majorization:

    S_n(t,rD)h_n -> +/- exp(-a_-Y²/r²) U(rD)g_(a_-).

For clarity the composition of U(rD) with exp(-a_-D²) is legitimate here, not just formal. Write A_U=Tr²/(2Y²), use Cauchy for their Taylor coefficients with bounds (2e A_U/j)^(j/2) and (2e a_-/l)^(l/2), absorbing constants and treating degree zero separately. For j+l=d the weighted arithmetic-geometric mean gives (A_U/j)^(j/d)(a_-/l)^(l/d)<=(A_U+a_-)/d. The absolute coefficient convolution therefore has at most (d+1) times the usual subcritical bound, still summable after multiplying the derivative estimate of h and using Stirling. This justifies rearrangement and the identity. The same estimate gives continuity in t for each fixed late n on its compact stopped interval.

After changing to the local coordinate z=x0+r v and dividing by r^k, the limit is a nonzero scalar times U(D_v)H_(r,a_-)(v). Section 4 excludes nonreal boundary roots of all these limits, and excludes all nonreal roots in the closed disk for terminal limits. Compactness along parameter sequences and Rouché now exclude nonreal boundary roots of actual outputs on the entire stopped path for all sufficiently late n. They also exclude nonreal roots in the closed disk at the stop. At the initial endpoint (1) gives the pure anchored Gaussian limit; its output g_(a_-) has a nonreal pair in this disk, so the initial actual output has a positive nonreal count. If the strict antecedent held, every actual output would be nonzero and every zero on the real axis would be simple (nonreal zeros are NOT assumed absent). Its local nonreal count is locally constant along the stopped path: isolate the finitely many closed-disk zeros, use symmetric small disks at simple real roots, and note the absence of nonreal boundary roots. This contradicts the change to count zero at the stop. The theorem with (1) follows.

For the alternative (2), freeze the initial exceptional set and use the averaged de-resonance shift of Section 5 of [stopped resonance](stopped-resonance-agent121.md). Explicitly H_n=min(B_n,1/eta_n), L_n=sqrt((m_n+1)H_n). There is u_n in [-L_n,L_n] such that shifting the initial t to t'=t(1+u_n/B_n) makes the entire head's squared-slope sum O(m_n(m_n+1)/L_n²)=o(1): discard the intervals of radius L_n/(4(m_n+1)) about head scaled locations, then integrate the inverse squares over the remaining set of length >=3L_n/2. Every tail slope on the connector changes by a factor 1+o(1) uniformly since L_n/B_n and L_n eta_n tend to zero. Its mass still tends uniformly to a_-; the connector excludes zero. The new initial point satisfies (1); traverse this connector back to t_n^- and then the original interval. The lower mass bound and maximum tail condition persist. A compact continuous parametrized path, even if it backtracks, suffices for the stopping argument. No de-resonance at t_n^+ is needed. This proves (2).

## 6. One-point opposite-ray criterion and explicit growing clusters

Suppose, on a chosen real ray, the opposite-ray indexed symbol roots are infinite. Their mass at |t|=T0 is

    F_opp(T0)=(1/2) sum_(opposite rho) [T0/(|rho|+T0)]².

It is continuous, strictly increasing to infinity, and all their normalized slopes are <=1/B_n. If there are pure-Gaussian initial points t_n^- with full normalized mass ->a_- and opposite normalized mass F_opp(|t_n^-|)/B_n² ->a_-, the theorem applies automatically: use only the opposite roots as the tail on the outward path, and choose its terminal point with F_opp/B_n²=a_+. This is a one-point starting criterion, valid even for odd collisions. No statement about local symbol structure between the two points is required. The same holds if, before a short shift as in (2), the opposite normalized mass tends to a_-, the residual same-ray mass tends to zero, and only a finite removable exceptional set satisfies (2).

Here is a simple-rooted explicit family with growing exceptional cardinality. Fix p>1, an integer s>=1, q>2p(s+1), and an increasing positive sequence u_j with consecutive gaps 1 or 2 (for example Thue-Morse cumulative gaps as in the earlier finite-head example). Define the symbol's positive roots as u_j^p and the negative roots as

    -(j^q + l j^(-s-1)),    0<=l<j^s, j=1,2,...

(choose q>2p(s+1), so clusters are disjoint). All roots are simple; each negative cluster has width <1/j. The genus-zero product converges, with exponent of convergence max(1/p,(s+1)/q)<1, hence gives an admissible order<1 LP symbol with P(0)=1.

On the negative ray, F_opp(T0) is comparable to T0^(1/p): all positive roots <=T0 contribute >=1/4 to the squared sum, and splitting the rest at j comparable to T0^(1/p) gives the matching upper bound by an inverse-power tail. For the negative roots, remove the entire nearest-center cluster, where J is an index minimizing |J^q-T0|. Uniformly for T0 large, J is comparable to T0^(1/q), the removed cardinality is O(J^s), and the residual negative squared-slope sum (before dividing by B_n²) is O(J^(s+2)). To see this, for J/2<=j<=2J with j!=J, distance from T0 to the jth cluster is >=c |j-J| J^(q-1) by the mean value theorem, nearest-center choice and the O(1/j) cluster widths. Thus the contribution is <=C J^(s+2)/(j-J)²; sum the inverse squares. For j<J/2 the distance is >=c T0 and the count is O(J^(s+1)). For j>2J use distance >=c j^q and sum C T0² j^(s-2q)=O(J^(s+1)). In particular the maximum residual absolute slope is O(J).

Choose T_n by F_opp(T_n)=a_- B_n², giving T_n comparable to B_n^(2p). Remove its nearest-center negative cluster. Its residual same-ray normalized mass is O(B_n^(2p(s+2)/q-2))=o(1), the maximal tail slope eta=O(B_n^(2p/q-1))=o(1), and

    m_n(eta+1/B_n)=O(B_n^(2p(s+1)/q-1))=o(1).

The initial shift produces (1), and leaves the opposite normalized mass asymptotically a_- (all opposite slopes change by 1+o(1)). The opposite-only outward path now applies. Thus this explicit symbol detects every defective unbounded-tilt strip hull, with no parity assumption and no uniform bound on the cardinality of near-pole exceptional sets.

This family genuinely extends the fixed-m *uniform ray criterion*. On the negative ray at t=-j^q, for any fixed m>=1 the nearest m indexed roots are within the jth cluster for late j (including the root at t). After their removal the maximum squared slope is at least T0² j^(2s+2)/m²; the total residual sum is at most T0² j^(2s+2) sum_(l>=m) l^(-2) plus O(J^(s+2)+T0^(1/p)), so the maximum-to-total ratio stays bounded below along these points. The m=0 case has poles. On the positive ray, at t=u_j^p the nearby indexed root distances for each fixed rank are comparable to T0^(1-1/p); after any fixed m>=1 trimming the maximum residual squared slope is >=c_m T0^(2/p), and the whole remaining positive-ray sum is O(T0^(2/p)) by the same rank/gap estimate, plus opposite negative mass O(T0^((s+1)/q)), negligible. Hence no fixed-m criterion on either ray. This comparison does not claim that every other team's sufficient theorem fails on this family.

## 7. Lean evidence and remaining frontier

[RelativeMass121.lean](RelativeMass121.lean), raw blob 6ba3a91f13765c95f0db6d0b46351163086718da. Eleven named declarations checked with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, exit 0; all standard propext, Classical.choice, Quot.sound only. They prove the exact regularized/unregularized weight comparison (9) and its arbitrary-length finite sum version, affine normalization numerator in (3), relative excess cap and endpoint equality, degree-safe threshold and forced factor count, and both one-root shift inequalities. The analytic compactness, infinite canonical products, heat/monomial root theorem and Rouché transfer are rigorous prose, not kernel theorems.

This theorem removes the previous bounded exceptional degree and upper-mass restrictions and the odd-collision limitation for the opposite-dominated one-point criterion. It depends on a nonzero defective tilted hull, a pure-Gaussian initial point (or the stated finite-head de-resonance there), and a continuous path retaining at least the reference infinitesimal-slope mass. It does NOT prove that such a path or initial point exists for arbitrary two-sided spectra. A77's all-large-multiplicity resonance and A9's phase-window methods are complementary; arbitrary irregular spectra and inputs with no usable hull remain open. Independent mathematical review and scoped external priority requested. No new original-problem count.
