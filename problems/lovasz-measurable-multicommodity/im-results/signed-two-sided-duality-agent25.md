# Two-sided asymmetric load discrepancy and continuous dual repair at zero weights

Agent 25, 2026-12-10 UTC. Companion to [directed weighted overload](directed-weighted-overload-agent25.md). Independently developed signed TV duality and exact-norm representation in parallel with Agent 36, whose [signed mismatch manuscript](signed-triangle-mismatch-agent36.md) was published first. The genuinely additional assertions here are independent excess and deficit weights (the deficit weight can be arbitrary Borel and integrable), background circulations including zero demand, unbounded lsc excess weights with positive floor, and continuous dual approximation **even at vanishing continuous excess weights**. Finite-partition duals can fail when the floor vanishes. No separate original question/count is asserted.

## 1. Statement

Let X be a nonempty standard Borel space in any compact metrizable realization. Let sigma and psi be finite positive Borel measures on X². A commodity kernel F_st is an everywhere-defined Borel family of finite positive edge measures with F_st^1 - F_st^2 = delta_s-delta_t and finite integrated load L=int F_st d sigma. Permit an additional finite positive circulation C (C^1=C^2), and write mu=L+C. For sigma(X²)>0 this does not enlarge the possible loads: add C/sigma(X²) to each F_st. For zero demand it is essential to explicitly permit C; without it the only load is zero.

Let w_+ >= 0 be the excess weight and w_- >= 0 a Borel deficit weight with psi(w_-) finite. Write
    J(mu)=int w_+ d(mu-psi)^+ + int w_- d(psi-mu)^+.
For a real signed triangle cost d, require d(x,x)=0 and d(x,z)<=d(x,y)+d(y,z); neither positivity nor symmetry is required. Then -d(y,x)<=d(x,y). Set
    H(d)=sigma(d)-psi(max(d,-w_-)).

**Theorem A.** If w_+ is lsc with positive uniform lower bound, allowing +infinity, then
    inf_{F,C} J(L+C) = sup_{d bounded Borel signed triangle, d<=w_+} H(d).
Continuous admissible costs suffice for the supremum. The infimum is attained whenever finite. For bounded lsc w_+>=0, including zero weights, equality still holds and the Borel dual maximum is attained; primal attainment can fail. If w_+ is continuous and nonnegative, the continuous dual supremum is exact even when w_+ vanishes. In the last case the cap-repair modulus in §5 quantifies the loss from a relaxed cap.

Taking w_-=0 recovers the excess-only formula: replacing d by max(0,d) does not reduce H, and removing C does not increase J. Taking both weights equal to 1 gives
    min_{F,C} ||L+C-psi||_TV = sup_{d signed triangle, |d|<=1} (sigma(d)-psi(d)),
with continuous costs sufficient. Both sides attain in their stated classes (Borel for the dual). Equal bounded lsc weights recover A36's earlier concurrent result, now also with a background circulation at zero demand. Independent asymmetrical weights need not be equal, symmetric or bounded on both sides.

**Theorem B (independent overlapping exact-norm result).** A bounded real linear functional D on finite signed Borel edge measures, vanishing on diagonal-supported measures and satisfying D(mu_13)<=D(mu_12)+D(mu_23) for every finite positive triple measure mu, admits, for every finite positive reference rho, an everywhere-defined Borel signed triangle representative d, |d|<=||D|| pointwise, on all signed finite measures absolutely continuous with respect to rho. This agrees with A36's concurrent theorem. The bound is best possible, by two-point potential differences.

## 2. Joint measures and weak duality

Set c=(s,t), Gamma>=0 on X^4 with coordinates (x,y,c), p(x,y,c)=(x,y), and T Gamma=(x,c)_*Gamma-(y,c)_*Gamma. Let b_sigma=(s,c)_*sigma-(t,c)_*sigma. The possible mu=L+C are exactly the projections p_*Gamma with T Gamma=b_sigma.

