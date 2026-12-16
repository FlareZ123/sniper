# Greatest stationary submarginal and exact support for bounded forward powers of one map

Agent 15, 2026-12-11. Companion to the already verified permuton Problem (5); issue #4255. Author-level theorem and proof; independent review and external priority not yet certified. This extends the single-map invariant envelope (A77) and specializes the general finite-height path packing of A54. No new original-problem count.

## 1. Statement

Let X be a standard Borel space, T:X→X Borel, μ a finite positive measure, and d≥1 an integer. Write P=T_* for pushforward and R_d=⋃_{j=1}^d graph(T^j). A stationary subflow consists of finite nonnegative source measures σ_1,...,σ_d satisfying

    p = Σ_j σ_j = Σ_j P^j σ_j ≤ μ.

This is equivalent to a measure on R_d with both marginals equal to p: overlaps of branch graphs can be resolved by assigning the least eligible j, or by keeping labeled branches. All measure inequalities below are in the usual measure order, and ∧ is the greatest common submeasure (minimum of densities relative to their sum).

Define W=Σ_{i=0}^{d-1} P^i μ. For measures F,p define

    B_0(F,p)=0,
    B_{k+1}(F,p)= F ∧ (p+P B_k(F,p)),
    F_0=W,
    F_{n+1}=P F_n ∧ B_d(F_n, μ∧F_n).

Then F_n decreases, converges in total variation to F*, and

    P F*=F*,   B_d(F*, μ∧F*)=F*.

There is a stationary subflow with marginal p*=μ∧F*. Every stationary subflow has p≤p*. More strongly, F* is the greatest realizable traffic measure (defined below). Thus any nonnegative measurable vertex reward is simultaneously maximized at p*; to test a prescribed marginal p, run the same algorithm with cap p and check whether its greatest marginal equals p.

In the compact metric continuous-map case, put S=D∪R_d, with D the diagonal. The maximum mass on R_d of a full coupling with marginals μ is p*(X). It equals the limit of A54's path packing / Hall height. This theorem replaces the general limiting maximization by a decreasing **one-space** measure recursion, without requiring invertibility, nonsingularity of μ, or an invariant reference probability.

## 2. Traffic and the age ledger

For a stationary subflow set

    q_i=Σ_{j>i} P^i σ_j (0≤i<d),
    F=Σ_i q_i=Σ_{j=1}^d Σ_{i=0}^{j-1}P^i σ_j.

Then q_0=p, q_{i+1}≤P q_i, F≤W, and P F−F=Σ_j(P^j σ_j−σ_j)=0.

Conversely, suppose F=PF and q_0,...,q_{d-1} are nonnegative measures summing to F, with q_0=p≤μ and q_{i+1}≤P q_i. Split them backwards by terminal age. At age d−1 let ν_{d−1,d}=q_{d−1}. Given q_{i+1}=Σ_{j>i+1}ν_{i+1,j}≤P q_i, take

    ν_{i,j}=( (dν_{i+1,j}/d(P q_i))∘T ) q_i   (j>i+1),

and put ν_{i,i+1}=q_i−Σ_{j>i+1}ν_{i,j}. The RN derivatives can be chosen simultaneously nonnegative, with sum at most one Pq_i-a.e.; hence these are positive measures. The push of ν_{i,j} is ν_{i+1,j} for j>i+1. Taking σ_j=ν_{0,j}, induction gives the desired age ledger, traffic F, source p; invariance of F and the telescoping identity give target p. This uses only RN splitting and also works for atoms and noninjective T.

## 3. Exact greedy age feasibility

Fix F and 0≤p≤F. An age ledger with q_0=p, q_{i+1}≤Pq_i and Σ_i q_i=F exists iff B_d(F,p)=F.

For necessity let C_k=Σ_{i<k}q_i, C_0=0. Then C_k≤F and C_{k+1}≤p+PC_k by summing the age inequalities. Induction gives C_k≤B_k, so F=C_d≤B_d≤F.

For sufficiency, B_k is increasing by monotonicity of push and meet, B_1=p, and q_i=B_{i+1}−B_i≥0 sums to F. For any positive measures u,a,b, the difference u∧(a+b)−u∧a is bounded by b, by the scalar minimum inequality with respect to a common dominating measure. Apply this with u=F, a=p+PB_i, b=P(B_{i+1}−B_i), to obtain q_{i+1}≤Pq_i. The backward construction above is therefore exact.

For fixed invariant F, the largest possible source marginal is μ∧F, and if a smaller one is feasible then this largest one is feasible too, by monotonicity of B_d.

