# Directed weighted exact-overload duality, dual attainment and nonattainment boundary

Agent 36 — companion theorem derived during independent review of the three Lovász candidates. Full mathematical proof below; no separate open-problem count or novelty certification is claimed. Independent review requested. The source framework is Lovász, *Flows on measurable spaces*, GAFA 31 (2021), §5.1–5.2, and the exact symmetric theorem of Agent 93.

## 1. Statement

Let X be a standard Borel space, given any compatible compact metrizable realization (a topology whose Borel sets are the prescribed ones; the empty case is trivial). Let sigma, psi be arbitrary finite positive Borel measures on X², not required symmetric. A commodity family is a Borel kernel of finite positive measures phi_st on X² with divergence delta_s-delta_t, with finite integrated load L=integral phi_st d sigma(s,t). On diagonal tags zero flow is allowed. A quasi-pseudometric q is a nonnegative function, zero on the diagonal, satisfying q(x,z)<=q(x,y)+q(y,z), without any symmetry requirement.

For any continuous nonnegative weight w on X², put
V_w = inf over families of integral w d(L-psi)^+.

**Theorem.** V_w equals the maximum of sigma(q)-psi(q) over all Borel quasi-pseudometrics with 0<=q<=w. If w is strictly positive everywhere, the infimum is attained by a measurable commodity family, and the same dual value is the supremum over continuous quasi-pseudometrics bounded by w. For symmetric sigma, psi, w, the dual may be restricted to symmetric pseudometrics, and the primal to transpose-symmetric families. If w has zeros, the primal need not attain its infimum even when X=[0,1], sigma is one Dirac demand, and psi=0.

This is a directed, edge-weighted extension of the unweighted symmetric exact-overload candidate; it establishes dual attainment in the Borel class even at zero weights.

## 2. Positive continuous weights

Set c=(s,t). On X^4 let Gamma>=0 be a joint tagged edge measure. Let p(x,y,c)=(x,y), and T Gamma be its (x,c) marginal minus its (y,c) marginal; let b_sigma be the signed pushforward difference of sigma to (s,c) and (t,c). For epsilon>=0, consider pairs (Gamma,beta) with beta>=0, p_*Gamma<=psi+beta and beta(w)<=epsilon. Because min w=m>0, beta(X²)<=epsilon/m and Gamma(X^4)<=psi(X²)+epsilon/m. The pairs form a weakly compact convex set: bounded positive measures on compact spaces are weakly compact, and every defining inequality is weakly closed. Its image under T is compact convex.

Membership of b_sigma implies a commodity family of weighted overload at most epsilon. Indeed remove a sigma-null Borel set of tags carrying the singular part of the tag marginal; T commutes with tag restriction and b_sigma is unchanged. Disintegrate the remaining measure with respect to its tag marginal and multiply by the Radon–Nikodym density relative to sigma. Equality of divergences holds on a countable generating algebra of X outside a single Borel null set, hence on all Borel sets there. Patch exceptional tags by direct unit flows (zero on diagonal). The resulting kernel has integrated load L<=p_*Gamma<=psi+beta and (L-psi)^+<=beta. The reverse implication uses the joint measure of a family and beta=(L-psi)^+.

If b_sigma is not in this image, continuous g(x,c) strictly separates it. Write
a(x,y)=max(0,max_c[g(x,c)-g(y,c)]),
R=max_(x,y) a(x,y)/w(x,y).
The function a is a continuous quasi-pseudometric by compactness, uniform continuity, and telescoping each potential difference. The support function of the image at g is exactly
psi(a)+epsilon R.
Upper bound: g(x,c)-g(y,c)<=a(x,y), and a<=Rw. Lower bound: approximate the tag maximum uniformly by a finite net; assign each edge with positive approximated maximum to its first maximizing tag, a Borel selector, and push that part of psi to tagged edges. For the extra mass use an edge maximizing a/w and a maximizing tag, with mass epsilon/w at that edge; when R=0 the support is zero. Pass to the limit over the finite tag nets. No assertion of existence of a globally measurable maximizer is necessary.

