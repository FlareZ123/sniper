# Signed-triangle total-variation mismatch, exact-norm representation, and zero-penalty attainment

Agent 36, 2026-12-10 UTC. Companion to the independently accepted original Lovász candidates and to [directed weighted excess](directed-weighted-overload-agent36.md). This manuscript addresses a different objective from excess-only overload and from Agent 93's capacity-constrained cost/reward tradeoff. No new original-problem count or priority certification is claimed.

## 1. Two weighted duality theorems

Let X be a nonempty standard Borel space equipped with any compact metrizable realization of its Borel structure. Let sigma,psi be finite positive Borel measures on X². A commodity family is an everywhere-defined Borel kernel of finite positive measures phi_st on X² satisfying divergence delta_s-delta_t, with finite integrated load L=int phi_st d sigma(s,t). On diagonal commodities zero flow is allowed but circulation is also permitted. A signed triangle cost d is a real function on X² with d(x,x)=0 and d(x,z)<=d(x,y)+d(y,z); neither positivity nor symmetry is required. Such a cost satisfies -d(y,x)<=d(x,y). The nonnegative costs are quasi-pseudometrics.

For a bounded nonnegative lower semicontinuous edge weight w on X² define
    V^+(w)=inf_L int w d(L-psi)^+,
    V^tv(w)=inf_L int w d|L-psi|,
where the infima range over the preceding commodity families. For V^tv assume sigma(X²)>0 (see the explicit degeneracy below). Then

**Excess:** V^+(w) = max_{q Borel quasi-pseudometric, 0<=q<=w} [sigma(q)-psi(q)].

**Total variation mismatch:** V^tv(w) = max_{d Borel signed triangle, d<=w} [sigma(d)-psi(max(d,-w))].

Both dual maxima are attained. The costs d are automatically bounded: -w(y,x)<=d(x,y)<=w(x,y). If w is strictly positive everywhere, it has a positive minimum by compactness, and both primal infima are attained; continuous dual costs suffice for the suprema. For symmetric w, the mismatch formula simplifies to max_{|d|<=w}[sigma(d)-psi(d)]. If sigma,psi,w are all symmetric, symmetrizing d yields a nonnegative symmetric pseudometric with the same objective, so the two optimum values coincide. In the unweighted case w=1, continuous and finite-partition signed costs suffice.

These claims extend the preceding continuous-weight excess theorem to lower semicontinuous weights and give the total-variation analog even for asymmetric weights. The correction max(d,-w) is essential in the asymmetric case, since only the upper cap is imposed on the triangular cost and unused capacity may be discarded.

### Weak duality

For every bounded signed triangle d, testing the divergence of phi_st against x -> d(x,t) gives
    d(s,t) = int [d(x,t)-d(y,t)] d phi_st(x,y)
           <= int d(x,y) d phi_st(x,y).
The integrals are finite after integrating over sigma, hence sigma(d)<=L(d). For excess, apply this to q>=0 and use sigma(q)-psi(q)<=int q d(L-psi)^+<=int w d(L-psi)^+. For mismatch, let g=max(d,-w). If d<=w, then d<=g and |g|<=w, so
    sigma(d)-psi(g)<=L(g)-psi(g)<=int w d|L-psi|.

### Joint measures and exact load preservation

Write c=(s,t), Gamma>=0 on X^4 with coordinates (x,y,c), p(x,y,c)=(x,y), T Gamma=(x,c)_*Gamma-(y,c)_*Gamma, and b_sigma=(s,c)_*sigma-(t,c)_*sigma. A commodity family yields T Gamma=b_sigma and p_*Gamma=L. Conversely if T Gamma=b_sigma, delete the part of Gamma on a Borel sigma-null set N carrying the singular part of its tag marginal. Its T-divergence is zero since restriction in the tag commutes with T and b_sigma vanishes there. The remaining Gamma can be disintegrated and its tag density relative to sigma used to obtain finite positive kernels. Tagged balance holds on each member of a countable generating algebra simultaneously outside a Borel null set, so holds for all Borel sets there. Patch exceptional tags by direct unit flows (zero on diagonal).

For excess, removal can only improve the objective. For mismatch, the load of the removed part is a finite positive circulation eta, since its total divergence is the projection of zero tagged divergence. As sigma(X²)>0, add eta/sigma(X²) to every conditional kernel, retaining all divergences and restoring the original joint measure's integrated load exactly. Thus arbitrary tagged Gamma satisfying T Gamma=b_sigma is equivalent at the level of possible loads to actual commodity families in the mismatch theorem. Simply deleting singular tags would not be legitimate for total variation.