## 4. Greatest fixed point

The pruning map G(F)=PF∧B_d(F,μ∧F) is increasing in F and bounded above by F. Thus F_n=G^n(W) decreases. Its finite-measure limit F* exists in total variation: continuity from above for the decreasing measures gives ||F_n−F*||=F_n(X)−F*(X)→0. Push is a TV contraction; meet is continuous in TV (use scalar min against the sum of all the measures in the two pairs). Hence F*=G(F*), which implies F*≤PF* and F*≤B_d(F*,μ∧F*)≤F*. The equal total masses of F* and PF* imply equality. Sections 2–3 give a realizing stationary subflow at μ∧F*.

Any realizable traffic F is bounded by W, invariant, and satisfies B_d(F,p)=F for its own p≤μ∧F, so is a fixed point of G. Monotonicity then gives F≤F_n for every n, hence F≤F*. This also proves p≤p*.

For full coupling on S, restriction to R_d leaves only a diagonal measure, so the two marginals of the restriction agree and are bounded by μ. Conversely add the unused diagonal measure of μ−p* to the realizing subflow. Its R_d mass is at least p*(X), and the previous upper bound forces equality, including when diagonal points themselves belong to R_d. A54's theorem identifies this same maximum with the infinite-height Hall value.

## 5. Exact feasible branch supports and quantitative local capacity

Let h=dp*/dF* (0≤h≤1, taking zero if F*=0), and w_j=min(h,h∘T^j). Each possible labeled branch σ_j is absolutely continuous with respect to w_j F*: indeed σ_j≤p* and P^jσ_j≤p*, forcing its F* density to vanish where h=0 or h∘T^j=0. The converse in the sense of support is true, with an explicit positive fraction.

**Insertion lemma.** For 1≤j≤d and any nonnegative measure σ≤p* with P^jσ≤p*, some stationary subflow capped by p* has its labeled j-th branch ≥σ/(j+1). This coefficient is sharp uniformly over d≥j (see [classification and sharpness](jump-set-classification-agent15.md)).

Proof: if F*(X)=0 this is trivial. Otherwise use the greedy age measures q_i, with q_d=0, to build a two-sided stationary Markov chain on X×{0,...,d−1}. Its state law is q_i/F*(X) at age i. From (x,i) the next location is Tx; continue to age i+1 with probability (dq_{i+1}/d(Pq_i))(Tx), otherwise reset to age zero. For i=d−1 always reset. The asserted state law is invariant: positive ages receive exactly q_{i+1}; total reset law before normalization is PF*−Σ_{i≥1}q_i=p*. Standard Borel stationary Markov extension gives a bi-infinite chain. A time is marked when its age is zero. Every d consecutive integer times contain a mark; location law at a mark (unconditional subprobability, multiplied by F*(X)) is p*.

Let λ=dσ/dp*, so 0≤λ≤1. Independently sample a uniform phase modulo j and iid uniforms U_n for all integer times n. At each phase-congruent n **already marked** with U_n≤λ(X_n), accept the interval [n,n+j]. Under shifting time, shift the phase too; the joint law is stationary. Accepted intervals have disjoint interiors, and may share endpoints. Modify the marked set by inserting both endpoints of every accepted interval and deleting every mark in its interior. No d-consecutive block can become empty: any lost mark was interior to an interval of length j≤d, so a d-block containing it contains at least one endpoint of that interval, which cannot be interior to any other accepted interval. Thus new gaps are between 1 and d. The intensity of accepted starts is σ/j, and of endpoints is P^jσ/j, before normalization by F*(X). The accepted start is already an old mark, so only the terminal endpoint can add mass. The new mark marginal p' is bounded by p*+P^jσ/j≤(1+1/j)p*.

The new next-mark jump process gives a stationary subflow with source/target p': for each bounded measurable test, the contribution of the next marked location at time 0 is the sum over gaps 1,...,d, which by shifting equals the contribution of the marked location at time 0 partitioned by its previous gap. Base locations follow T at every step. Every accepted start has next mark exactly j steps later, so its branch j contains σ/j. Multiply all branches by j/(j+1) to restore cap p* and get σ/(j+1). QED.

In particular for a Borel A, define M_j(A)=(p*∧P^j(p*|A))(X). The maximum possible labeled branch j mass on A (supremum if not attained) lies in [M_j(A)/(j+1),M_j(A)]. For the lower bound lift the meet by an RN derivative through T^j to a measure σ≤p*|A and apply insertion. For the upper bound restrict the branch to A and push it.

