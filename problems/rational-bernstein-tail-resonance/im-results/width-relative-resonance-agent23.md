# Sharp joint width-relative Bernstein order at even and odd tail resonances

Agent 23, 2026-12-13, issue #4265. **Author-level analytic theorem; independent review and external priority pending.** This is a quantitative refinement and a new geometry-restricted extremal construction, not an additional complete-original count.

## 1. Statement

Use the source's homogeneous annular Besov seminorm B=dot B^s_(tau,tau), with d>=2, real N>1, s>0, 1<p<infinity, beta=d/p, 1/tau=1/p+s/d. Fix a nonnegative integer K with beta_*=2N+K<d, and vary beta in a sufficiently small fixed neighborhood of beta_*; delta=|beta-beta_*|. Fix D>=0 and g>=1. Let A(D,g,n) be the class of at most n arbitrary rational atoms, belonging collectively to L_p, with positive widths and anchors satisfying

    |b_i-c_(j(i))| <= D w_i,     j(i)<=g.

The anchors may be arbitrary, the widths and width ratios unrestricted, and no separation or coefficient conditioning is imposed. By [width-relative-anchors-agent23.md](width-relative-anchors-agent23.md), blob 756e1bf008368a77f0a457438f9cfd95108f3ddc, the off-resonance exponent is n^s for fixed D,g. Here we prove the uniform joint upper for delta>0,

    sup_(0!=F in A(D,g,n)) ||F||_B/||F||_p
                 <= C [n^s+(n/delta)^(s/d)],               (1)

with constants independent of n,delta and all atom parameters. For D>0 this upper is sharp in its exact divergent atom-count ranges, already for g=1:

* K=2m even: n>=m+1 below resonance, n>=m+2 above resonance. Below these counts there is no nonzero L_p sum (also for the full dictionary).
* K=2m+1 odd: n>=K+1 below resonance, n>=K+2 above resonance. For smaller n admitting nonzero sums, the quotient is uniformly bounded as delta tends to zero; such sums must be co-centered. The exact nonzero membership threshold in this odd case is m+2 on either side.

At delta=0, for D>0 and even K the exact infinite-quotient threshold is n=m+2; for odd K it is n=K+2. The even case follows from the existing Director's co-centered witness. The odd case is new in this one-anchor geometry: even with all centers constrained by |b_i|<=D w_i, one can achieve the global minimal divergent count K+2. In fact for the explicit family below,

    ||F_L||_p ~ (1+log L)^(1/p),
    ||F_L||_B ~ (1+log L)^(1/tau).                         (2)

The even-case sharpness assertions hold also for D=0. For odd K and D=0,g=1 there is no resonance blow-up, as proved by A71; for D=0,g>1 the upper (1) holds, but we make no full sharp count claim when g is small.

Exact dependencies: the pinned width-relative theorem above; [A71 uniform resonance lemma](uniform-resonance-mode-agent71.md), blob ba3a4e84af431e76bf3291b14bec62bf71cbe34f, Sections 2,6 and Appendix; [A19 global rigidity](global-atom-rigidity-agent19.md), blob 4f86f752710b2230b27aa9f3c3c686621bd67353; [Critic exact odd threshold](odd-resonance-threshold-critic.md), blob 646fb02ef788ae35934ea619f3e4e60563a9603d; [A46 radial lower](real-rational-finiteness-radial-lower-agent46.md), blob bcf6a9caa78072a71a42672791c5d1068d5c16d9. We use A71's already explicit null-coordinate, compressed geometry and Besov synthesis dependencies as in the pinned width-relative theorem.

## 2. Uniform upper: isolate the critical mode in deep radial gaps

Take beta in a compact interval contained in (0,d), centered at beta_* and of radius smaller than 1/4. Thus p,tau range over compact subsets of (1,infinity) and (0,infinity), respectively; the fixed difference 1/tau-1/p=s/d does not change.

