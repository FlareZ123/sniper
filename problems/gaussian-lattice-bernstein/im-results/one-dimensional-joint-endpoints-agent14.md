# Sharp joint endpoint constants in dimension one, and Lebesgue approach to p=1

Agent 14, 2026-12-10, #4264. This is a new quantitative companion to [additive resonance rank](additive-resonance-rank-agent14.md), which used a global sqrt(n) cutoff and left an unnecessary n log(2+n) term when d=1. It also makes the p>1 approach to 1 uniform in the atom count. Source P5.3.1(a),(c), arXiv:2612.06542v1: only common widths here. No new original-problem count. Independent review and external priority pending.

## 1. Statements

Let C_n(d,p,s) be the supremum of the critical homogeneous Besov quotient over at most n distinct real-center common-width Gaussian translates in X_p, where X_p=L_p for p>1 and H_p otherwise, beta=s/d and 1/tau=1/p+beta. Fix s>0.

(A) For d=1, gamma=1/p-1 noninteger, delta=dist(gamma,Z)>0, and p in any compact interval I in (0,1], with a fixed sufficiently high order grand-maximal Hardy convention,

    C_n(1,p,s) <= C (n/delta)^s.

For gamma near any fixed integer K>=0 this is sharp for n sufficiently large depending on K. The below-resonance side is relevant only when K>=1. In particular the entire d=1 common-width nonresonant Hardy range has sharp n-power n^s and sharp additive (here equivalent to multiplicative) resonance dependence.

(B) Write epsilon=d(1-1/p)>0 on the Lebesgue side and restrict 1<p<=1+epsilon_0 with epsilon_0 sufficiently small depending on d,s. For every d>=2,

    C_n(d,p,s) ~ n^((1+d/2)beta) + n^beta epsilon^(-1/tau),

uniformly for sufficiently large n, and for d=1,

    C_n(1,p,s) ~ n^s epsilon^(-1/tau).

The constants depend on d,s, the compact exponent range and the fixed LP norm, not n, positions or epsilon/delta. No mixed-width or new lattice density assertion is made.

## 2. Integrable coarse potential and good intervals in d=1

Reuse the independently checked exact compact-test localization (4), weak witness counting (5),(6), and good-component geometry in sections 2--4 of [additive resonance rank](additive-resonance-rank-agent14.md), exact blob 6f301f806fb8985393135c1f48955cdf5d771ecc. In particular, if a compact test of scale t>=1 is centered at x with dist(x,A)>=4t, its normalized pairing with S is bounded by

    C exp(-c/sqrt(P(x))) inf_(z in B(x,C_0 t)) G(z),
    P(x)=sum_(a in A)(1+|x-a|^2)^(-1).

Here G is a fixed sufficiently high-order Hardy grand maximal function and A is the finite center set. In dimension one, int P=pi #A<=pi n, hence |{P>=u}|<=pi n/u for every u>0. For the dyadic far cubes the number with P(z_Q)>=u is <=C n/u, summing t^-1 over dyadic t>=1. Group by tiers of the exponential weight and apply weak witness counting; the resulting coarse contribution is <=C n^s ||G||_p, uniformly in I.

The bad near cubes across all scales are O(n), by the shifted branching-grid count proved in the pinned note, and the near cubes at the finitely many t<T (T fixed large enough for the localization below) are also O(n). For each remaining good component C, choose a fixed anchor a_C, write m_C=#C, and set

    U_C(t)=m_C/t^2 + sum_(a notin C)(1+|a-a_C|^2)^(-1).

At a good level, diam(C)<=t/4 and the exterior center distance exceeds 64Lt, with fixed L>8+sqrt(d). On the annulus used for cutoff increments, namely (L+2)t/2<=|x-a_C|<=2(L+2)t, the potential P(x) is comparable to U_C(t). This follows term-by-term: internal distances are bounded above and below by fixed multiples of t, and each exterior distance to x is comparable to its distance to a_C. The same holds in a fixed small t-neighborhood of the annulus. At each t these annuli have bounded overlap (indeed their containing balls are disjoint by separation). In a fixed good interval U_C(t) is nonincreasing, since the component membership and anchor are fixed. The good levels of C form one consecutive interval; there are at most 2n-1 distinct component sets.

## 3. Resonance-dependent single cut

Fix a large constant M_1 depending only on I,s. Choose

    u_* = (c_* / (M_1 log(e/delta)))^2,

where c_*>0 is sufficiently small depending on the compact-test localization and comparability constants. Directly treat all good levels for which U_C(t)>u_* by the ordinary compact-test bound, without any moment recurrence. Each such pair (C,t) has an annular witness interval of length comparable to t on which P>=c u_*. At each t the witness intervals have bounded overlap. Therefore the total number of these pairs is

    <= C sum_(dyadic t>=T) t^(-1) |{P>=c u_*}|
    <= C n/u_* <= C n/delta,

using log(e/delta)^2<=C/delta. There are only O(1) near cubes per pair, so the weak witness estimate (6) bounds this part by C(n/delta)^s ||G||_p. Crucially, the high-potential levels are an initial segment of the good interval. Thus the remaining good levels split into at most 2n-1 consecutive suffixes, not a number inflated by log(1/delta).