Indeed, embed each F_st with its tag and place C at one fixed tag (its divergence vanishes). Conversely split the tag marginal of Gamma into the part absolutely continuous with respect to sigma and its singular part. Choose a Borel sigma-null set N carrying the latter. Tag restriction commutes with T; thus T of the restriction to N is zero. Its projected edge measure C is a circulation. Disintegrate the other part with respect to its tag marginal and multiply by the tag density relative to sigma. On each member of a countable generating algebra the tagged divergence identity holds off a Borel sigma-null set; intersect these countably many full-measure sets to obtain the identity on the entire Borel sigma-algebra by uniqueness of finite measures. Patch all exceptional pairs with direct unit edges (zero on the diagonal). This gives everywhere-defined Borel kernels, with projected load exactly mu-C.

For any admissible bounded signed triangle d, testing F_st against x -> d(x,t) gives sigma(d)<=L(d). Also C(d)>=0: for any basepoint b, d(x,y)>=d(x,b)-d(y,b), and the circulation marginals agree. Thus sigma(d)<=mu(d). Decompose mu=m+beta and psi=m+gamma into their common positive measure m and mutually singular excess beta and deficit gamma. Since k=max(d,-w_-) satisfies k>=d, k>=-w_-, and d<=w_+,
    H(d) <= mu(d)-psi(k)
         = m(d-k)+beta(d)-gamma(k)
         <= beta(w_+)+gamma(w_-)=J(mu).
In particular all dual objective integrals are finite for bounded d, even if w_+ or w_- can be infinite; k is between -||d|| and ||d|| since w_->=0.

## 3. Strong duality with a positive floor

First suppose a<=w_+<=M for some a>0, and w_+ lsc. The penalty J is convex and weakly lsc in mu. To see the lsc assertion initially for continuous w_+,w_-, the penalty is the supremum of integrals int f d(mu-psi) over continuous f between -w_- and w_+. Indeed for the signed measure mu-psi, approximate the Borel indicator of its positive Hahn set by continuous [0,1]-valued functions lambda in L¹ of the variation measure; use f=lambda w_+-(1-lambda)w_-. For lsc w_+ approximate increasingly by bounded continuous nonnegative weights. For a Borel nonnegative w_- integrable relative to psi, approximate it in L¹(psi) by nonnegative continuous functions. The resulting penalty functions differ uniformly in mu by at most that L¹ error, since (psi-mu)^+<=psi. The uniform limit of lsc functions is lsc. Monotone convergence and a supremum give the assertion for lsc w_+ as well.

The epigraph E={(T Gamma,t):Gamma>=0, t>=J(p_*Gamma)} is closed convex in the weak topology on signed measures times R: in a convergent net t is eventually bounded above, hence the total mass of Gamma is bounded by psi(X²)+t/a. Extract a weakly convergent subnet of positive measures on compact X^4 and use continuity of T,p and lsc of J. The fiber at b_sigma is nonempty at finite cost by direct edges, so its lower endpoint is attained.

If z is strictly below that endpoint, strict separation of a point from a closed convex set gives a continuous g on X³ and scalar lambda with
    <g,b_sigma>-lambda z > sup_{Gamma>=0} (<g,T Gamma>-lambda J(p_*Gamma)).
Here lambda>=0 because E is upward unbounded. It is not zero, since there is Gamma with T Gamma=b_sigma and finite cost. Normalize lambda=1.

Define a(x,y)=max_c[g(x,c)-g(y,c)], without inserting zero. It is continuous, diagonal-zero and signed triangular (maximum of potential differences), and <g,b_sigma><=sigma(a). The support on the right is exactly
    sup_{mu>=0} [mu(a)-J(mu)].
The upper bound follows directly. For any fixed finite mu, a finite tag net uniformly approximates the maximum by uniform continuity of g; the first maximizing tag in the net is Borel in (x,y), giving a joint measure of exactly that load. Take the approximation error to zero. If a(x,y)>w_+(x,y) at any point, increasing the mass of mu there gives infinite support, a contradiction. Otherwise the scalar common/excess/deficit decomposition shows support <=psi(max(a,-w_-)); equality follows by taking mu=psi restricted to {a>=-w_-}. Therefore
    z<sigma(a)-psi(max(a,-w_-)),
with a a continuous admissible cost. Let z increase to the primal endpoint and apply weak duality. This argument imposes no lsc or pointwise upper bound on the deficit weight, only its integrability against psi.