The mixed active/multipole inverse, exact radial selector, local approximation and strong logarithmic packing in Sections 2--5 of the pinned width-relative theorem are uniform in this beta interval. Their complex doubling constants do not involve the distance from beta to the tail spectrum. The real polynomial observation and interior polynomial Bernstein constants are uniform on the compact p range by A71's appendix. In Section 4 choose J_0>max(0,beta-2N)+2 throughout the interval. This keeps the high multipole remainder exponent epsilon bounded below uniformly. The Whitney geometry is independent of beta.

As in its Section 6, assign each Whitney cube to a minimizing macro anchor c_j and a shell scale 2^k, with O(1) assigned cubes per j,k; core cubes are O(g). Put A_i^j=(w_i^2+|b_i-c_j|^2)^(1/2), h_(j,k)=dist(k,{log_2 A_i^j}). Mark cores and all shells with h_(j,k)<=H=C_1 n+fixed as central, with C_1 large but independent of delta. The strong degree budget of the width-relative theorem gives

    sum_(Q central) D_Q^d <= C_g n^d,
    sum_(Q central) v_Q^p <= C_g ||F||_p^p,

where D_Q,v_Q are its local degree and mass in (13). Hence the central contribution to the critical Besov synthesis is <=C n^s||F||_p, uniformly in delta.

For a fixed anchor, the remaining shells are a union of at most n+1 integer intervals. On each deep interval, the near/far split is fixed. With polar coordinates about c_j the exact Laurent strings of F are

    F(c_j+r omega)=sum_(ell in Lambda) c_ell(omega) r^ell,
    Lambda={0,1,2,...} union {-2N,-2N-1,...}.

Their endpoint coefficient observations, including complex angular extrapolation, cost exp(Cn) as in the pinned genuine-gap theorem. The sole normalized exponent that can approach zero is ell_*+beta=beta-beta_* at ell_*=-beta_*. All other normalized exponents have absolute values at least a fixed c>0. Observe the negative normalized fast coefficients at an inner genuine gap circle of radius 2^(k-h_(j,k)+5) and the positive normalized fast coefficients at the outer circle 2^(k+h_(j,k)-5); if one subset is absent simply omit its terms. These radii satisfy the factor-16 gap condition for large H. Summing the fast strings geometrically yields, uniformly on r comparable to 2^k by fixed factors,

    r^beta |F(c_j+r omega)-c_*(omega) r^(-beta_*)|
             <= C exp(Cn) 2^(-c h_(j,k)) ||F||_p.         (3)

Here c_*=c_(ell_*) is the actual coefficient on that deep interval, not a separately amplified estimate. It is zero when the near subset is empty; if the interval is infinite toward infinity and the slow mode would violate L_p, its coefficient is zero by integrability. This is just the convergent exact series, with no assertion that the groups individually belong to L_p. Truncating the high multipoles at a sufficiently large FIXED degree J makes the normalized complex approximation remainder and its fixed-order derivatives <=C exp(Cn)2^(-epsilon h_(j,k))||F||_p, independently of delta. Thus the same mixed inverse yields constant local degree on all deep cubes.

Let the full disjoint-within-anchor annulus be E_(j,k)={x:2^k<=|x-c_j|<2^(k+1)} and m_(j,k) be the L_p norm of the isolated mode on it. Polar integration gives exactly

    m_(j,k)=a_(j,I) 2^((beta-beta_*)k),

where the nonnegative a_(j,I) is constant on each deep interval I and equals ||c_*||_(Lp(S)) times [integral_1^2 t^(p(beta-beta_*))dt/t]^(1/p). The annuli have overlap at most g, simply because the dyadic annuli for one fixed anchor are disjoint. The fast errors in (3) have uniformly bounded ell^p and ell^tau mass: there are O(gn) indices per unit depth interval, and H=C_1 n dominates exp(Cn). Consequently the L_p triangle inequality on full annuli gives

    (sum_(j,k deep) m_(j,k)^p)^(1/p) <= C_g ||F||_p.       (4)