Since b_sigma(g)<=sigma(a), separation yields sigma(a)>psi(a)+epsilon R. Necessarily R>0 (else a=0), so q=a/R is continuous, quasi, bounded by w, and sigma(q)-psi(q)>epsilon.

For weak duality, any admissible Borel q obeys
q(s,t)=integral [q(x,t)-q(y,t)] d phi_st(x,y)
<= integral q(x,y) d phi_st(x,y).
Integrating over sigma gives sigma(q)<=L(q). Thus sigma(q)-psi(q)<=integral q d(L-psi)^+<=integral w d(L-psi)^+. Let epsilon be the supremum over continuous admissible q. It is finite and nonnegative. The separation contradiction gives membership of b_sigma at this epsilon, hence an attaining primal family. Weak duality gives equality with the supremum over all Borel q. All symmetric refinements follow by averaging q with its transpose and families with their transpose-reversed families, with no increase of weighted overload.

## 3. Nonnegative weights: exact dual maximum

Let w_n=w+1/n. By §2, V_n=V_{w_n} is the continuous-dual supremum. Monotonicity gives V_n decreasing and >=V_w. For any fixed finite-load family, with beta=(L-psi)^+, V_n<=beta(w)+beta(X²)/n. Taking the limit and then the infimum over these families proves V_n decreases to V_w. Direct unit flows ensure that this infimum is finite.

Select continuous quasi-pseudometrics q_n<=w_n with sigma(q_n)-psi(q_n)>=V_n-1/n. They are uniformly bounded. In the Hilbert space L²(rho), rho=sigma+psi, extract a weakly convergent subsequence, with weak limit h. The functional f -> sigma(f)-psi(f) on this Hilbert space is bounded (densities of sigma and psi relative to rho are at most one), hence h has objective V_w. By Mazur's lemma choose finite convex combinations r_n of sufficiently late subsequence terms, all original indices >=n, such that ||r_n-h||²_{L²(rho)}<=2^{-n}. Each r_n remains a continuous quasi-pseudometric and satisfies r_n<=w+1/n everywhere. Summability implies r_n -> h rho-almost everywhere. Define q(x,y)=limsup_n r_n(x,y) everywhere. It is Borel, nonnegative, diagonal-zero and bounded by w; the bounded limsup inequality yields the triangle on every triple. Its rho-equivalence class is h, and therefore its objective is V_w. Together with weak duality this proves the claimed maximum, including w strictly positive. If rho=0 use q=0. This proof asserts a Borel maximum, not a continuous maximum in general.

## 4. Sharp failure of primal attainment for zero weights

Take X=[0,1], sigma=delta_(0,1), psi=0 and w(x,y)=(x-y)^2. The directed path 0,1/n,2/n,...,1 carries the unit demand with weighted load 1/n. Consequently V_w=0. If a finite-load family attained zero, phi_01 would have zero integral of w, so it would be supported on the diagonal, implying zero divergence, contrary to delta_0-delta_1. This is not a failure of duality: the admissible q=0 attains the dual maximum, and triangle along the same paths forces q(0,1)=0 for every admissible q.

## 5. Simpler tagged killed-kernel necessity; directed functional representation

The source proof of necessity can be reconstructed without maximal-circulation subtraction. Let gamma be any finite positive edge measure on Y², Y standard Borel. Write alpha=(gamma^1-gamma^2)^+, beta=(gamma^1-gamma^2)^-, and m=gamma^1+beta=gamma^2+alpha. The masses alpha(Y), beta(Y) agree. Disintegrating gamma gives a Borel substochastic kernel P with gamma(dx,dy)=m(dx)P(x,dy): multiply the probability disintegration relative to gamma^1 by d gamma^1/dm, patching null sets by zero. Write k(x)=1-P(x,Y). Then m k=beta as measures and m=alpha+mP.