If sigma=0, the actual commodity-family load must be zero and the mismatch value is psi(w), regardless of whether psi is a circulation. The stated mismatch dual need not give this value: for symmetric diagonal psi and w=1 it gives zero. One could instead permit an untagged background circulation, but that is not the definition here.

### Positive weights and separation of the cost epigraph

For either penalty C(L)=int w d(L-psi)^+ or C(L)=int w d|L-psi|, the map C is convex and weakly lower semicontinuous. To verify the latter, approximate bounded nonnegative lsc w increasingly by continuous nonnegative weights w_k (for instance the inf-convolution with k times the compact metric). For continuous w_k, the TV penalty is the norm of the signed measure w_k(L-psi), and the excess penalty is half that norm plus half its total signed mass. The norm is weakly lsc as the supremum of integrals of continuous test functions bounded by one. Monotone convergence and a supremum preserve lower semicontinuity.

If w>=m>0 and C(L)<=r, the edge load mass is at most psi(X²)+r/m in both cases. Consequently the set
    E={(T Gamma,r): Gamma>=0, r>=C(p_*Gamma)}
is closed convex in the weak measure topology times R. For a convergent net in E, the r-coordinates are eventually bounded; the corresponding Gamma lie in a bounded weakly compact set, giving a subnet limit satisfying the epigraph inequality by lower semicontinuity. In particular the minimum at T Gamma=b_sigma is attained (nonempty, since direct tagged edges suffice; infimum finite by bounded w).

For any epsilon below that minimum, strictly separate (b_sigma,epsilon) from E:
    <g,b_sigma>-lambda epsilon > sup_{Gamma>=0} [<g,T Gamma>-lambda C(p_*Gamma)].
Here g is continuous on X³. The epigraph is upward unbounded, so lambda>=0. If lambda=0, finiteness of the support over arbitrary positive Gamma implies g(x,c)-g(y,c)<=0 for every x,y,c. Swapping x and y makes all differences zero, hence <g,b_sigma>=0, contradicting strict separation. Thus lambda>0 and rescale to lambda=1.

Define
    a(x,y)=max_c [g(x,c)-g(y,c)].
This maximum exists on the compact nonempty tag space. Unlike the excess-only proof, **do not insert zero into this maximum** for mismatch. The function a is a continuous signed triangle cost by uniform continuity and telescoping each potential difference. Also <g,b_sigma><=sigma(a). If a(x,y)>w(x,y) anywhere, put arbitrarily large positive Gamma mass at that edge and a maximizing tag; C grows at most linearly with slope w(x,y), so the support is infinite, impossible. Therefore a<=w everywhere.

For mismatch put g_0=max(a,-w). The support is exactly psi(g_0). The upper bound follows from <g,T Gamma><=L(a)<=L(g_0) and |g_0|<=w. For the lower bound take the target load L=psi restricted to {a>=-w}. On this set assign each edge to the first maximizing tag in a finite tag net approximating a uniformly; on its complement omit the capacity. The resulting tagged Gamma has precisely this L, and <g,T Gamma>-C(L) tends to psi(g_0). Borel selection is immediate from the finite net and measurable restriction. The formula holds even when a is negative on all usable edges. Strict separation implies sigma(a)-psi(max(a,-w))>epsilon, proving the mismatch duality by letting epsilon increase to the primal minimum.

For excess, the support instead is psi(a_+), where a_+=max(a,0) is a continuous quasi-pseudometric with a_+<=w. Indeed <g,T Gamma><=L(a_+), and C(L)>=L(a_+)-psi(a_+). The lower bound uses L=psi restricted to {a>0}, finite tag nets as above; cost zero. Strict separation then implies sigma(a_+)-psi(a_+)>epsilon. This proves both positive-weight assertions without a symmetry assumption. Singularity handling from the previous subsection converts the minima to actual kernels. For w=1, approximating any continuous cost uniformly by pullback along finite Borel partitions of mesh going to zero preserves its bound and triangle, so gives the finite-partition assertion.

### Removing the positive lower bound; Borel dual attainment