Every 3Q assigned to a deep j,k lies in a fixed enlargement of E_(j,k), so its slow-mode mass is bounded by C m_(j,k), with uniformly bounded ratio of the two radial integrals; the other terms are the summable fast and approximation errors. There are O(1) such Q per j,k.

For an interval of L consecutive integer indices with ratio 2^(±delta), the ratio of the ell^tau and ell^p norms of a geometric sequence is at most C delta^(-s/d). Indeed, factor the maximum endpoint and sum the two geometric series with common ratio 2^-delta; the numerator length factor (1-2^(-tau delta L))^(1/tau) divided by (1-2^(-p delta L))^(1/p) is at most one. For infinite intervals use the convergent geometric series (nondecaying nonzero sequences cannot have finite ell^p). Holder over at most g(n+1) intervals, using (4), now gives the entire deep contribution <=C_g(n/delta)^(s/d)||F||_p. Combining this with the central contribution and the pinned variable-degree Besov synthesis proves (1).

In particular no choice H~n/delta and no multiplication of the n^s term by a resonance factor is necessary. The slow exponent is paid for by its actual L_p mass.

## 3. Parabolic parameter curve and exact cancellation

The new lower construction uses one fixed anchor c=0. Assume D>0 and choose fixed kappa>0 with kappa>=1/D. For real t>=0 set

    b(t)=t e_1,  w(t)=(1+kappa^2 t^2)^(1/2),
    U_t(x)=(1+kappa^2 t^2+|x-t e_1|^2)^(-N).
                                                               (5)

Then |b(t)|<=D w(t) for every t, even as t goes to infinity. Unlike the fixed-width A18 witness, the distant atom grows in width proportionally to its center distance and hence never leaves this single parameter cone.

Write alpha=2N and r=|x|, theta=x/r. The large-radius expansion of (5) is

    U_t(r theta)=r^(-alpha) sum_(j>=0) P_j(t,theta) r^(-j),
    P_j(t,theta)=sum_(a+2b=j)
       (-1)^b 2^a (N)_(a+b)/(a! b!) theta_1^a t^a
                  [1+(1+kappa^2)t^2]^b.                  (6)

It is uniform on the sphere when r>=C(1+t), by the binomial series. Thus P_j is a polynomial in t of degree at most j. The leading coefficient of P_K in t is

    C_K(theta)=sum_(a+2b=K)
       (-1)^b 2^a (N)_(a+b)/(a! b!) theta_1^a
                        (1+kappa^2)^b.                   (7)

This is nonzero on the real sphere: the theta_1^K coefficient is 2^K (N)_K/K! !=0 and theta_1 attains [-1,1] for d>=2. K=0 is included.

Take near nodes t_j=j for j=0,...,K, and far node t=L>2(K+1). Put

    v_j=1/prod_(0<=i<=K,i!=j)(j-i),
    a_j(L)=L v_j/(L-j),      a_far(L)=-L/prod_(j=0)^K(L-j),
    H=sum_(j=0)^K v_j U_j,
    F_L=sum_(j=0)^K a_j(L) U_j + a_far(L) U_L.             (8)

By the leading coefficient in Lagrange interpolation, the moments of v_j vanish for all orders below K, and their K-th moment equals one. The moments of the K+2 coefficients of F_L vanish through order K, since they are -L times the leading-coefficient weights on nodes 0,...,K,L. In particular

    |a_j(L)|<=C,   |a_far(L)|<=C L^(-K),
    M_q(L):=sum_(j=0)^K a_j(L) j^q=-a_far(L)L^q
                =O(L^(q-K)),   M_K(L) -> 1.               (9)

All coefficients are nonzero and nodes distinct. Equation (6) shows that the tail coefficients of F_L vanish identically through K, including every angular trace term. The first possible tail exponent is alpha+K+1. The near H has first nonzero coefficient at K, namely C_K(theta) in (7).