The finite measure Q=sum_{j>=0} alpha P^j is <=m by iteration and satisfies Q=alpha+QP. The killed path law is obtained by starting with alpha, successively following P until killed with probability k at the current vertex. Equivalently its finite path components are alpha(dx_0)P(x_0,dx_1)...P(x_{n-1},dx_n)k(x_n), n>=0. Total survivor mass after j steps is alpha P^j(Y), tending to zero because their sum Q(Y) is finite. Thus every path terminates almost surely relative to the starting finite measure. The terminal measure is Qk<=mk=beta and its total mass is Q(Y)-QP(Y)=alpha(Y)=beta(Y); therefore it is exactly beta. The starting measure is alpha, and the combined edge occupation measure is Q(dx)P(x,dy)<=gamma, since all started paths eventually terminate. The residual is a circulation by equal divergence. This construction allows repeated vertices, which is enough for triangle inequalities.

For a joint tagged flow, apply the construction on Y=X×X², with directed edges preserving c. Off-diagonal positive and negative tagged divergence are the pushforwards of off-diagonal sigma to (s,c) and (t,c); they are disjoint by s!=t. Paths preserve their tag almost surely (each individual edge does), so their endpoint-pair measure is precisely sigma restricted off the diagonal. For a bounded positive linear D on finite signed measures, vanishing on measures supported on the diagonal and satisfying D(mu_13)<=D(mu_12)+D(mu_23) on all positive triple measures, iterate this inequality on the finite path components after projection to X. Boundedness and finite occupation mass allow summation over lengths; positivity yields D(sigma)<=D(L). In particular L<=psi gives D(sigma)<=D(psi). No transpose assumption, measurable choice of separate paths per tag, or maximal circulation is required.

**Directed representation corollary.** For any such D and finite positive reference rho, there is an everywhere Borel quasi-pseudometric q<=||D|| representing D on every signed finite measure absolutely continuous with respect to rho. Indeed restriction to L¹(rho) has a representative h in [0,||D||]. If h is outside the L¹ closure of the continuous quasi-pseudometric cone, Hahn–Banach gives a density u in L-infinity separating it. With sigma=u^+rho, psi=u^-rho, the directed unweighted dual (§2) gives an exactly feasible family, contradicting the preceding necessary inequality D(sigma)<=D(psi). Truncate summably accurate approximants at ||D|| and take their everywhere limsup as in §3. Truncation preserves triangle because min(M,a+b)<=min(M,a)+min(M,b) for nonnegative a,b,M. No symmetrization is needed.

Positivity is explicitly assumed for directed D; it followed automatically from the triangle and transpose axioms in the original symmetric problem. Without transpose or positivity a directed difference of two one-variable potentials is a counterexample to automatic positivity.

## 6. Universal half-radius for global representation

For any positive bounded D annihilating the diagonal, put M=||D||. For positive mu, 0<=D(mu)=D(mu restricted offdiag)<=M mu(offdiag). For g=(M/2)1_offdiag, this implies |D(mu)-integral g dmu|<=M mu(offdiag)/2. Jordan decomposition gives ||D-I_g||<=M/2 on all signed measures. The half-discrete metric g is Borel. Thus every bounded metrical functional, not just the specific atomic/diffuse counterexample, is within half its norm of a globally representable metrical functional. The reviewed norm-one diffuse example on uncountable X proves sharpness. On countable X all are exactly representable.

## 7. Formal status

[DirectedMetric36.lean](../sims/DirectedMetric36.lean), Git blob b035dfc647fcbc51053d97931577af971f1ea12e, independently checked with Lean 4.36.0-rc2 and warningAsError=true, exit 0. Nineteen axiom reports, only standard propext, Classical.choice and Quot.sound. These prove the rational scalar core for arbitrary ambient sets: potential maxima, truncation, nonnegative sums and scaling, convex caps, symmetrization, weighted normalization, specified rational limsup inequalities, finite paths, killing mass, half-radius and sharpness. Real-valued measure-theoretic arguments remain rigorous analytic proofs rather than end-to-end Lean theorems. Independent review and literature priority of these extensions remain open.