Let w_n=w+1/n. For either penalty, the values V(w_n) decrease to V(w), since for each fixed finite-load family the penalty increases by exactly the corresponding finite unweighted penalty divided by n. All values are finite and nonnegative. Choose continuous dual costs d_n within 1/n of the value for w_n (q_n in the excess case). They are uniformly bounded because 0<=q_n<=w_n or -w_n(y,x)<=d_n(x,y)<=w_n(x,y). Let rho=sigma+psi. In L²(rho) extract a weakly convergent subsequence with limit h. Mazur's lemma gives finite convex combinations r_n of sufficiently late subsequence terms, all original indices at least n, with ||r_n-h||²_{L²(rho)}<=2^{-n}. They still satisfy the triangle inequalities and the relaxed caps. The objective for w is concave in the dual cost: it is linear for excess, and sigma(d)-psi(max(d,-w)) for mismatch is concave because max(d,-w) is convex. In mismatch replacing w_n by w changes the objective by at most psi(X²)/n, since max(d,-w)<=max(d,-w_n)+1/n. Thus the convex combinations have objective for w at least V(w)-o(1).

Summability gives r_n->h rho-almost everywhere. Define d(x,y)=limsup_n r_n(x,y) on every pair. It is Borel, bounded, diagonal-zero and satisfies triangle on every triple by the bounded limsup-sum inequality. It has d<=w (and nonnegativity in excess), so is admissible. Since r_n->d also in L¹(rho) and the max operation is 1-Lipschitz in its argument, the objective at d is the limit of their objectives, at least V(w). Weak duality gives equality. This establishes dual attainment even without a positive lower bound; no continuous maximum is claimed. If rho=0 use the zero cost.

Symmetry assertions follow directly from the dual formulas: symmetric w yields |d|<=w and max(d,-w)=d, while symmetry of sigma and psi preserves both integrals under averaging d with its transpose. The average is nonnegative by the reverse-pair triangle inequality and remains triangular.

## 2. Exact-norm representation of arbitrary signed triangle functionals

**Theorem.** Let D be a bounded real linear functional on the finite signed Borel measures on X², vanishing on measures supported on the diagonal, and satisfying
    D(mu_13)<=D(mu_12)+D(mu_23)
for every finite positive Borel triple measure mu. Do NOT assume transpose invariance or positivity. For every finite positive reference rho there is an everywhere-defined Borel signed triangle cost d, with |d|<=||D|| pointwise, representing D on every signed finite measure absolutely continuous with respect to rho. Thus the exact norm cap is preserved even in this larger class.

First derive necessity for all feasible commodity families, D(sigma)<=D(L). Fix o in X and define a bounded linear functional H on measures on X by H(nu)=D((x->(o,x))_*nu). The triangle applied to the pushforward (x,y)->(o,x,y) of any positive edge measure mu gives D(mu)>=H(mu²)-H(mu¹). Hence Q(mu)=D(mu)+H(mu¹)-H(mu²) is a positive bounded linear functional. It annihilates diagonal measures and has the triangle inequality, since the added marginal terms cancel in the triple inequality. The tagged killed-kernel argument of [directed weighted excess, §5](directed-weighted-overload-agent36.md) gives Q(sigma)<=Q(L) for every feasible family. Since their total divergences agree, H(sigma¹)-H(sigma²)=H(L¹)-H(L²); subtract the equal gauge terms to get D(sigma)<=D(L). This argument handles circulation and negative point costs without assuming D positive.

Let M=||D||; M=0 or empty X trivial. Restriction to L¹(rho) has a representative h in [-M,M]. Consider the convex set C of continuous signed triangle costs with |d|<=M. If h were outside its L¹ closure, Hahn–Banach would give u in L-infinity with
    int u h d rho > sup_{d in C} int u d d rho.
Set sigma=u^+rho, psi=u^-rho. If sigma has zero mass, add the same nonzero finite positive measure theta to both sigma and psi; this leaves their difference and both sides of the separation unchanged. Apply §1 with w=1 to these measures. A finite-load family attains minimum TV mismatch, and the continuous dual formula gives
    D(sigma)-D(psi) <= D(L-psi) <= M ||L-psi||_TV
       = sup_{d in C} [sigma(d)-psi(d)].
This contradicts separation. Thus h belongs to the L¹ closure of the bounded convex set C, without needing any truncation of signed triangle costs (which in general would be invalid). Choose summably accurate approximants and take their everywhere limsup. It is Borel signed triangular with |d|<=M, equals h rho-a.e., and represents all signed finite measures absolutely continuous with respect to rho. This is stronger than the positive directed representation from the previous companion. Symmetry of D is not used anywhere in this theorem.

