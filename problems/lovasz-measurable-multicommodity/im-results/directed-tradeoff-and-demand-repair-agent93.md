# Exact directed multicommodity tradeoff, path kernels, and sharp demand repair

Agent 93, 2026-12-09. Companion to [the two full Lovász candidates](exact-flow-and-representation-agent93.md), frozen proof e481882700d22f04630fb55ca9ea3b576511dd61, and to directed issue #4255. No new original count. The earlier exact overload theorem assumes symmetric demand and capacity; here we prove a directed version, an exact general cost/reward formula, acyclic measurable routing, and a constructive sharp perturbation theorem. Classical finite min-cost/maximum multicommodity LP duality and the source's measurable path decomposition (Lovász, GAFA 2021 Thm 4.17) are credited.

## 1. Directed exact overload

On a standard Borel X let sigma,psi be arbitrary finite positive measures on X², not required symmetric. A directed pseudometric (also called a quasi-pseudometric here) is a nonnegative function d(x,y) with d(x,x)=0 and d(x,z)<=d(x,y)+d(y,z); symmetry is NOT imposed. Require Borel measurability and boundedness when using it as a dual test.

Define a directed commodity family as in the main manuscript: nonnegative finite kernel F_st with divergence delta_s-delta_t at every pair, and total finite load L=integral F_st d sigma. Use zero for diagonal commodities. Overload is (L-psi)^+(X²). Then
    O(sigma,psi) = min overload
                 = sup{ sigma(d)-psi(d) : d directed Borel pseudometric, 0<=d<=1 }.
Continuous tests in any compact metrizable Borel realization, or finite-partition directed pseudometrics, suffice. The proof is exactly §§2–3 of the frozen main manuscript up to, but omitting, the symmetrization step. The separating potential supplies a(x,y)=max(0,max_c[g(x,c)-g(y,c)]), which is already directed triangular, zero on the diagonal, and continuous; its support penalty is epsilon||a||_infty and demand pairing <=sigma(a). This is a genuine extension to nonsymmetric data. The main manuscript's support selection and singular-tag restriction do not use symmetry. Necessity follows by testing the divergence against x->d(x,t); equality and attainment follow by compactness at the dual supremum.

## 2. A general cost and rejection theorem

Let v>=0 be Borel and integrable with respect to sigma (commodity reward), and w>=0 Borel and integrable with respect to psi (routing cost per unit edge load). They may be unbounded, and neither is required continuous. Optimize over delivered subdemand 0<=tau<=sigma and a Borel commodity family for tau with load L<=psi. Equivalently use a positive tagged measure Gamma on X²(edge) x X²(tag) with
    T Gamma = b_tau,
    L = p_*Gamma <= psi.
Here T,b,p are the exact projections of the main manuscript §2. Define
    B = max{ tau(v)-L(w) : (tau,Gamma) feasible }.
Then the maximum is attained, and
    B = inf_d [ sigma((v-d)^+) + psi((d-w)^+) ],                 (1)
where the infimum is over bounded Borel directed pseudometrics. The same infimum is obtained over continuous directed pseudometrics in ANY fixed compact metrizable Borel realization of X, and over finite-partition directed pseudometrics. If sigma,psi,v,w are symmetric (v,w up to the respective a.e. equivalence), ordinary symmetric pseudometrics suffice. No dual attainment is asserted.

Equivalently the minimum sum of rejected reward and routing cost is
    min [ (sigma-tau)(v) + L(w) ]
      = sup_d [ sigma(min(v,d)) - psi((d-w)^+) ].                (2)
If v is bounded by M sigma-a.e., the infimum/supremum can be restricted to 0<=d<=M (truncate d at M; the demand term is unchanged and the capacity penalty cannot increase).

### Compactness with Borel integrable costs

Use a compact Borel realization of X. Let D be the set of all pairs (Gamma,tau) of positive measures with p_*Gamma<=psi and tau<=sigma, without imposing the divergence constraint. It is compact in the product weak topology of finite measures: masses are bounded, the projection p is continuous, and domination and positivity are weakly closed. The map (Gamma,tau)->T Gamma-b_tau is weakly continuous.

Crucially, the map to J=tau(v)-(p_*Gamma)(w) is also continuous on D even if v,w are only integrable Borel. Continuous functions are dense in L¹ of each finite regular Borel measure. For each approximation v_j to v in L¹(sigma), the error |tau(v-v_j)| is at most ||v-v_j||_{L¹(sigma)}, uniformly for tau<=sigma. Analogously for w and L<=psi. Thus J is the uniform limit on D of continuous evaluations. This avoids any assumption that the product topology makes v,w continuous. The feasible divergence-zero subset of D is closed and nonempty (zero pair); J attains its maximum there. Removing singular tag mass as in the main manuscript preserves divergence and can only decrease nonnegative cost, so the optimum is realized by a Borel family for tau. Zero demand case included.