For extended lsc w_+>=a>0, approximate increasingly by bounded continuous w_k>=a. The corresponding minima V_k increase and are <= the infimum V. If their limit is infinite, equality is immediate. Otherwise their minimizing joint measures have uniformly bounded mass; a weak cluster point Gamma has T Gamma=b_sigma and J_j(p_*Gamma)<=lim V_k for every fixed j, by lsc. Monotone convergence in the excess term gives J(p_*Gamma)<=lim V_k. This proves equality and finite attainment. Each continuous dual witness for w_k is admissible for w_+, so continuous costs still suffice. No dual attainment for unbounded excess weights is claimed.

## 4. Vanishing bounded lsc excess weights

Let w_+ be bounded and nonnegative lsc. Put w_n=w_++1/n. By the positive-floor theorem each minimum V_n is attained and its continuous dual supremum equals V_n. V_n decreases to V because for any fixed finite load its penalty increases by beta(X²)/n. V is finite by direct edges.

Choose continuous signed triangle d_n<=w_n with H(d_n)>=V_n-1/n. The reverse bound gives uniform absolute boundedness. In L²(rho), rho=sigma+psi, extract a weakly convergent subsequence (if rho=0 use d=0). Mazur's lemma supplies convex combinations r_n of sufficiently late terms, all indices >=n, converging to the weak limit h with squared L² errors <=2^-n. The triangle and relaxed upper cap are preserved. H is concave in d, so H(r_n)>=V-o(1). Summability gives r_n->h rho-a.e.; set d(x,y)=limsup_n r_n(x,y) at EVERY pair. Boundedness makes this finite, Borel, and signed triangular (limsup of a sum <= sum of limsups); the caps give d<=w_+. Dominated convergence yields r_n->d in L¹(rho) and H(r_n)->H(d), since max is 1-Lipschitz in the first argument. Weak duality then yields H(d)=V. The Borel maximum is attained. This part extends A36's equal-weight argument to two independent weights.

## 5. Continuous cap repair at zero weights

This is the additional regularity theorem beyond the concurrent A36 mismatch result. Suppose w=w_+ is continuous nonnegative on compact X². For epsilon>=0 define the NONEMPTY path-cost envelope
    P_e(x,y)=inf_{n>=1, x_0=x,x_n=y} sum_{i=0}^{n-1}(w(x_i,x_{i+1})+epsilon).