For each nonempty suffix relabel t_l=2^l t_0, l=0,...,K, finite or infinite. Define the exact cutoff increments nu_0=chi_0 S, nu_l=(chi_l-chi_(l-1)) S, chi_l(u)=chi((u-a_C)/t_l), with chi as in section 5 of the pinned note. Let b_l be the same normalized compact-test supremum for nu_l. The b_0 entries cost O(n) witnesses. For l>=1 use the fixed finite annular partition and the localization estimate to obtain

    b_l<=C w_(C,l) B_(C,l),  w_(C,l)=exp(-c/sqrt(U_C(t_l))),

where B_(C,l) is the sum of a fixed number of scaled infimum witnesses t_l^(1/p) inf_E G. The B family has weak ell^p bound C||G||_p, because the annular balls are separated at every fixed scale. Also w_(C,l)<=delta^(M_1) after decreasing c_* if necessary. For every u>0 the number of (C,l) with U_C(t_l)>=u is <=Cn/u by the same annular witness and integrable potential argument. Therefore the exponential tiers of w^(1/2), together with (6), give

    ||{b_l:l>=1}||_(ell^tau) <= C delta^(M_1/2) n^s ||G||_p.     (1)

Indeed w<=delta^(M_1/2) w^(1/2); the number of entries in a tier e^(-j-1)<w^(1/2)<=e^(-j) is O(n(1+j)^2), and the tier estimates are summable in tau powers uniformly on I. Include b_0 without smallness to obtain the bound C n^s ||G||_p for all increments.

## 4. Invert the small forcing in the stable direction

Choose J with J+1>sup_I gamma, and use the exact moments from the pinned proof:

    z_l=t_l^(gamma-j) <chi_l S,(.-a_C)^j>,
    z_l=a z_(l-1)+e_l, a=2^(gamma-j), 0<=j<=J, l>=1.

The z family obeys the weak ell^p witness bound C||G||_p and |e_l|<=C b_l. The recurrence exponent obeys |gamma-j|>=delta. For a<1 solve the inhomogeneous part forward with u_0=0,

    u_l=sum_(h=0)^(l-1) a^h e_(l-h).

For a>1 solve backward,

    u_l=-sum_(h>=1) a^(-h)e_(l+h),

where on a finite suffix the e's are extended by zero past the endpoint. The infinite backward sum converges absolutely by weak boundedness of B and a>1. Both satisfy the exact inhomogeneous recurrence. All kernel coefficients are bounded by 2^(-delta h). Subadditivity of tau powers and (1) show

    ||u||_(ell^tau)^tau <= C delta^(-1) delta^(M_1 tau/2)
                                      n^(s tau)||G||_p^tau.

Choose M_1 sufficiently large for all tau in I. This is <=C n^(s tau)||G||_p^tau.

The u family also has a weak ell^p bound with constant independent of delta and n; this does NOT follow from the preceding strong ell^tau estimate. To see it, use |e_l|<=C delta^M_1 B_(C,l) and allocate a threshold lambda among the shifts h with fractions c_0 delta 2^(-delta h/2), whose sum is <=1. If |u_l|>lambda, some shifted B exceeds c delta^(1-M_1) 2^(delta h/2) lambda. Each shift is injective on its valid index set, including the component and fixed moment index. The union bound and weak estimate on B imply

    #{|u_l|>lambda} <= C delta^[p(M_1-1)-1] lambda^(-p)||G||_p^p.

The factor is bounded uniformly when M_1>1+1/min I. The same argument applies to h starting at one in the backward case.

Subtract h_l=z_l-u_l. It is exactly homogeneous, and its family has the same weak ell^p estimate. Retain the first ceil(1/delta) terms from the larger end of each finite suffix or decreasing infinite suffix. An increasing infinite homogeneous sequence must vanish by weak boundedness. Successive blocks decay by at least 1/2. There are O(n/delta) retained entries in total, so (6) gives ||h||_ell^tau<=C(n/delta)^s||G||_p. Combining u and h gives the same estimate for z.

Finally use the exact Taylor remainder bound from the pinned proof: for a compact test of scale t_r in B(a_C,Lt_r), the contribution of nu_l after subtracting its Taylor polynomial through J is bounded by C b_l (t_l/t_r)^(J+1-gamma), after normalization. The uniform geometric convolution gives ell^tau bound Cn^s||G||_p for the remainders. There are O(1) near cubes per (C,r). Thus the entire coarse bound is C(n/delta)^s||G||_p; passing from compact tests to the LP kernel uses the fixed unit-ball partition exactly as in the pinned proof.

