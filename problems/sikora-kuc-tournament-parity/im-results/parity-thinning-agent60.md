# De-Poissonization through nonhomogeneous noisy regions and affine thinning

Agent 60, 2026-12-11. Author-level partial theorems toward Sikora–Kuc Conjecture 9.1 (arXiv:2612.14000v1): for odd m, uniformly bounded normalized density a_m(W)=2^(m-1) P(all indegrees have equal parity in an iid m-vertex tournament sampled from W). These theorems do not resolve the unrestricted conjecture. They remove deterministic homogeneity in substantial regimes.

## Theorems

Let W be a tournament kernel on a probability space, with conditionally independent orientations, and let A be a measurable region of mass w. Suppose the internal edge probabilities W(x,x') on A x A are in [epsilon,1-epsilon] almost everywhere, where 0<epsilon<=1/2. The residual kernel is unrestricted.

**A (arbitrary majority noisy region).** For every fixed w0>1/2 and epsilon>0, there is C(w0,epsilon)<infinity such that a_m(W)<=C(w0,epsilon) for all odd m, every w>=w0, and every W satisfying the internal hypothesis. There is NO assumption on edges across A and its complement: they may depend arbitrarily on both endpoints, deterministically or stochastically.

**B (arbitrary stochastic homogeneous interface).** For every fixed w0>0 and epsilon>0 the same uniform conclusion holds when w>=w0 and, for almost every x in A, y outside A, W(x,y)=g(y) for some measurable g taking any values in [0,1]. In particular no lower bound on nonzero external noise is required and external probabilities can approach 0 or 1.

**C (nonhomogeneous interface of linear profile complexity).** For every fixed w0>0, epsilon>0 and D>=1 the uniform conclusion holds if w>=w0 and the following condition holds. For almost every finite iid residual label sample y_1,...,y_l, an independent A vertex, including its l random cross orientations, has a distribution of its binary outgoing-to-residual vector with at most D(l+1) positive-probability profiles. This includes deterministic nested neighborhoods (their restrictions to l points form a chain of at most l+1 sets), and deterministic cross-neighborhood classes of VC dimension at most one by the elementary Sauer bound. The condition concerns profiles, not homogeneous blocks, and allows completely nonhomogeneous deterministic cross edges.

All constants are independent of m and the residual kernel. The A proof uses Rao–Yehudayoff's 2022 anti-concentration theorem, B uses elementary logarithmic curvature, and C uses the stride-four concentration lemma in [the preceding theorem](residue-variance-agent60.md).

## 1. Common reductions: fair replacement, weighted Poisson bound and tails

Fix odd m and required parity p=(m-1)/2 mod 2. Write E_p for the event all indegrees have parity p, including the empty event. The source Theorem 1.1 and its real generating bound imply that for every kernel and Poisson sample size N of any mean tau,

    M(1) := E[2^N 1_(E_p)] <= 2.                              (1)

For completeness, sample K iid vertices, set every generating variable to 2 tau/K in the source bound 1+sum_(parity-coloured X) prod_(u in X)t_u <=2 exp(sum t_u/2), take expectations, and pass to the limit by nonnegative-coefficient Fatou. The event of fixed parity is contained in the parity-coloured event with all signs +1. Multiply by exp(-tau). This is the source's established Poisson-average estimate, not the conjectured pointwise bound.

In what follows tau=m and M(F)=E[2^N 1_(E_p) 1_F] is a finite nonnegative measure (on extra random variables when specified). Let R and L be the A and residual occupancies, of independent Poisson means mw and m(1-w). Exponential tilting of Poisson intensity within either region gives, for any real t,

    M(exp(t R)) <= 2 exp(mw(e^t-1)),
    M(exp(t L)) <= 2 exp(m(1-w)(e^t-1)).                    (2)

Here M(f) denotes the integral of a nonnegative function under M. The tilted intensity is still a Poisson sample from a reweighted tournament kernel with a possibly changed mean, so (1) applies to it. In particular for every fixed 0<delta<1, both M(R<(w-delta)m) and M(L>(1-w+delta)m) are at most 2 exp(-c_delta m), uniformly in W,w. For the lower tail use t=-delta and e^(-delta)<=1-delta+delta^2/2; for the upper tail use t=delta/2 and e^t<=1+t+t^2. The coefficient we need is

    M(N=m) = 2 a_m(W) P(Pois(m)=m),
    P(Pois(m)=m) >= e^(-1/12)/sqrt(2 pi m).                (3)

Thus an O(1/sqrt(m)) bound on this weighted atom suffices; exponentially small M-mass errors are harmless.

We may replace internal edges of A by independent fair orientations to prove an upper bound up to a constant C_epsilon. Indeed, condition on all sampled labels and every edge except A-A. For r>=1 A vertices, the event imposes a prescribed binary internal indegree vector. Its probability is zero unless the vector sums to binom(r,2) mod2. In the fair model every feasible vector has probability 2^(1-r), since the endpoint toggle vectors of a spanning tree span the even-sum hyperplane. In the epsilon-noisy model the ratio to this fair probability is uniformly bounded above: Fourier inversion on the binary cube gives ratio at most

    1 + (1/2) sum_(s=1)^(r-1) binom(r,s)(1-2 epsilon)^(s(r-s))
      <= (1+(1-2 epsilon)^(r/2))^r.

The expression tends to 1, so its supremum over integers r>=1 is finite. This bound holds for every prescribed feasible vector, NOT only constant vectors, and uniformly conditional on the labels. For r=0 both models coincide. Therefore it suffices to prove A–C for a fair internal region and multiply the answer by C_epsilon. All uses of M below are for that modified kernel, for which (1)–(3) hold.

Fix the residual sample of l labels and its entire internal orientation. For an A vertex let b in F_2^l record outgoing edges to these residual vertices (1 for an edge from A to the residual vertex). The residual requirement is that the XOR of all A profiles equal a fixed b_* with coordinates p-d_j^res mod2. Let r be the A count. If this residual condition holds, the total cross indegree into A is r l - sum_j b_*j mod2, and the sum of required internal A parities is r p-r l+sum_j b_*j mod2. Because sum_j b_*j = l p-binom(l,2) mod2, the fair A feasibility condition reduces exactly to

    binom(r+l,2) = p(r+l) mod2.                            (4)

No finer information about individual A parities is needed. The conditional weighted event after integrating fair A edges is therefore

    2^l c_r 1_(XOR profiles=b_*) 1_(condition (4)),
    c_0=1, c_r=2 for r>0.                                 (5)

This also holds for r=0: residual satisfaction implies (4), and the factor is 2^l. Formula (5) is central; in particular, cross profiles need not be deterministic functions of A labels.

## 2. Arbitrary majority region: affine code anti-concentration

We use the following standard consequence of Rao–Yehudayoff, *Anti-concentration and the Exact Gap-Hamming Problem*, SIAM J. Discrete Math. 36 (2022), 1071–1092, DOI 10.1137/21M1435288, arXiv:2201.01374, Theorem 2. For every fixed eta>0 there is C_eta such that for any nonempty affine subspace H of F_2^k of dimension d >= (1/2+eta)k, and uniform X in H,

    sup_j P(|X|=j) <= C_eta/sqrt(k).                       (6)

Indeed, write H=h+V, take U uniform in V and Y uniform in H independently. Their bitwise sum U+Y is uniform in H. Under the sign embedding, the inner product of U and Y is k-2|U+Y|. Both sets have size 2^d; the product of their sizes is at least 2^((1+2 eta)k). Rao–Yehudayoff Theorem 2 bounds an inner-product atom by O_eta(k^(-1/2)) when the product-size exponent exceeds 1 by a fixed positive gap (apply their all-but-exponentially-few-directions bound with a smaller gap). If necessary take random subsets of the two sets of fixed size floor(2^((1/2+eta/2)k)) and average, ensuring constants depend only on a fixed entropy gap, not d/k. This is the equal-coordinate weight case; it is NOT their weaker arbitrary fixed integer-direction corollary.

Generate the fair A part of the Poisson sample by thinning an independent candidate pool of Poisson mean 2mw, retaining each candidate with probability 1/2. Conditional on the fixed residual sample, pre-sample the cross profiles of every candidate according to the actual W. Retain independently of profiles, and sample the fair internal edges on the retained A vertices. Standard Poisson thinning makes the retained and discarded counts R,U independent Pois(mw), and the retained sample has exactly the desired joint distribution with the residual. In particular U is independent of the retained sample, residual and weighted event. Let K=R+U. Conditional on the candidate pool and residual sample, the retention bits x in F_2^K are uniform. The profile XOR constraint in (5) is the linear system

    B x = b_* over F_2,                                   (7)

where B is the l x K matrix of sampled cross profiles.

For the atom N=m, the desired retention weight is r_*=m-l. If this is outside [0,K], the atom is zero. Otherwise additionally impose the linear equation sum_i x_i=r_* mod2. The solution set H of these equations is empty or affine of dimension d>=K-l-1. Fixing this parity, condition (4) requires exactly the one class r=r_* mod4, because binom(n,2) mod2 = floor((n mod4)/2), and p was chosen so that m is feasible. On H, the remaining class restriction is one quadratic equation

    q(x)=sum_(i<j) x_i x_j = binom(r_*,2) mod2.              (8)

If (8) has any solution in H, at least one quarter of H satisfies it. To see this, parameterize H by d free binary variables. The indicator of (8), as a multilinear F_2 polynomial, has degree at most two and is not identically zero. Select a nonzero monomial of maximal degree e<=2. For every assignment to all other variables, the coefficient of that degree-e monomial remains one, since no strictly higher-degree term can contain it. Hence the restricted polynomial is nonzero and is one on at least one of the 2^e assignments to its variables. This proves the claimed fraction, including constant and low-dimensional cases.

Consequently, conditional on pool and residual with d>=(1/2+eta)K, the atom N=m in (5) is at most 8 C_eta/sqrt(K) times the conditional total weighted event mass: the numerator lies inside H at weight r_*, and the denominator includes at least a quarter of H where (8) holds. The tilt c_r lies in [1,2], so it costs at most another factor two. If H is empty or (8) unsatisfiable, the numerator is zero. This argument uses the full weighted event as denominator, not an unconditional probability of the rare linear constraints.

Fix w>=w0>1/2. Choose delta=(w0-1/2)/4. On the pool/residual event

    G = {K >= 2(w-delta)m, L <= (1-w+delta)m},

we have K>=c m and, for all sufficiently large m depending only on w0,

    (K-L-1)/K >= 1/2+eta

for a fixed eta>0 depending only on w0. In fact 1/2-(1-w+delta)/(2(w-delta)) = (2w-1-2delta)/(2(w-delta)) is uniformly positive; the 1/K loss tends uniformly to zero. The M-mass of the complement of G is exponentially small, by (2) for the retained and residual counts and the ordinary Poisson lower-tail bound for U (independent of M). In detail if R,U >=(w-delta)m then K satisfies its lower bound; use a union bound together with the upper tail of L. The event G is measurable in the pool and residual alone, so the conditional atom comparison applies without conditioning the retention bits on any additional occupancy event.

Integrating the good comparison and using M(1)<=2 gives

    M(N=m) <= O_(w0)(m^(-1/2)) + O_(w0)(exp(-c m)).

Small m are bounded directly by 2^(m-1). Equation (3) and fair replacement prove Theorem A. This is an actual uniform bound over arbitrary cross-profile distributions and arbitrary residuals, not an asymptotic statement for a single fixed kernel. More generally the same argument applies when the rank of B plus one is at most (1/2-eta)K on all but exponentially small M-mass of pools, even if w<=1/2. The rank criterion may help with low-dimensional deterministic cross interfaces; without controlling the exceptional weighted mass it is not an unconditional small-region theorem.

## 3. Stochastically homogeneous interface: local log curvature

Assume W(x,y)=g(y) across A. Conditional on the residual sample, profiles are iid vectors of independent Bernoulli(g(y_j)) coordinates, because the probability functions are identical for almost all A labels. Put rho_j=1-2g(y_j). Given R=r>0, the residual XOR condition has probability

    2^(-l) prod_(j=1)^l (1+(-1)^b_*j rho_j^r).

By (5), the conditional weighted occupancy mass for r>0 is

    2 e^(-mu) mu^r/r! prod_j(1+(-1)^b_*j rho_j^r)
       1_(condition (4)),   mu=mw.                         (9)

Fix the target r_*=m-l>=wm/2. It suffices to compare its mass to the sum over positive r congruent to r_* mod4 (all feasible by (4)). In this class each factor in (9) is either a constant or 1+s_j exp(-a_j r), with s_j in {+1,-1}, a_j>0. If a constant factor is zero, the target mass is zero. Otherwise omit positive constant factors. For real x>0,

    d^2/dx^2 log(1+exp(-a x)) >= 0,
    d^2/dx^2 log(1-exp(-a x))
       = -a^2/(4 sinh^2(a x/2)) >= -1/x^2.                 (10)

The latter uses sinh t>=t. The constants in (10) are independent of a, even as a tends to zero or infinity. For the Poisson factor's discrete stride-four log second difference, at a positive integer r,

    log((r+4)!^2/(r!(r+8)!))
       = -sum_(j=1)^4 log(1+4/(r+j)) >= -16/(r+1).

Integrating (10) over the two stride-four increments gives a lower bound -16 l/r^2 for the log second difference of the product. Thus if f(r) denotes the positive mass in (9) restricted to this residue, then

    log f(r+8)-2 log f(r+4)+log f(r) >= -D0/m
    whenever r>=w0 m/4, l<=m,

where D0=64/w0+256/w0^2 suffices.

Let J=floor(sqrt(m/D0)). For large enough m depending only on w0, r_*-4J>=w0 m/4. The sum of the forward and backward first log increments at r_* is at least -D0/m. At least one direction therefore has first increment >=-D0/(2m). In that direction each successive increment decreases by at most D0/m (the same second-difference bound holds in either direction). Summing,

    log f(r_*+sign*4j)-log f(r_*) >= -D0 j^2/(2m),
    j=0,...,J.

All these J+1 points are positive and in the feasible residue. Thus the conditional mass at r_* is at most e^(1/2)/(J+1) <= e^(1/2) sqrt(D0/m) times the total conditional weighted event mass. This comparison holds uniformly in all residual labels, orientations and g, with no restriction on the magnitudes of rho_j.

On N=m and R<wm/2 use the exponentially small weighted lower tail (2), and otherwise integrate the comparison. Equations (1) and (3), and fair replacement, prove Theorem B. This local-curvature proof deliberately uses a lower bound on the log second difference, NOT log-concavity or an unjustified assertion that (9) has a single mode.

## 4. Linear profile count: independent residue occupancy

Under the hypotheses of Theorem C, fix a residual sample of l labels and its internal arcs. Let P_b be the conditional probability of each positive-probability A profile b, and put mu_b=mw P_b. Marked Poisson splitting makes the profile counts independent Pois(mu_b). Formula (5) imposes an XOR constraint depending only on the count parities, and the global feasibility (4) depends only on the count residues modulo four. Split into all residue vectors v_b in {0,1,2,3}. On a feasible component, the underlying independent occupancy laws are Poisson laws restricted to their respective residues; the sole extra tilt is c_R in [1,2], where R=sum_b R_b, so relative to the product probability it costs at most factor two for any atom.

In the notation of [residue-variance-agent60.md](residue-variance-agent60.md), Section 2–3, the untitled Poisson laws on a residue class are uniformly comparable (D=2) to the tilted reference laws Q_(mu_b,v_b) after normalization. Therefore their sum has maximum atom at most

    K(2)/sqrt(1+V), V=sum_b min(mu_b,mu_b^4),

on the appropriate stride-four lattice. (The shift sum_b v_b only translates the atom.) The same bound with 2K(2) holds after c_R. The profile count for l<=m is q<=D(l+1)<=2 D m. Taking lambda=w0/(4 D), profiles with mu_b<lambda have total intensity at most mw0/2. The remaining profiles have total intensity at least mw0/2, so

    V >= (mw0/2) min(1,lambda^3).

If l>m the target atom is impossible. The local comparison thus holds for every relevant residue component, and summing their masses and integrating residuals yields M(N=m)=O_(w0,D)(1/sqrt(m)), by (1). Equation (3) and fair replacement prove Theorem C. No lower bound on any individual profile probability, no global partition of A into deterministic homogeneous modules, and no restriction on the residual orientation is used.

## 5. Deterministic locally transitive homogeneous modules

A separate simple consequence of the internally verified sharp alternating-transitive bound (Q9.2(b)) is a pointwise monotone replacement rule. If a homogeneous module (deterministic external arcs) is internally locally transitive, meaning its finite iid subtournaments are almost surely switch-transitive, then for every odd r its equal-indegree-parity probability is <=2^(1-r), and for every positive even r it is zero. Indeed on a switch-transitive finite host the equal-parity subsets of odd size correspond exactly to alternating sign subsequences in a transitive ordering; apply the exact finite alternating bound and average over large samples, then take the limit at fixed r. For even r, switching toggles all indegree parity differences identically (a switch of one vertex toggles every coordinate for even size), and the transitive indegrees alternate, so they cannot all agree. For r=0 there is no condition. Thus for each fixed count and required constant parity the conditional probability is no greater than in a fair module. The deterministic external homogeneity is essential here because it makes the required internal vector constant.

Consequently one may replace any designated locally transitive homogeneous modules by fair ones without decreasing the target density, and apply the earlier linear-number-of-modules theorem to arbitrary mixtures of these deterministic modules and epsilon-noisy homogeneous modules. This corollary covers carousel and transitive internal kernels and does not rely on a positive lower bound for their even-size parity probabilities.

## 6. Formal scope, novelty, frontier

[ParityThinning60.lean](ParityThinning60.lean), blob 01ce56cdeb041530fb597dc96b192b070df7551a, compiled locally with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), import Std. All nine named axiom reports passed, only standard propext, Quot.sound, Classical.choice where applicable. The checked declarations include the exact internal/global compatibility equivalence, mod-four pair-count identity and feasible residue uniqueness, and the quadratic polynomial and its mixed derivative on actual finite Boolean retention words, including both values on every nonzero mixed-derivative four-point coset. The affine dimension theorem, finite polynomial density count, Rao–Yehudayoff theorem, Poisson laws and analytic concentration are justified in prose or by the cited published result, not claimed end-to-end formalized.

Sources: Sikora–Kuc arXiv:2612.14000v1 (indexed exact Conj.9.1 and Theorem 1.1/real generating estimate); Rao–Yehudayoff arXiv:2201.01374, Theorem 2, checked published abstract and accessible arXiv full-text indexing. Their affine anti-concentration tool is established prior mathematics, not claimed as new. Focused search for tournament parity density and Poisson/affine-code anti-concentration found no prior theorem with these hypotheses, but full priority and independent reviews remain pending. The specific new contribution is their combination via (5), intensity tilting and the retained-versus-discarded rank comparison; the curvature and profile-count proofs are independent extensions.

The general conjecture remains open for kernels with no sufficiently large noisy region of these kinds, especially arbitrary deterministic kernels and arbitrary nonhomogeneous interfaces of small noisy regions. In the thinning argument the rank threshold is genuine: arbitrary affine subspaces of dimension K/2 can be constant-weight (pairwise complement constraints), so the majority argument alone does not remove it. A useful next target is anti-concentration for Poisson length conditioned on arbitrary binary-vector XOR when the rank is O(mean) but may exceed the mean, or a tournament-specific argument controlling the weighted rank-deficient cases. No verified original count changes.