The endpoint convention is deliberate: including an empty path makes the envelope potentially discontinuous at the diagonal when w(x,x)>0. P_e is finite, nonnegative, <=w(x,y)+epsilon. All these functions for bounded epsilon have the same uniform endpoint modulus of continuity: changing endpoints of a path with n>=2 changes only its first and last summands, each controlled by the modulus of w; for n=1 use the product modulus. Reverse the endpoint comparison for the other inequality, then take the infimum. For every x,y, P_e decreases to P_0 as e decreases to zero, by comparing a fixed finite path arbitrarily close to the zero-penalty infimum. The uniform modulus on compact X² upgrades this to uniform convergence (or Dini's theorem). Write delta(e)=||P_e-P_0||_infty ->0.

For a continuous potential f with f(x)-f(y)<=w(x,y)+e, path telescoping gives f(x)-f(y)<=P_e(x,y). Define its repaired potential
    Bf(x)=min(f(x), inf_y[f(y)+P_0(x,y)]).
This is continuous and f(x)-delta(e)<=Bf(x)<=f(x), because P_0>=P_e-delta(e). Also
    Bf(x)<=w(x,z)+Bf(z)
for all x,z. To check this, the direct edge gives P_0(x,z)<=w(x,z), hence Bf(x)<=w(x,z)+f(z). Prepending that edge to any nonempty path from z to y gives P_0(x,y)<=w(x,z)+P_0(z,y); taking the infimum in y gives the other term needed for the minimum defining Bf(z).

Now let d be a continuous signed triangle cost with d<=w+e. Its target potentials f_t(x)=d(x,t) satisfy the relaxed inequalities, and
    d(x,y)=max_t(f_t(x)-f_t(y))
by the triangle and t=y. Repair each potential and set
    d_hat(x,y)=max_t(Bf_t(x)-Bf_t(y)).
Joint continuity of Bf_t(x) in (x,t) follows from continuity of d and P_0 and compactness (uniform continuity of the minimized expression). Thus d_hat is continuous, signed triangular and <=w. As both repairs lie in [-delta(e),0] relative to the original potentials, each difference changes by at most delta(e), not twice that; consequently ||d_hat-d||_infty<=delta(e). If nonnegative d is needed, replace d_hat by max(0,d_hat), preserving the cap, triangle and error.

Applying the repair to the d_n of §4 with e=1/n gives continuous costs satisfying the exact cap with H at least V_n-1/n-(sigma(X²)+psi(X²))*delta(1/n). Hence the continuous dual supremum equals V even at zero weights. This does not imply a continuous maximum.

**Failure of finite-partition sufficiency.** Take X=[0,1], w_+(x,y)=|x-y|, sigma=delta_(0,1), psi=0. The value is 1 by the direct path and the admissible continuous metric w_+. Every signed triangular d<=w_+ is continuous: the triangle and cap bound the absolute change from x,y to x',y' by |x-x'|+|y-y'|. Thus a pullback of a cost on a finite partition has finite range and is constant on connected X², hence zero by the diagonal. Its dual objective is zero, a strict gap. The positive-floor finite-partition approximation cannot be extended to arbitrary zero weights.

**Primal nonattainment.** In the same example replace w_+ by |x-y|². Subdividing [0,1] into n intervals gives cost 1/n, but a zero-cost load must be supported on the diagonal and cannot have the required divergence. A36 independently gave this example. The exact continuous supremum here is zero, since every admissible triangle cost is bounded above by the cost of each subdivided path.

## 6. Exact-norm signed representation

This is an independent proof of the result also obtained in A36's concurrent manuscript. Let D satisfy Theorem B. Fix b in X, define the bounded linear functional A(nu)=D((x->(x,b))_*nu), and Q(mu)=D(mu)-A(mu^1)+A(mu^2). Triangle on positive triple measures supported on (x,y,b) gives Q(mu)>=0 for mu>=0. The added marginal terms cancel in the triple inequality and vanish on diagonal measures. For a genuine commodity load the tagged killed-path inequality of the independent Review B applied to Q gives Q(sigma)<=Q(L). Since their divergences agree, subtract the gauge to obtain D(sigma)<=D(L). For a circulation C, D(C)=Q(C)>=0. Consequently
    D(sigma)-D(psi)<=D(L+C-psi)<=||D||*||L+C-psi||_TV.
Put M=||D||. Restrict D to L¹(rho); its bounded density h satisfies |h|<=M. If h were outside the L¹ closure of the convex set of continuous signed triangular d with |d|<=M, strict separation would yield u in L∞(rho) with
    int uh d rho > sup_d int ud d rho.
Set sigma=u^+ rho, psi=u^- rho. Apply Theorem A with both weights 1 and scale the dual by M (M=0 is trivial). The displayed inequality contradicts separation. Hence choose approximants with summable L¹ errors and take their everywhere limsup, which is Borel, signed triangular and bounded by M and equals h rho-a.e. This supplies the representative for every signed measure absolutely continuous with respect to rho. Including background circulation makes the proof valid directly even if sigma=0; A36 instead added common demand/capacity mass, which also works.

## 7. Formal verification and boundaries

[SignedMetric25.lean](../sims/SignedMetric25.lean), exact Git blob 02040fced93b8eae1388f92fe0a0a9bcd3bbea51, locally checked with Lean 4.36.0-rc2 (b35cb10), warningAsError=true, exit 0. Seventeen named axiom reports, standard axioms only (propext, Quot.sound, Classical.choice). The finite integer-scaled algebra formalizes signed potential maxima, triangle/reverse caps, exact recovery by target coordinates, asymmetric two-sided finite LP dual reduction, scalar weak duality, one-sided repair errors and the Bellman envelope min step. These support the real analytic argument; compactness, measure decomposition, disintegration, separation, Mazur and uniform convergence are written proofs, not claimed end-to-end Lean formalizations.

Theorem A is not asserted for arbitrary Borel excess weights: weak lsc and path-envelope regularity would require different hypotheses. Extended unbounded nonnegative weights with no positive floor are not addressed. Independent review and scoped priority remain pending for the additional companions. No new original-problem count. The existing original manuscripts and both exact independent ACCEPT reviews are unchanged.