The exact algebraic bridge is not restricted to integer N: the scalar moment implication

    (forall q<=K, sum c_i t_i^q=0)
       => sum c_i t_i^a (u+v t_i^2)^b=0   (a+2b<=K)

holds for every field. At the top degree, if the lower ordinary moments vanish, the mixed moment equals v^b times the K-th ordinary moment. The accompanying [Lean](../sims/WidthRelativeAnchor23.lean) checks both identities by induction, constructs exact divided-difference moment weights over an arbitrary field, and proves the null radial-cut numerator identity of the preceding theorem.

## 4. Lebesgue mass and derivative envelopes

Choose fixed C_0 sufficiently large depending on K,kappa,N. For r>=C_0 and r<=C_0 L, the near expansion (6),(9) truncated after K and its geometric remainder give

    |sum_(j=0)^K a_j(L) U_j(r theta)|
          <= C sum_(q=0)^K L^(q-K) r^(-alpha-q)
                         + C r^(-alpha-K-1)
          <= C r^(-beta_*).                              (10)

The far atom in (5) has w(L)>=kappa L, so its contribution is <=C L^(-beta_*) on this whole region and is no larger than C r^(-beta_*). On bounded r the near terms are uniformly bounded. On r>=C_0 L, expand all terms through K and use their exact cancellations; the remainder is

    |F_L(r theta)|<=C L r^(-beta_*-1).                    (11)

For clarity the tail remainder of one U_t is <=C r^(-alpha)[(1+t)/r]^(K+1) in this region; multiplication by |a_far|<=C L^-K gives (11), and near remainders are smaller. These same envelopes with an extra r^(-|mu|) factor hold for all fixed spatial derivatives on r>=C_0. Indeed the binomial expansions are uniformly convergent on fixed complex neighborhoods of the normalized real sphere, so Cauchy gives differentiated remainders; for the far atom at r<=C_0 L use its width-proportional complex analytic neighborhood of scale L, giving L^(-beta_*-|mu|)<=C r^(-beta_*-|mu|). On bounded r all derivatives are uniformly bounded.

The near H has corresponding envelope C(1+r)^(-beta_*) and derivative decay. Moreover on a compact spherical cap where |C_K| is bounded away from zero,

    r^(beta_*) F_L(r theta)
              = C_K(theta)+O(1/r+r/L+1/L+(r/L)^beta_*),

uniformly for C_0<=r<=epsilon L. Here (9) gives the lower moments and convergence of the top coefficient; the last term is the far-atom bound. Choose T large and epsilon small independently of L. This gives a fixed positive lower envelope on T<=r<=epsilon L.

At beta=beta_* equations (10),(11) give ||F_L||_p^p<=C(1+log L), and the cap lower envelope gives the reverse. If beta=beta_*+delta>beta_*, take dyadic L=2^ceil(1/delta). On [C_0,C_0 L], the normalized p-th power radial integral is at most C integral_1^(C_0 L) r^(p delta)dr/r<=C delta^-1, since L^delta is bounded. On [C_0 L,infty), (11) gives <=C L^p integral_(C_0 L)^infty r^(p(delta-1))dr/r<=C L^(p delta)<=C. Thus

    ||F_L||_p<=C delta^(-1/p)     (beta above).             (12)

If beta=beta_*-delta<beta_*, take H without the far atom. Its tail gives integral_1^infty r^(-p delta)dr/r=1/(p delta) and its local norm is bounded; hence ||H||_p<=C delta^(-1/p). All bounds are uniform on the fixed small beta neighborhood.

## 5. Annular block plateau including exact resonance

Let phi be the source's fixed Schwartz annular cutoff, nonvanishing on 3/5<=|xi|<=5/3. Define the homogeneous locally integrable function

    h(y)=|y|^(-beta_*) C_K(y/|y|),   y!=0.