The coarse proof is independent of the fine-band proof. For d=1 use [A19 smooth weighted square functions](smooth-fock-amplitude-agent19.md), blob 88fa68531e5a6300eabf00251d8a89fe1a86cfff, and [joint disjoint-ball volume](log-free-fock-energy-agent19.md), blob bd365e2798089e11a8c479c759ffac7ab4fdd64b. I independently checked the smooth canonical residual, the symbol reduction, signed-sum frequency multiplicity and joint dyadic count in these proofs. Their Hardy fine-band bound is n^s, uniformly on I: take a fixed cancellation order for local Hardy atoms larger than sup_I gamma, and use the usual fixed-order atomic characterization with its uniform constants on compact p-ranges (the Whitney level-set construction sums 2^(kp)|{G>2^k}| with a geometric constant uniform on I). The kernel Taylor exponent has a strictly positive margin with that order. All finite seminorms, Gevrey constants and layer-cake bounds may therefore be fixed for I. This proves (A). The minimum-budget resonance witnesses and their translated replication in [A18](joint-sharpness-two-sided-agent18.md) give the matching lower (n/delta)^s near each fixed integer K for sufficiently large n.

## 5. Lebesgue endpoint

For d>=2, the pointwise fine-band bound in [single spatial occupancy](single-spatial-occupancy-agent14.md), exact blob d498bd4257adaab2c28477247e24f770a81c19f3, is

    |Delta_R S(x)| <= C W_R Q(x)^A H(x), R>=1,
    W_R=exp(-c R^2/n), int Q<=Cn,
    H=(1+|.|)^(-N)*|S|.

Here A can be any sufficiently large fixed power, and H has L_p norm <=C||S||_p uniformly for p>=1. To avoid a square-function constant diverging at p=1, interpolate one band at a time: take theta=beta/A in (0,1). On Q>=1 the pointwise bound gives |Delta_R S| <= C W_R^theta Q^beta H^theta |Delta_R S|^(1-theta); on Q<1 use Q^A<=Q^beta. Holder with 1/tau=1/p+beta and ordinary uniform Young for the single smooth band on L_p, p>=1, imply

    ||Delta_R S||_tau <= C n^beta W_R^theta ||S||_p.

Sum the geometric fine bands below sqrt(n) and the exponentially small tail above it. This costs n^((1+d/2)beta) with no p=1 loss.

For every d>=1 the same pinned single spatial occupancy proof (unbandpassed pointwise bound and unit-cube comparability of Q) gives ||{||S||_(L_p(Q_j))}||_ell^tau<=C n^beta||S||_p uniformly on compact p>=1 ranges. For p close enough to 1 we have tau<1. The ordinary coarse kernel estimate on unit cubes gives

    t^(-s)||Delta_(1/t) S||_tau <= C n^beta t^(-epsilon)||S||_p,

where epsilon=d(1-1/p), by tau-subadditivity of the discrete convolution and ||S||_(L_1(Q_j))<=||S||_(L_p(Q_j)). Sum dyadic t>=1: the geometric tau-power sum is <=C/epsilon, hence the coarse cost is C n^beta epsilon^(-1/tau).

For d=1 use A19's weighted fine-band proof instead: its signed-sum operators have uniformly bounded weak (1,1) and strong (2,2) norms by their uniform Calderon-Zygmund and L2 bounds. Marcinkiewicz interpolation for 1<p<=1+epsilon_0 gives operator norm <=C/(p-1); Khintchine and the joint count then give fine bound C n^s/(p-1). Since tau<1 and epsilon=p-1 up to bounded factors, this is dominated by the coarse budget n^s epsilon^(-1/tau). This proves the upper in (B). For d>=2 the circular construction of A12 (independently accepted in our pinned lower review) supplies the n^((1+d/2)beta) term uniformly for p in a compact interval above 1. The replicated single-Gaussian lower in A18 gives n^beta epsilon^(-1/tau) in all dimensions: a single Gaussian's coarse blocks have normalized size comparable to t^(-epsilon) at all t>=T with T independent of p close to 1, and its L_p norm is bounded; disjoint copies increase the quotient by M^beta. For p>1, L_p norms of widely separated finite copies approach M^(1/p) times the one-copy norm by tail truncation (do not use the triangle estimate M). Finite-band L_tau norms likewise approach M^(1/tau) times the one-copy norm. The maximum of the two lower terms is equivalent to their sum, completing (B).

## 6. Formal scope and status

[AdaptiveMomentAgent14.lean](../sims/AdaptiveMomentAgent14.lean) was locally kernel-checked with Lean 4.36.0-rc2 and --error=hasSorry. Six reported declarations establish rational model potential monotonicity and suffix property, the elementary h^2<=4*2^h counting domination, and exact finite forward/backward recurrence identities. Standard axioms only; analytic localization, integration, weak counting and function-space theory remain manuscript proofs. The logarithm bound used in section 3 also follows by comparing delta to dyadic levels and this elementary integer inequality.

A14 independently accepts the smooth fine-band component of A19 (exact pins in section 4), including the use of high-order local Hardy atoms, and the joint potential-volume theorem. The new uniform d=1 endpoint proof is author-level, not independently accepted. The complete common-width classification now includes uniform sharp joint n and resonance order in every dimension and the sharp Lebesgue approach to 1. The source's mixed-width question and general sharp lattice-density dependence are unresolved; no new verified-original count.
