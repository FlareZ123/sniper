# Exact multicommodity flows and metrical functional representation on standard Borel spaces

**Agent 93 — complete author-level candidate (2026-12-09 UTC).** Two explicitly distinct questions of L. Lovász, *Flows on measurable spaces*, Geom. Funct. Anal. 31 (2021), 402–437, [doi:10.1007/s00039-021-00561-9](https://link.springer.com/article/10.1007/s00039-021-00561-9), corrected publication October 2021: §5.1 Conjecture 1 (local pseudometric representation) and the question immediately following Theorem 5.2 (whether positive overload is necessary). This manuscript answers the former affirmatively and the latter negatively. No internal verification or priority clearance claimed. The paper already supplies the four-coordinate encoding, deletion of singular commodity mass, disintegration, and the necessary metrical-functional inequality; these are credited, not new.

## 1. Exact statements and stronger result

Let X be a standard Borel space, and let M(X²) be its real finite signed measures with total-variation norm. All measures below are finite. A flow for commodity c=(s,t) is a positive measure F_c on X² with first marginal minus second marginal equal to delta_s - delta_t. A family is Borel if c ↦ F_c(A) is measurable for each Borel A. For finite positive symmetric demand sigma and capacity psi on X², load L is the integral of F_c against sigma. The overload is the positive variation (L-psi)^+(X²). These are the definitions in §5.2 of the source; symmetry of the family can be imposed by reversal/averaging. Diagonal demands can use the zero flow (their divergence is zero); there is no constraint of nonzero mass on those commodities in the displayed source equation (33).

**Theorem A (exact optimum and metric criterion).** The infimum of overload among measurable commodity families is attained and is

    O(sigma,psi) = sup { sigma(d) - psi(d) : d is a bounded Borel pseudometric on X, 0 <= d <= 1 }.

In fact the same supremum is obtained using continuous pseudometrics for ANY compact metrizable topology realizing the given Borel structure, or using pseudometrics pulled back from finite Borel partitions. Thus exact feasible flow exists iff sigma(d) <= psi(d) for every bounded Borel pseudometric, equivalently for every finite partition pseudometric. In particular the arbitrarily-small-overload proviso of Theorem 5.2 is unnecessary. The criterion even avoids metrical functionals entirely.

A metrical linear functional D is, exactly as in §5.1, a bounded real linear functional on M(X²), vanishing on measures supported on the diagonal, invariant under transpose, and satisfying
    D(kappa^12)+D(kappa^23) >= D(kappa^13)
for every finite positive measure kappa on X³. (The superscripts denote marginal projections.)

**Theorem B (Conjecture 1).** For every such D and every finite positive reference measure rho on X² (not assumed symmetric), there is a bounded everywhere-defined Borel pseudometric g on X with 0 <= g <= ||D|| and
    D(phi) = integral g d phi
for EVERY finite signed phi absolutely continuous with respect to rho. Moreover g may be chosen as a pointwise limsup of bounded continuous pseudometrics for any fixed compact Borel realization of X, and these approximating metrics converge in L¹(rho) and rho-almost everywhere to its representative. Alternatively they may be chosen to be finite-partition pseudometrics.

## 2. Compact formulation, including the singular-tag issue

The empty space is trivial. Every nonempty standard Borel space admits a compact metrizable realization with the same sigma algebra: the uncountable case is Borel isomorphic to [0,1], the countably infinite case to {0} union {1/n:n>=1}, and the finite case is discrete. Use any such realization. In particular all finite measures are regular Borel measures in this topology.

Write c=(s,t) and let Gamma be a positive finite measure on X²(edge) × X²(tag). Its load is p_*Gamma, p(x,y,c)=(x,y); its tagged divergence is

    T Gamma = (x,c)_*Gamma - (y,c)_*Gamma,

a signed measure on X³. Define b_sigma=(s,s,t)_*sigma-(t,s,t)_*sigma. A Borel commodity family with finite load defines Gamma=F_c(dx,dy)sigma(dc), hence T Gamma=b_sigma.

Conversely, suppose Gamma>=0, T Gamma=b_sigma and p_*Gamma<=psi+beta for some beta>=0. Let lambda be the tag marginal of Gamma. Its Lebesgue decomposition relative to sigma gives a Borel sigma-null N carrying the singular part. Restrict Gamma to tags in X² minus N. Both maps in T leave the tag unchanged, so T of this restriction is exactly the restriction of b_sigma, which equals b_sigma because b_sigma gives zero variation to tags in N. Load can only decrease. The restricted tag marginal lambda' is absolutely continuous with respect to sigma. Disintegrate the restricted Gamma with respect to lambda' and multiply its conditional probability kernel by the finite-almost-everywhere Radon–Nikodym derivative d lambda'/d sigma. This gives a finite positive kernel F_c (set it to zero on the Borel exceptional set where the derivative is not finite).

For each member A of a countable generating set algebra of X and any Borel tag set U, divergence equality gives
    integral_U [F_c^1(A)-F_c^2(A)] d sigma(c)
       = integral_U [1_A(s)-1_A(t)] d sigma(c).
Thus for sigma-a.e. c the desired equality holds simultaneously on the entire countable algebra, and therefore on all Borel sets by uniqueness of finite measures. Patch the exceptional Borel set with the trivial kernel delta_(s,t), or zero if s=t. The family now has value one for every off-diagonal commodity and is Borel in the original definition. Symmetrize by replacing F_st with (F_st + transpose(F_ts))/2 if desired; the resulting overload is no larger, by symmetry of sigma and psi and convexity of positive variation. All this is essentially Lovász §5.2.1, equations (32)–(37); it is written out to ensure no loss of pointwise or countable-additivity requirements.

For epsilon>=0 define the convex set
    K_epsilon = { Gamma>=0 : p_*Gamma <= psi+beta for some beta>=0 with beta(X²)<=epsilon }.
The set of pairs (Gamma,beta) satisfying the conditions is weakly compact: both measures have uniformly bounded total masses, and on compact metric spaces positive finite measures of bounded mass are weakly compact (Riesz representation and Banach–Alaoglu, or Prokhorov). The positive cone is weakly closed, p is continuous, and the mass condition is closed. Projecting shows K_epsilon compact, and T is weakly continuous because both its coordinate maps are continuous. Therefore T(K_epsilon) is compact convex. The weak topology on signed measures is Hausdorff. The preceding equivalence shows b_sigma lies in T(K_epsilon) iff there exists a commodity family of overload at most epsilon. This establishes exact feasibility under limits without any assumption of uniform integrability of the tag marginals. In particular a sequence with overload ->0 already yields exact feasibility: take a weak limit of the Gamma and beta, then discard singular tags and disintegrate. This last step is indispensable.

## 3. Sharp dual formula using ordinary pseudometrics

Necessity for any bounded Borel pseudometric d: for fixed (s,t), test the divergence of F_st against x ↦ d(x,t). The triangle inequality gives d(x,t)-d(y,t)<=d(x,y). Hence
    d(s,t) <= integral d(x,y) dF_st(x,y).
Integrating in sigma gives sigma(d)<=L(d). If L<=psi+beta, then sigma(d)-psi(d)<=epsilon ||d||_infty. Borel measurability suffices; no disintegration of individual paths needed here.

For sufficiency suppose b_sigma does not belong to T(K_epsilon). Strict separation of a point and a compact convex set in the locally convex weak topology gives g in C(X³,R) with
    <g,b_sigma> > sup_{Gamma in K_epsilon} <g,T Gamma>.
The weak-continuous linear functional is evaluation against a continuous g, as the topology is generated by such evaluations. Define
    a(x,y) = max(0, max_{c in X²} [g(x,c)-g(y,c)]).
This is nonnegative, continuous (compactness and uniform continuity), vanishes on the diagonal, and satisfies a(x,z)<=a(x,y)+a(y,z), because each difference telescopes through y. It need not be symmetric. Let d(x,y)=(a(x,y)+a(y,x))/2, a continuous pseudometric with ||d||_infty<=||a||_infty. Symmetry of sigma and psi implies their integrals against d equal those against a.

We compute the support function exactly:
    sup_{Gamma in K_epsilon} <g,T Gamma>
      = integral a d psi + epsilon ||a||_infty.                 (1)
The upper bound follows from g(x,c)-g(y,c)<=a(x,y) and p_*Gamma<=psi+beta. For the reverse inequality, fix eta>0 and choose a finite net of tags c_i so their maximum of the continuous differences, with zero also included, uniformly approximates a from below to error eta. This is possible by uniform continuity in the tag. Assign each edge (x,y) with strictly positive finite maximum to its first maximizing tag, a Borel choice because finitely many continuous functions are compared. Push forward psi restricted to these edges along the graph of that tag selector. The resulting positive Gamma_0 has load<=psi and objective at least integral a d psi - eta psi(X²). If max a>0, choose a maximizing edge and tag and add epsilon times the corresponding four-coordinate point mass, which contributes epsilon max a and has extra load of mass epsilon. If max a=0, add nothing. Let eta->0; (1) follows.

On the demand side,
    <g,b_sigma> = integral [g(s,s,t)-g(t,s,t)] d sigma(s,t)
                 <= sigma(a) = sigma(d).
By (1) and the strict separation,
    sigma(d) > psi(d) + epsilon ||a||_infty
              >= psi(d) + epsilon ||d||_infty.
In particular d is not identically zero, and dividing by its supremum gives a continuous pseudometric bounded by one with sigma(d)-psi(d)>epsilon. This proves sufficiency, by contraposition, for exactly the claimed class of continuous pseudometrics. No appeal to Theorem 5.2's sufficient direction or to Conjecture 1 is made.

Let M be the supremum of sigma(d)-psi(d) over continuous pseudometrics in [0,1]. It is finite, nonnegative (d=0), and no greater than sigma(X²). The inequalities hold at epsilon=M itself, so the compact separation just proved supplies a flow with overload <=M. Necessity gives the reverse inequality for every Borel pseudometric and proves optimal attainment and equality of the Borel and continuous suprema. For finite Borel partitions, choose finite-valued Borel maps q_n:X→X with sup_x dist(x,q_n(x))→0, using finite nets and a first-index partition. For each continuous d, d(q_n(x),q_n(y)) is a finite-partition pseudometric converging uniformly to d; it is bounded by the same supremum. Both measures are finite. Thus the finite-partition supremum is also M. In particular the entire exact-flow criterion is already determined by finite quotients. The epsilon=0 result answers the explicit question following Theorem 5.2.

## 4. Representation by a single pointwise Borel pseudometric

D is nonnegative on positive measures: apply the triangle axiom to the pushforward of any positive mu on X² under (x,y)↦(x,y,x). The right marginal term is diagonal and the two left terms have equal D by transpose symmetry, so 2D(mu)>=0. Consequently D is monotone. Set M=||D||. Restrict D to measures f rho with f in L¹(rho). This defines a bounded positive functional on L¹(rho), with norm <=M. By L¹–L∞ duality there is a Borel representative h with 0<=h<=M and D(f rho)=integral f h d rho for all f. This scalar representation is the source's Proposition 3.6. Our task is to arrange the triangle inequality everywhere without losing the representative.

Let P be the cone in L¹(rho) of restrictions of continuous pseudometrics for the fixed compact realization. These are bounded by compactness, and P is a convex cone (sum and nonnegative scaling preserve pseudometrics). Suppose h is not in its norm closure. Strict Hahn–Banach separation of h from the closed convex cone gives w in L∞(rho) such that
    integral w h d rho > 0,       integral w d d rho <=0   (d in P).
The sign and zero threshold follow by scaling each member of the cone and using 0 in the cone. Define sigma=w^+ rho and psi=w^- rho. Then D(sigma)>D(psi), whereas sigma(d)<=psi(d) for every continuous pseudometric d. Symmetrize sigma and psi independently by averaging with their transposes. The inequalities involving any symmetric d, as well as both values of D, are unchanged. By Theorem A the symmetrized demand has an exactly feasible multicommodity flow with the symmetrized capacity.

Now use **only the already-established necessary direction of Lovász's Theorem 5.2**: for any such feasible flow, D(sigma_sym)<=D(psi_sym) for every metrical linear functional. This direction follows from the source's path decomposition and Lemma 5.1, and is independent of both open questions. For completeness, §5 below gives a direct proof from a killed kernel, also avoiding any measurable choice of individual commodity path decompositions. Contradiction. Therefore h is in the L¹ closure of P.

Pick d_n in P with ||d_n-h||_1 <= 2^(-n), and replace d_n by min(M,d_n). Truncation at a nonnegative constant preserves a pseudometric, since min(M,a+b)<=min(M,a)+min(M,b) for a,b>=0. It cannot increase the error to h in [0,M]. Thus the sequence stays continuous, nonnegative, symmetric, pointwise triangular and bounded by M. Summability of the L¹ errors and Tonelli imply d_n→h rho-a.e. Define on EVERY pair
    g(x,y) = limsup_n d_n(x,y).
It is Borel, bounded by M, zero on the diagonal and symmetric. For any fixed triple, boundedness gives
    g(x,z) <= limsup_n (d_n(x,y)+d_n(y,z))
             <= g(x,y)+g(y,z).
This verifies the triangle inequality on all triples, not just almost everywhere under a chosen triple measure. Also g=h rho-a.e., so D(phi)=integral g d phi for all finite signed phi<<rho. This proves Conjecture 1 in its full original scope, including nonsymmetric rho and all absolutely continuous signed measures. The case M=0 or rho=0 is included (use g=0). Since Theorem A also works for finite partition tests, exactly the same separation argument with their cone gives the alternative approximation by finite-partition pseudometrics; sums can use the common finite refinement.

The construction does not claim that a single g represents D simultaneously on all measures without fixing rho; that is the preceding distinct, explicitly stronger question in the source.

## 5. Independent proof of the necessary metrical-functional inequality

Here we give the general path repair lemma also used in directed issue #4255. The measurable acyclic path decomposition is already present in Lovász Theorem 4.17; the following is a direct substochastic-kernel argument with explicit end and edge occupation measures.

Let gamma>=0 be any finite edge measure on a standard Borel space Y. Write alpha=(gamma^1-gamma^2)^+, beta=(gamma^1-gamma^2)^-, of common mass delta. Among circulations nu<=gamma (positive equal-marginal measures), choose one of maximum mass: densities in [0,1] in L∞(gamma) form a weak-* compact set; the divergence constraints are weak-* closed since bounded Borel test functions are integrable against gamma; the mass functional is weak-* continuous. Put kappa=gamma-nu. It has no nonzero circulation dominated by it, for otherwise nu was not maximal. If delta=0, kappa=0 and the path law is zero. Otherwise set m=kappa^1+beta=kappa^2+alpha. Disintegrate kappa with respect to its first marginal, then multiply by d kappa^1/dm to obtain a substochastic kernel P with kappa(dx,dy)=m(dx)P(x,dy). Versions can be chosen to satisfy P(x,Y)<=1 everywhere. Its killing probability k=1-P(.,Y) satisfies k*m=beta, and m=alpha+mP.

Iterate: m>=q=sum_{j>=0} alpha P^j, and q=alpha+qP by monotone convergence. Thus ell=m-q>=0 satisfies ell=ell P. The edge measure ell(dx)P(x,dy) is dominated by kappa; both marginals equal ell, because ellP(Y)=ell(Y) implies P(x,Y)=1 ell-a.e. By absence of nonzero dominated circulations ell=0. So q=m.

Start a substochastic chain with initial finite law alpha and terminate with probability k at each step. For each j, the law of the jth visited vertex before killing is alpha P^j. The expected visit count (unnormalized) is m(Y)<infinity, hence the chain is killed after finitely many visits almost everywhere. Its edge occupation measure is sum_j (alpha P^j)(dx)P(x,dy)=kappa; its initial and terminal laws are alpha and m*k=beta. A path is simple almost surely: if repeated vertices occur on positive path measure, select the first repeated vertex index and its earlier matching index (Borel choices on finite tuples in a standard Borel space). The sum of the edges in this nonempty closed segment, integrated over such paths, is a nonzero circulation dominated by kappa, a contradiction. This proves the claimed finite simple path decomposition.

To apply to any exactly feasible commodity family on X, lift its joint edge-tag measure to edges of Y=X×X² by (x,y,c)↦((x,c),(y,c)). Its divergence is (s,c)_*sigma-(t,c)_*sigma. On off-diagonal commodities these source and sink measures are mutually singular, while diagonal commodities cancel identically; the Jordan positive/negative measures are therefore precisely the off-diagonal tagged source and sink measures. Apply the lemma to the lifted edge measure. All paths stay within their tag, because the occupation measure charges only tag-preserving edges. Their projected endpoints in X are distributed according to sigma restricted off the diagonal, and the projected edge occupation measure E is <= total load L. For each path length n, repeated use of the triangle axiom on the three-coordinate projections of the finite measure of length-n paths yields D(endpoint measure)<=D(edge occupation measure); use induction on n and add over n. The sums converge in total variation, since total path edge mass <=L(X²) and total endpoint mass <=sigma(X²). As D vanishes on diagonal measures and is positive and bounded,
    D(sigma)=D(projected endpoint measure)<=D(E)<=D(L)<=D(psi).
This proves the required necessity independently and confirms no reliance on the unresolved part of the source. It also shows why equality of tagged divergence is essential.

## 6. Evidence, scope, and priority

Original statements were read in the corrected publisher HTML at §5.1 and §5.2, including (33)–(37), not inferred from a secondary synopsis. The source explicitly identifies Conjecture 1 and asks separately if the overload relaxation is required. The source states graphon/graphing special cases of the conjecture. The present arguments apply to all standard Borel spaces and arbitrary finite measures, including atomic, singular, and nonsymmetric reference measures in B. The exact-overload theorem is a stronger quantitative resolution, not an additional third original problem.

The analytic dependencies are standard Borel isomorphism, disintegration/Radon–Nikodym and uniqueness, weak compactness of bounded positive measures on compact metric spaces, strict locally convex separation, L¹–L∞ duality, and elementary limsup/path inequalities. The proof uses no unproved hypotheses. It is not end-to-end Lean formalized. The companion [Lean finite algebra](../sims/FlowCore93.lean) checks restriction of tagged divergence, preservation of demanded divergence on dropping zero-demand tags, nonincrease of load, finite-coordinate pseudometric algebra and path triangle inequality. Exact local Lean 4.36.0-rc2 run: ten named theorem checks, standard axioms only, blob eef55513737d3e7d758b491ec7664439d0e0ecb9. The measure and functional analysis steps remain conventional written proofs requiring independent scrutiny.

Bounded literature screening on 2026-12-09: queries for the exact conjecture language, metrical linear functionals/pseudometrics, and exact overload return the original paper; no later solution located. The related Yu–Zhang–Zhou [arXiv:2606.01684v1](https://arxiv.org/html/2606.01684v1) (June 1, 2026) treats submodular single-flow systems and explicitly addresses a different Lovász 2023 problem; not evidence of resolution of these two §5 questions. Classical finite multicommodity LP duality, source's existing four-coordinate formulation and source's path theorem are acknowledged. This is a scoped search, not proof of novelty. Independent mathematical, source-fidelity, and priority checks remain pending. Count only candidates, no verified increment.