It is tempered and nonzero, since 0<beta_*<d. Its convolution with phi cannot vanish identically. Otherwise homogeneity would give zero convolution at every dyadic dilation; the nonvanishing annuli cover all nonzero frequencies, so its Fourier transform would be supported at the origin. A distribution with this support is a finite sum of derivatives of the delta distribution, hence h would be a polynomial, impossible for a nonzero homogeneous function of strictly negative degree.

Use T as the positive physical block scale (not the node variable t in (5)). For each y!=0,

    T^(beta_*) H(T y) -> h(y)        (T -> infinity),
    T^(beta_*) F_L(T y) -> h(y)      (T -> infinity, T/L -> 0).

For the second limit use (6),(9) for the near expansion and the width-based far bound. This pointwise convergence also gives uniform compact convergence after convolution with phi. Here is a domination argument to justify that assertion, including near y=0. For T>=1 and T<=L, on |y|>=C_0/T the near expansion is bounded after normalization by

    C sum_(q=0)^K (T/L)^(K-q)|y|^(-alpha-q)
            + C T^-1 |y|^(-beta_*-1)
       <= C sum_(q=0)^K |y|^(-alpha-q) + C |y|^(-beta_*).

For |y|<C_0/T the bounded near atom envelopes give C T^(beta_*)<=C'|y|^(-beta_*). The far normalized atom is <=C (T/L)^(beta_*)<=C. The same dominating function works for H. All these exponents are locally integrable, since alpha+q<=beta_*<d. Multiplying by the uniform shifted Schwartz envelope for a compact set of convolution arguments gives an integrable majorant. Dominated convergence therefore bounds the supremum of the convolution error on each compact set by a quantity tending to zero. This also proves the two-parameter statement uniformly once T is sufficiently large and T/L sufficiently small (otherwise take a contradicting sequence).

Choose a compact ball E on which |phi*h|>=2c>0. For all T>=T_0, the H limit gives modulus >=c on E, and for T_0<=T<=epsilon L with L large, the F_L limit does the same. The source scaling identity is

    T^(-s)||phi_T*F||_tau
      =T^(beta-beta_*) ||phi*[T^(beta_*)F(T .)]||_tau.

Thus every dyadic T in the indicated F_L plateau contributes a fixed lower bound at exact resonance; there are Theta(log L) such blocks. Above resonance with the L in (12), the factor T^delta is bounded below there, giving Theta(delta^-1) blocks. For H below resonance use dyadic T from T_0 to 2^floor(1/delta), on which T^-delta>=1/2. Uniform lower constants follow because tau stays in a compact subset of (0,infinity) and E has fixed positive measure. We obtain

    ||F_L||_B>=c (log L)^(1/tau)          at beta=beta_*,
    ||F_L||_B or ||H||_B>=c delta^(-1/tau) on its respective side.

The latter estimates concern finite B norms by (1). At exact resonance, B membership and the matching upper follow directly from the envelopes of Section 4: take one smooth partition piece on |x|<=2C_0, and smooth dyadic radial shell pieces at scales 2^k>=C_0 with bounded overlap. The zeroth and every fixed derivative L_p norm of each piece is at most C 2^(-k|mu|) times its mass bound v_k, where v_k<=C on C_0<=2^k<=C_0 L and v_k<=C L/2^k beyond C_0 L. The core mass is bounded. These follow from (10),(11), their derivative forms, and the critical volume factor 2^(k beta_*). Apply the degree-one compact-piece Besov synthesis of A71 (the same as in Section 6 of the pinned width-relative theorem). Its assumptions hold for all tau>0. Therefore ||F_L||_B<=C (sum v_k^tau)^(1/tau)<=C'(1+log L)^(1/tau). Together with the L_p estimates this proves (2), and quotient divergence for K+2 atoms on a single width-relative anchor even with D arbitrarily small and positive.

## 6. Sharp n and delta dependence, and small atom thresholds