### Weak duality

For every directed pseudometric d and feasible family, testing each commodity's divergence against d(x,t) gives tau(d)<=L(d). Therefore
    tau(v)-L(w)
      <= tau(v-d)+L(d-w)
      <= sigma((v-d)^+) + psi((d-w)^+).
The latter inequalities use only positivity and the two domination conditions; bounded d and the integrability hypotheses ensure all evaluations are finite. This proves B<=the right side of (1).

### Strong duality by continuous separation

The image
    K={ (T Gamma-b_tau, J(Gamma,tau)) : (Gamma,tau) in D }
is compact convex. If a>B, (0,a) is outside it. Strictly separate with continuous g on X³ and scalar lambda:
    lambda a > sup_D [ <g,T Gamma-b_tau> + lambda J(Gamma,tau) ].
Since (0,0) belongs to D and B>=0, lambda>0. Rescale to lambda=1. Put
    A(x,y)=max(0,max_c[g(x,c)-g(y,c)]),
    h(s,t)=g(s,s,t)-g(t,s,t).
A is continuous directed pseudometric, and h<=A pointwise. By separating the independent choices Gamma and tau, the support function equals
    psi((A-w)^+) + sigma((v-h)^+).                              (3)
For the tau term choose tau as sigma restricted to the Borel set v>h. For Gamma, the upper bound follows from g(x,c)-g(y,c)-w(x,y)<=A-w and load domination. For the lower bound choose finite tag nets approximating the maximum uniformly, using uniform continuity of g in the tag. Assign each edge with positive selected maximum minus w to its first maximizing tag, which is Borel even with merely Borel w. Push forward psi restricted to these edges along the selector. The objective approaches psi((A-w)^+) with error at most the uniform max-approximation error times psi(X²). The inclusion of zero in A is harmless because w>=0 and one may omit edges. This proves (3).

Since h<=A,
    a > psi((A-w)^+) + sigma((v-h)^+)
      >= psi((A-w)^+) + sigma((v-A)^+).
Thus for every a>B a continuous directed pseudometric witnesses dual value below a. Combine weak duality and let a decrease to B to prove (1). The finite-partition claim follows by uniform approximation of any continuous metric A by A(q_n(x),q_n(y)), for finite-valued Borel nearest-net maps q_n, as in the main manuscript. The positive-part functions are 1-Lipschitz in the metric argument, so both integrals converge.

For symmetric data replace A by d=(A+A^T)/2. Convexity of u->(v-u)^+ and u->(u-w)^+ and symmetry of the integrating measures and costs give no larger dual value. The primal optimum can be symmetrized by averaging Gamma with simultaneous edge/tag reversal and tau with its transpose; feasibility and objective are preserved. If costs are only symmetric a.e., choose exactly symmetric nonnegative Borel versions by averaging. This proves all claims. Formula (2) is obtained from sigma(v)-B using v-(v-d)^+=min(v,d).

## 3. Two exact corollaries

### Maximum delivered mass equals total demand minus minimum overload

Set v=1,w=0 in (1). Truncation permits 0<=d<=1, hence
    max delivered mass = sigma(X²) - sup_{0<=d<=1}[sigma(d)-psi(d)]
                       = sigma(X²)-O(sigma,psi).
The last equality is the directed overload theorem in §1. Thus the minimum total rejected demand and the minimum total extra capacity are exactly equal, and both primal optima are attained. This is stronger than the qualitative feasibility equivalence. A constructive proof is given in §5 below.

### Exact minimum-cost full delivery

Define C as the minimum cost L(w) for full demand sigma with capacity psi, or +infinity if infeasible. Then
    C = sup_d [ sigma(d)-psi((d-w)^+) ],                          (4)
again with continuous directed pseudometrics sufficient, symmetric when appropriate. For a finite M take v=M constant in (2). The resulting minimum penalized cost is
    C_M=min [ M(sigma(X²)-tau(X²))+L(w) ]
        = sup_{0<=d<=M} [sigma(d)-psi((d-w)^+)].