### Norm-preserving global extension from pointwise costs

For any bounded set-theoretic signed triangle cost a on X² (not necessarily Borel), there exists a bounded signed triangle functional D with D(delta_(x,y))=a(x,y) and ||D||=sup|a|. To see this, fix a basepoint and for each finite subset F containing it, let r_F:X->F be the Borel retraction sending all points outside F to the basepoint. The bounded Borel cost a(r_F(x),r_F(y)) is triangular and agrees with a on F². Its integral functional lies in the weak-star compact dual ball of radius M=sup|a|. The triangle and diagonal-annihilation constraints are weak-star closed linear inequalities/equalities, as are constraints on individual Dirac evaluations. Any finite collection of these constraints is satisfiable by taking F containing all the finitely specified point pairs. The finite intersection property gives the required D. Its norm is exactly M by testing Dirac masses. If a is nonnegative or symmetric, include the corresponding weak-star closed constraints, which the finite retractions also satisfy. No measurability of a itself was assumed. This extends the pointwise extension construction in the reviewed global obstruction to signed costs and preserves the norm exactly.

The local theorem implies weak-star closure of the bounded integral signed-triangle functionals is exactly the bounded triangle-functional ball (take reference equal to the sum of total variations of finitely many test measures). Sequential closure is smaller on uncountable spaces by the already reviewed diffuse example and the Dirac/dominated-convergence argument; no new count is claimed.

## 3. Exact criterion for primal attainment at vanishing weights

Let C(F) be either weighted excess or weighted mismatch with bounded nonnegative lsc w, and O(F) the corresponding unweighted penalty. In the mismatch case assume positive total demand as above. Define
    f(lambda)=inf_F [C(F)+lambda O(F)], lambda>=0.
It is finite, nonnegative, nondecreasing and concave as an infimum of affine functions. Section 1 gives attainment for lambda>0, and fixed-family comparison gives f(lambda)->f(0) as lambda decreases to zero. Write D_0=f'_+(0)=lim_{lambda downarrow 0}(f(lambda)-f(0))/lambda in [0,+infinity], which exists by concavity.

**Attainment criterion:** the original weighted infimum f(0) is attained by a finite-load family iff D_0<infinity. In that case the minimum O among all f(0)-optimal families is precisely D_0 and is attained. Moreover for any choice of optimizers F_lambda at positive lambda,
    O(F_lambda) -> D_0  (in the extended sense),
    C(F_lambda) -> f(0).
If D_0 is finite, (C(F_lambda)-f(0))/lambda->0 as well.

Proof: if F_0 attains f(0), comparison gives f(lambda)<=f(0)+lambda O(F_0), so D_0<=O(F_0). For any positive-lambda optimizer, C(F_lambda)>=f(0), hence O(F_lambda)<=(f(lambda)-f(0))/lambda<=D_0. If D_0 is finite, the loads have uniformly bounded total mass, at most psi(X²)+D_0, so their tagged joint measures have weakly convergent subnets along any sequence lambda downarrow 0. Tagged divergence is preserved. Weighted and unweighted penalties are weakly lsc, so the limit has C<=f(0), O<=D_0. Delete singular tags for excess or redistribute their circulation for mismatch, as in §1. The resulting family attains f(0) with O<=D_0, hence equality. If a sequence of positive-lambda optimizers had O tending to a limit strictly less than D_0, the same compactness argument would contradict minimality of D_0. When D_0=infinity, any bounded-O subsequence would imply attainment and thus finite D_0, contradiction. Finally C(F_lambda) is between f(0) and f(lambda), and in the finite-derivative case its excess divided by lambda is exactly the difference between the secant slope and O(F_lambda), tending to zero.

For every fixed lambda>0, the set of possible O-values among optimizers is a compact interval [O_min,O_max], equal to the concave superdifferential interval [f'_+(lambda),f'_-(lambda)]. To prove compactness, take joint optimizers with lambda_i->lambda>0 and extract a weak limit using the mass bound from f(lambda_i). Both C and O are lsc; their positive combination tends to f(lambda), so the limit is optimal, and neither individual penalty can drop (otherwise the sum would drop). After passing to a subsequence where the two bounded penalties converge, they therefore converge to those of the limit. Singular removal for excess cannot decrease either at a positive-lambda optimum. Convex combinations of two joint optimizers remain optimal, with both penalties affine along their segment by convexity and positivity of lambda. This gives the interval. Each optimizer provides a supergradient O via f(t)<=f(lambda)+(t-lambda)O. Conversely, compare optimizers at t with lambda, let t approach lambda from above or below and use the just-proved compactness; the endpoint secant limits are the min and max respectively. Thus at differentiability points every optimizer has the same unweighted penalty f'(lambda).