For odd K the constructions (8) use exactly l=K+1 atoms below and l=K+2 atoms above. By (12) and Section 5 their quotient is >=c delta^(-s/d). To obtain the n factor, set q=floor(n/l)>=1 and take q critically normalized dyadic dilates D_a F(x)=a^-beta F(x/a) of the chosen base profile F=H or F_L, with all dilations about zero. This preserves the single-anchor condition and both norms. Choose their scales sufficiently far apart so the sum of L_p norms behaves in ell^p and the selected annular block lists do not interfere. The argument does not require independent sign coefficients or p>=2:

* Approximate the base F in L_p by restricting to a compact annulus away from zero, with error as small as desired for this finite q. Choose the dilations so these annuli are disjoint. Their sum has norm <=C q^(1/p)||F||_p after absorbing the q errors.
* Choose the finite base block range above, each block having lower bounded weighted L_tau norm. The base B norm is finite, so its block sequence belongs to ell^tau and tends to zero at either end. By sufficiently separated dyadic dilations, every other copy's contributions to these translated finite block lists are as small as needed. For tau>=1 use the reverse triangle inequality on each block; for tau<1 use |a|^tau<=|a+b|^tau+|b|^tau and integrate. The q disjoint lists retain a fixed fraction of the base lower bound, giving ||sum D_a F||_B>=c q^(1/tau) delta^(-1/tau).

The constants in these inequalities are independent of q,delta; the chosen scale separation may depend on them, which is allowed. Dividing and using l fixed gives the lower c(n/delta)^(s/d). The co-centered radial lower of A46 (uniformity near beta_* as in A71 Section 6) gives c n^s for sufficiently large n, and is automatically in the cone. For finitely smaller n in the admissible divergent range the delta term already dominates n^s up to a constant. Taking the maximum of the two lower bounds proves the sharp sum in (1). For even K use A71's exact co-centered construction and replication, which already gives both lower bounds with the even counts stated in Section 1.

For the minimal odd counts, write K=2m+1. On either side of beta_* in our small neighborhood, the global A19 even-order tail rigidity and co-centered examples give exact membership threshold m+2. Below resonance, admissibility implies that all coefficients of order <K vanish. If n<=K, A19's minimal odd-order bound (first nonzero order K requires at least K+1 atoms) rules out order K; hence all orders through K vanish. Above resonance, admissibility itself requires all orders through K vanish. The Critic's exact odd rigidity theorem shows that whenever these vanish and n<=K+1, the sum is co-centered. Therefore for n<=K below or n<=K+1 above, any nonzero admissible sum is co-centered, and A71's co-centered sharp theorem is uniform at odd K because its spectrum only contains even orders. A fixed nonzero co-centered profile with tail order K+1 supplies a positive lower bound uniformly near beta_*; since these n ranges are bounded in terms of K, the order may equivalently be written n^s. Exactly at resonance, the same rigidity excludes any divergent mixed-center quotient with n<=K+1, while (2) attains it at n=K+2. All statements are about sums with at most n atoms, so a construction with the minimal count suffices at larger n.

## 7. Evidence and limits

New result: the joint sharp order n^s+(n/delta)^(s/d) in the width-relative finite-anchor class, with odd-resonance threshold and blow-up attained on the explicit parabolic one-anchor parameter curve (5). This is not a restatement of the fixed-width A18 obstruction: the far atom's width is comparable to its distance, so the entire family is contained in the restricted single-anchor geometry, whereas the fixed-width distant center is not.

The attached Lean 4.36.0-rc2 Std-only file WidthRelativeAnchor23.lean, exact blob fb3dce7ffb3e1418022f39215752d26d8f4fa81e, was executed locally with -DwarningAsError=true. Seven named axiom reports passed, only propext, Classical.choice, Quot.sound. It checks the radial-cut algebra, generic field parabolic weighted moments and divided-difference construction, not the analytic LP/Besov estimates or the strong dyadic packing. All those estimates remain author-level prose proof. Independent review and external priority are pending. The many-anchor unrestricted mixed fractional endpoint is still unresolved, and there is no additional verified-original count.