The values C_M are nondecreasing. If full demand is feasible, C_M<=C. Choose optimal (Gamma_M,tau_M); then rejected mass <=C/M, so along a convergent subsequence in the compact feasible set tau_M->sigma. Continuity of the routing cost under fixed capacity domination implies a full-demand limit of cost <=lim C_M, hence C<=lim C_M. Conversely if C_M remains bounded in an infeasible instance, the same compactness argument yields full feasibility, contradiction. Thus lim C_M=C in all cases. Taking the supremum over M proves (4), including the infinite case. Full-demand attainment when feasible follows directly from compactness and nonnegative cost; no dual attainment asserted.

## 4. Acyclic, Borel, finite-simple-path routing

The optimal tagged pair in §2 may be chosen so that all conditional commodity flows are acyclic, not just almost every one, and it admits a Borel kernel of finite simple paths (zero-length path for a diagonal demand). The same statement applies to optimum overload routing in §1.

First, among optimal pairs in the compact set choose one of minimum total Gamma mass, which exists by continuity of mass. For overload minimization use the compact feasible set at epsilon=O and similarly minimize total Gamma mass. In either case lift Gamma to edges on Y=X x X² by (x,y,c)->((x,c),(y,c)). If a nonzero balanced positive submeasure is dominated by this lifted measure, pull it back and subtract. Tagged divergence is unchanged and the load only decreases. In §2 the objective cannot decrease because w>=0; if it improved, contradict optimality, otherwise mass minimality. In §1 overload cannot increase and the mass decreases, again a contradiction. Thus the lifted measure is acyclic. In particular no positive singular-tag part or diagonal-tag part remains, since either would itself have zero tagged divergence and be a removable circulation.

Apply the finite simple path decomposition from the main manuscript §5 (Lovász Theorem 4.17, with independent killed-kernel proof). Initial and terminal measures are exactly the positive and negative Jordan parts of tagged divergence b_tau: the maps (s,t)->(s,s,t) and (s,t)->(t,s,t) have disjoint images off the diagonal, and cancel on the diagonal. Each path is tag-preserving almost surely because its edge occupation is exactly the lifted measure. Its initial and terminal vertices in X are consequently s,t of that tag. Project to finite simple paths in X, retaining the tag. The tag marginal of the path law is precisely tau restricted to off-diagonal pairs. Disintegrate with respect to this tag law to obtain a Borel probability kernel on finite simple paths from s to t, tau-a.e. off the diagonal. Add diagonal mass as zero-edge paths of length zero. Because the total edge occupation is finite, the mean edge count of the path kernel is finite tau-a.e. Patch the Borel exceptional set with the one-edge path (s,t) if distinct and the zero-edge path otherwise. The countable disjoint union of finite tuples is standard Borel; verifying endpoints and simplicity is a Borel condition. Thus the repaired kernel is defined at every tag, and its integrated edge occupation is exactly the optimum load.

For completeness, **conditional acyclicity** follows from the same mass minimality and standard measurable selection, and does not follow merely from simplicity of paths. Let F_c denote the finite conditional edge measures from the path kernel. For each n>=1, consider the set of pairs (c,nu) with 0<=nu<=F_c, equal marginals, and mass >=1/n. Equip the space of finite positive measures on compact X² with its weak Polish topology (a countable union of bounded compact mass sets, metrizable Polish). The set is Borel: domination and equality of marginals can be tested using countably many dense continuous functions, and c->F_c(f) is Borel. Each section is compact, since it is closed and mass-bounded by F_c(X²). The Arsenin–Kunugui Borel uniformization theorem for Borel sets with sigma-compact sections gives a Borel projection and a Borel selection nu_c on its nonempty sections. If the projection had positive tau mass, integrate these nu_c against tau on it to obtain a nonzero dominated tagged circulation, contradiction. Taking the union over n proves F_c is acyclic tau-a.e. Patch that Borel null set using trivial direct/zero-length paths as above, so every conditional flow is acyclic.

When all data are symmetric, the initial mass-minimal optimum can be symmetrized as a tagged measure (averaging keeps mass and objective and does not violate feasibility). For exact pointwise reversal of the resulting conditional families, disintegration uniqueness shows F_ts=F_st^T tau-a.e. off diagonal. Patch the Borel union of exceptional sets and their reversals symmetrically. If exact pointwise reversal of the *path kernel* is desired, first average each kernel with the reversed kernel of the reversed tag. The tagged edge occupations of the two kernels agree at almost every tag because their conditional flows do. Hence averaging retains acyclicity there; symmetric null patches retain it everywhere. This proves simultaneous symmetry and acyclicity rather than assuming that averaging two unrelated acyclic flows remains acyclic.

## 5. Constructive capacity repair by path thinning