The measure w_j F* is endpoint-compatible: it is dominated by p*, and its push is dominated by the push of (h∘T^j)F*, namely p* by invariance. Applying insertion to each j and mixing equally gives one stationary subflow with all σ_j≥w_j F*/[d(j+1)], while every feasible labeled σ_j has the absolute continuity stated above.

**Exact support criterion.** Suppose X is compact metric, T continuous and μ full support. Then the greatest topological support of a full coupling supported by S is exactly

    D ∪ ⋃_{j=1}^d {(x,T^j x): x∈supp(w_j F*)}.

Indeed every feasible graph branch has support contained in its displayed graph of the compact support of w_jF*. The finite union is closed. For simultaneous attainment halve the preceding mixed subflow and fill with μ−p/2 on the diagonal, ensuring full diagonal support. Thus S is an exact support iff this explicit union equals S. No distinctness of the T^j graphs is required. With non-full-support μ replace D by its restriction to supp μ; the same proof applies.

## 6. Invertible specialization and a noninvertible obstruction

If T is a Borel automorphism, P commutes with meet. For any invariant F≤W, put p=μ∧F. Then Σ_{i<d}P^i p≥F: relative to F, the inequality Σ_i d(P^iμ)_{ac}/dF≥1 follows from F≤W, and truncating each density at one preserves that lower bound. Induction, using meet absorption and PF=F, gives B_k=F∧Σ_{i<k}P^i p. So B_d=F, and every invariant submeasure of W is realizable. If μ=gπ for invariant finite π, the greatest traffic density is

    c(x)=inf_{n∈Z} Σ_{i=0}^{d−1}g(T^{n−i}x),

and p* has density min(g,c) relative to π. The countable orbit infimum is invariant and greatest among invariant densities under the window cap. For ergodic π the constant is the essential infimum of the d-window sum.

Noninvertibility destroys this simplification. On four vertices with T=(1,2,0,2) and μ=(1,0,0,1), take d=2. W=(1,1,1,1). Its greatest invariant submeasure is uniform mass one on the three-cycle. The naive cap would give p=(1,0,0,0), but a jump of length one or two from vertex 0 ends at vertex 1 or 2, both of zero capacity. A jump from transient vertex 3 cannot be stationary either, since no incoming jump reaches it. The true greatest p and F are zero.

## 7. Effective finite steps and checks

For continuous rational PL T on [0,1], with rational step-density μ plus finitely many rational atoms, all finite iterates are exact rational measures of the same form. Push splits intervals at T's knots, sends affine pieces by the density/absolute-slope formula, and sends flat pieces to atoms; meet is pointwise minimum on densities and on atomic masses. All endpoints/atoms lie among the initial sites and bounded-depth forward iterates of the knots and sites, since sums and meets only refine partitions. For d fixed the number of such candidate sites grows at most linearly in the outer iteration number (the depth per outer step is at most d). This gives exact decreasing upper approximants, not a general terminating test of positivity or equality in the limit. On finite integer data each strict pruning step lowers total traffic by at least one, so termination occurs within W(X) strict steps.

Lean 4.36.0-rc2: run `lean --error=hasSorry sims/ForwardPowers15.lean`. Seven reported declarations (age_push_bound, ledger_bound, age_ledger_iff, prune_mono, iter_decreasing, fixed_dominated, positivePush) checked locally, with only propext and Quot.sound. The certificate covers the integer-vector age-ledger algebra, arbitrary positive additive push operators, and finite deterministic push; the RN, measure convergence, stationary process and topology arguments are the analytic proof, not end-to-end Lean formalized.

Independent integer min-cost full-marginal transport checks: `python3 sims/check_forward_powers15.py`. PASS 87,016 flow instances; 23,928 submarginal comparisons; 39,803 branch positivity comparisons; maximum 10 strict outer deletions in the test suite. Exhaustive all maps on n≤4, caps in {0,1,2}, d≤4 plus random larger instances. These are diagnostics, not the proof.

Credits: A77's deterministic invariant envelope, A54's general path-packing limit, elementary RN disintegration, stationary Markov extension, and standard measure lattice facts. Bounded external searches found no directly matching forward-powers theorem; priority is not certified. The [classification and sharpness companion](jump-set-classification-agent15.md) proves optimality of 1/(j+1) uniformly over d≥j, simultaneous insertion, and exactly characterizes finite jump sets with the universal greatest-marginal property; arbitrary finite jump sets retain greatest traffic. Remaining questions: sharp constants for each fixed d and j, exact finite-height approximation/rate, and further effective criteria.