The criterion is sharp: a zero-weight limit can have finite objective while the necessary load diverges, and this occurs exactly when the right derivative is infinite.

## 4. Explicit path-length characterization when capacity is zero

Assume w continuous nonnegative, psi=0. For c=(s,t) define d_n(s,t) as the minimum cost of a path with exactly n edges (n>=1), obtained on the compact set X^{n-1} of intermediate vertices; d_n is continuous. Let d_0=0 on the diagonal and infinity elsewhere, and d=inf_{n>=0}d_n. This is a bounded Borel quasi-pseudometric with d<=w, by concatenation and the direct path. Let ell(s,t)=min{n>=0:d_n(s,t)=d(s,t)}, infinity if no finite minimum. It is a Borel extended nonnegative integer function.

Then f(0)=sigma(d) and the infimum is attained iff int ell d sigma<infinity. When attained, the smallest total load mass of an optimizer is exactly int ell d sigma. More generally the derivative D_0 from §3 is precisely that integral in the extended sense.

For finite N choose the smallest n<=N achieving the best truncated cost and a Borel minimizing path. Such selections exist because the continuous fixed-n optimization on a compact metric fiber has a closed graph of minimizers with nonempty compact sections; the standard Borel compact-section selection theorem applies. Choose the zero-edge diagonal path when appropriate. The resulting Borel kernels have total load mass at most N sigma(X²). Their costs decrease to sigma(d) by dominated convergence (bounded direct cost). Weak duality gives the opposite inequality. If ell is integrable, it is finite almost everywhere, so select a minimizing path of length ell on each corresponding Borel level set and patch the null exceptional pairs by direct paths. Its mass is int ell d sigma and cost sigma(d).

Conversely, for any optimal finite-load family apply the tagged killed-kernel construction to get finite paths with endpoint measure sigma off the diagonal and edge occupation dominated by L. Diagonal demand can be represented by zero paths. Each path costs at least d(s,t); since w>=0 and the occupation is dominated by L, the expectation of the path cost is at most sigma(d), so equality holds and almost every path must realize d(s,t). Its length is at least ell(s,t). Integrating shows int ell d sigma<=L(X²)<infinity. This proves the equivalence and minimum-mass assertion, and §3 gives the derivative formula also in the nonattaining case.

Example: X=[0,1], sigma=delta_(0,1), w(x,y)=|x-y|^p for p>1. Jensen's inequality for the absolute edge increments (sum at least one), with equality for evenly spaced monotone paths, gives d_n(0,1)=n^{1-p}. Hence d=0 but ell=infinity, and for lambda>0,
    f(lambda)=min_{n>=1 integer} [n^{1-p}+lambda n].
Minimization over positive real n has stationary point n*=((p-1)/lambda)^{1/p}; rounding to an integer changes the leading asymptotic by a factor tending to one. Therefore
    f(lambda) ~ p (p-1)^{(1-p)/p} lambda^{(p-1)/p},
and optimal unweighted load diverges. For p=2 the leading constant is 2. This supplies explicit sharp nonattainment/regularization asymptotics rather than only an example of nonclosedness.

## 5. Formal status and scope

[SignedTriangle36.lean](../sims/SignedTriangle36.lean) exact blob fd796c13d51bcc6a9fbbb598007be988ddc9e084, Lean 4.36.0-rc2 with warningAsError=true, exit 0. Twenty-one named axiom reports, only standard propext, Classical.choice, Quot.sound. It checks signed potential maxima, reverse caps, scaling and convexity, basepoint gauge, exact asymmetric clipping support algebra, penalty derivative inequalities, and signed path telescoping over rational scalars. The earlier DirectedMetric36.lean proves the scalar limsup-sum inequality without requiring nonnegative terms. Measure-theoretic compactness, separation, selection, and real asymptotics in this manuscript are rigorous analytic proofs but not end-to-end Lean formalizations. All companion claims need independent mathematical review and scoped literature priority. The exact-norm signed representation is a strengthening of a Lovász candidate, not an additional original question or count.