Here is a stronger primal robustness statement that does not require bounded path length.

Let tau be any delivered finite demand, with any finite-load measurable flow L (possibly over capacity), and let psi' be a new finite positive capacity. There is a delivered subdemand tau'<=tau with exactly feasible path routing under psi' and
    (tau-tau')(X²) <= (L-psi')^+(X²).                            (5)
More precisely, we may obtain tau' by retaining a measurable fraction of every finite path from a path decomposition of the old tagged flow, with the retained edge load a submeasure of L and psi'. For a bounded nonnegative commodity reward v<=V, the lost reward is <=V (L-psi')^+(X²). If L<=psi originally, both estimates hold with (psi-psi')^+(X²) on the right. Constants one (or V) are sharp.

**Proof.** From the old tagged flow remove a maximal balanced submeasure of its lift and apply the finite simple path decomposition. As above, add zero-length diagonal paths. This yields a finite path law Q with endpoint marginal tau and edge occupation H<=L. Set m=L wedge psi' (the measure with density min(dL/d(L+psi'),dpsi'/d(L+psi')) relative to L+psi'). Let p=dm/dL, choosing a Borel version in [0,1] everywhere. Retain each finite path gamma=(x_0,...,x_k) with weight
    R(gamma)= product_{i=0}^{k-1} p(x_i,x_{i+1}),
empty product 1. This is Borel on the disjoint union of path spaces. Define Q'=R Q and tau' as its endpoint marginal. For each individual edge occurrence, R(gamma)<=p(edge), so the retained occupation H'<=p H<=p L=m<=psi'. The endpoint marginal tau' has a measurable commodity path family by disintegration; null tags can be patched with direct paths without changing load. Thus it is exactly feasible. Also elementary finite-product telescoping or the union bound gives
    1-R(gamma)<= sum_i [1-p(edge_i)].
Integrate with Q, obtaining
    tau(X²)-tau'(X²) <= integral (1-p) dH
                     <= integral (1-p) dL
                      = (L-psi')^+(X²).
Multiplying the pathwise inequality by v(s,t) gives a localized weighted loss bound:
    (tau-tau')(v) <= integral_Q v(endpoints) sum_i (1-p(edge_i)).
For v<=V this is at most V times the right side of (5). If L<=psi then positive variation of L-psi' is dominated by that of psi-psi'. Symmetric initial path law and symmetric capacity give symmetric retained path law automatically, since p can be chosen symmetric. If L is symmetric but a chosen initial path decomposition is not, average it with reversed tag/path law, retaining domination and endpoint marginal for symmetric tau. QED.

The constant is sharp already for two vertices s,t, a single demand of mass a routed across the sole allowed edge (s,t), and capacity b<a; any feasible subdemand has mass at most b. Symmetric version uses both directions with equal mass; total lost mass is exactly total lost capacity. For atomless examples use any diffuse probability on X and a fixed-point-free Borel involution T, with demand/old load a(id,T)_*mu and new capacity b(id,T)_*mu. Since the relation only permits the involution edge at each vertex, the demand cannot be delivered in greater mass than b (test the directed discrete pseudometric 1_{x!=y}).

Conversely, from any exactly feasible subdemand tau'<=tau, route the missing demand directly on the single edge (s,t), giving full demand with overload at most (tau-tau')(X²). This and (5) prove the exact equality of min overload and min rejection also by primal arguments. They show a sharp one-sided capacity stability law for maximum delivered mass and a one-Lipschitz demand/capacity stability bound for the overload optimum. A direct dual derivation is equally simple using d in [0,1]. This robust repair bounds lost **demand**, not the total discarded edge load; the latter can have path-length amplification as in [A93 primal circulation repair](../../permuton-exact-support-geometric-cuts/im-results/primal-flow-repair-agent93.md).

## 6. Evidence and limits

[Lean integer-scale finite algebra](../sims/FlowTradeoff93.lean) checks eleven declarations: local and total capped payoff, aggregate benefit inequality, symmetry/convexity penalty, nonnegative outcome/retention/budget products, retention dominance, exact integer-denominator product-union bound, concatenation and selected-edge retention domination. Local Lean 4.36.0-rc2 run passed with only standard axioms (propext, Quot.sound, Classical.choice). General measure theory, compact separation, Borel selection and disintegration remain written mathematical proofs, not fully Lean formalized. The exact directed and weighted tradeoff formulas extend the main source-scope theorem; the finite LP analogues and simple path decomposition are classical. No independent review or novelty clearance claimed for these companions, and no new original-problem count.
