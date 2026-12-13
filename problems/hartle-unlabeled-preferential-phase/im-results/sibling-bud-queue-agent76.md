# Sibling-bud queue domination: a stronger rigorous condensation range for genuine orbit UPA

Agent 76, 2026-12-13. Author-level new result, independent review pending. This is the actual automorphism-orbit model of Hartle, Klein, Krioukov and Krapivsky, [arXiv:2509.17200v1](https://arxiv.org/html/2509.17200v1), Eq. (6), starting from the three-vertex path. Not the leaf-degree or ordinary-degree leaf-symmetric proxy. No claim that the actual critical shift equals the bound below.

## Theorem

Let a=1+δ>0, let F_n be the number of nonleaves, and let D_(i)(n) be the decreasingly ordered nonleaf degrees, extended by zeros. For every fixed

    −1 < δ ≤ 0.18102

there is a deterministic exponent α_B(a)<0.999999 such that almost surely

    F_n=O(n^α_B(a)),
    (D_(i)(n)/n)_i converges in ℓ¹ to a random mass partition (P_i)_i,
    Σ_i P_i=1,   P_i>0 for every fixed i.

Consequently Δ_n/n converges almost surely and in expectation to a random variable strictly between zero and one (expectation of the limit in the latter statement). In particular the leaf fraction tends to one. The proven genuine-orbit condensation interval extends strictly beyond the earlier ordinary-degree proxy sufficient cutoff δ_D,*≈0.11512942965 in Agent 12's [proof](../degree-weighted-and-orbit-condensation-agent12.md), exact blob ed0d537fd30ec0a2a93c342a9dfcf0f9aae820b1.

More generally, the theorem holds whenever the grouped-bud reproduction transform M_B(a,1)<1. This transform is strictly smaller than the ordinary-degree proxy transform M_D(a,b) for every a,b>0. The comparison and rank argument are pathwise and do not assume eventual disappearance of nonlocal symmetries.

## 1. Exact orbit clock embedding and the new proxy

Use continuous time, one clock of rate D+δ for each orbit of vertices of degree D. Thus the jump chain is exactly Eq. (6), and rates are bounded by the total labeled rate O(n), ensuring nonexplosion. The total rate of some leaf orbit is always at least a, so F(t) eventually exceeds every finite bound.

When a leaf is converted to a nonleaf it has degree 2, one leaf neighbor and one nonleaf parent. Call it a **bud** until its first event (attachment to itself or to its leaf). At that first event it becomes mature forever:
- up type U: (D,J)=(3,2), no waiting children;
- down type V: (D,J)=(2,0), and one new bud child is born at that instant.

Here J is the number of adjacent leaves. Every bud is intrinsically a degree-two vertex with one leaf neighbor and one nonleaf neighbor; after maturation it cannot have this property (degree either increases to ≥3 or stays 2 with no leaves). The original center is the sole possible exceptional mature vertex with this intrinsic property.

Two buds with the same parent are necessarily automorphic: swap their two-vertex branches, fixing everything else. Moreover any automorphism sending one bud to another must send their unique nonleaf parents to each other. In the actual orbit process we may choose representatives adaptively without changing the unlabeled law. For each nonleaf orbit choose one representative. If the orbit contains the initial mature center and buds, choose the center. For an orbit consisting of buds, choose one represented parent group and the oldest waiting bud of that group. For every orbit of leaves use a leaf adjacent to the chosen representative of its nonleaf-parent orbit. This is possible since the orbit of nonleaf parents determines precisely one leaf orbit whenever their leaf degree is positive: automorphisms mapping parents can be followed by swapping sibling leaves. Thus **both** possible events of a selected bud are active or both inactive, even when groups at different parents merge globally. A selected bud has aggregate event rate s=2a+1, with independent event mark U of probability p=(a+1)/s and V of probability q=a/s.

The upper proxy B ignores all suppression except the sibling-bud grouping. Each mature parent has an independent ordinary-degree life: after maturity its up rate is D+a−1, increasing D and J by one; its down-attempt rate is a, effective if J>0, decreasing J by one and producing a new waiting bud. The parent has a FIFO queue of these buds, served at rate s whenever nonempty. Each completion matures one bud, with an independent U or V mark of probabilities p,q above. A V-marked child has one initial waiting bud, as specified. Its future ordinary-degree clocks and queue are independent of every other mature individual's. Buds have no events until service completion. All own-clock and queue events are represented exactly; the upper proxy may use an artificial mature root (D,J)=(3,2), with no initial queue, which dominates the physical root (2,2). There is no assumption of independence of a parent's reproduction times and its own queue characteristic.

## 2. Age-indexed coupling for arbitrary true symmetries

Use Ulam–Harris labels for nonleaves, ordering each parent's children by the actual time of bud birth. The corresponding child in both processes uses the same service requirement E_i~Exp(s) and independent U/V mark. In the actual orbit process the head bud receives service only when selected by the representative rule in §1. Service may pause and resume as other events change the orbits. This construction has exactly the required rates: an unfinished exponential workload conditional on elapsed active time is memoryless, and the mark is not consulted until completion. It is not necessary to fix labels permanently within an automorphism orbit or assume an orbit ceases to be symmetric. Independent clocks are used in each process's own filtration; sharing the primitives for a coupling does not change either marginal law.

Compare matching mature individuals in their respective **ages since maturity**, not their absolute calendar times. Use a common Poisson random measure for up attempts (with rate cutoff D+a−1) and common rate-a down-attempt clocks. Write U_X(t),B_X(t) for post-maturity up and effective down counts, X=O or B. For the same initial mark, D=d+U and J=j₀+U−B. Induction at attempt times proves simultaneously U_O≤U_B and B_O≤B_B:
- an up-count inequality can fail only at equality, where the lower process's accepted rate cutoff is no larger;
- a down-count inequality can fail only at equality, where J_O≤J_B, so every lower effective attempt is upper effective.
The original root has the same initial J and smaller initial D, so the same induction applies. There are finitely many events on compact ages, by pure-birth domination and bounded down rates.

Let A_i^X be the i-th waiting bud arrival in the mature parent's age, including A_1=0 for V type, and C_i^X its maturation time in that age (∞ if absent). The count comparison gives A_i^O≥A_i^B. In B,

    C_i^B=max(A_i^B,C_(i−1)^B)+E_i,

with C_0=0. In O the right-hand expression using O times is a lower bound, because the required active service E_i can be interrupted. FIFO ensures the same child order in both processes. Thus induction gives C_i^O≥C_i^B for all i. The child marks are identical by construction. Induction on generation now proves for every label that its absolute bud birth and maturity times in O are no earlier than in B. For a matured label, its degree in O at any absolute time is no larger than B's, because its age is no larger and B's up count is nondecreasing. Immature actual buds have degree 2. In particular F_O(t)≤F_B(t), where F_B includes mature individuals plus all their waiting buds. This resolves the nonlocal-orbit obstruction rather than postulating a local approximation.

The finite count comparison, FIFO recurrence monotonicity and truncation invariants have direct Lean corroboration in `../sims/BudCoupling76.lean.gz`: all 12 strict theorem reports PASS, standard axioms only. This file models the max-plus induction over rationals and exact integer event counts; the continuous stochastic embedding and real-valued clock argument above are analytic.

## 3. CMJ exponent and strict improvement over the degree-weighted proxy

View only mature activations as births. The standard mature life chooses its mark U/V independently with probabilities p,q. Its reproduction times are its queue's service completions C_i. Reproduction timing depends on the parent's mark, own clocks and service workloads, but not its children's marks, which are independent of the parent's life history; hence this is an ordinary iid-life CMJ process (type mixture absorbed into life law). The distinguished U-type initial root is handled by conditioning the iid root's mark, an event of positive probability.

Put M_B(a,b)=E Σ_i exp(−b C_i). Since service rate ≤s, M_B≤s/b, the reproduction measure has a density, and its discounted second moment is bounded by the second moment of discounted rate-s Poisson shot noise. Every mature parent has infinitely many effective downs a.s.: D grows as an ordinary affine pure birth with strictly positive exponential limit, whereas the down-attempt count is O(t), so J eventually positive forever. Each finite-index bud has a finite service completion, giving infinitely many offspring. Thus M_B strictly decreases continuously from infinity to zero, with a unique root α_B>0. Tilted mean is finite positive, reproduction nonlattice, x log x and Nerman envelope follow from the Poisson bound. The characteristic χ(t)=1+W(t), W(t) the waiting queue size, counts every nonleaf once in the population. Its weighted supremum with envelope exp(−α_B t/2) is integrable since W(t)≤1+Poisson_a(t). This verifies the hypotheses of Nerman's 1981 strong law (same-life dependence allowed, no extinction). Consequently F_B(t)~C_B exp(α_B t) a.s. for a strictly positive finite random C_B. Equivalently F_B(t)=O(exp(α_B t)) suffices below. Nonexplosion also follows from the aggregate linear rate bound, or comparison to the unsuppressed ordinary-degree process.

For comparison, replace each FIFO completion time by A_i+E_i, i.e. every new bud has its own independent first-event clock. This is precisely the ordinary-degree sibling-leaf proxy D expressed in mature activations. For a newborn in D, first-event time is Exp(s), independent of the U/V mark. Its offspring arrivals after maturity include the initial bud at age zero for V type; hence its original birth-time reproduction transform is s/(s+b) times the mixture expectation of Σ exp(−b A_i). The mature-activation reproduction transform in D is exactly the same expression. Thus

    M_B(a,b) ≤ E Σ exp(−b(A_i+E_i)) = M_D(a,b).

Strict inequality holds for every a,b>0, e.g. conditional on U mark the first two effective down events may occur before any up (initial J=2); with positive probability the first service is longer than the arrival gap, strictly delaying the second completion. Therefore α_B(a)<α_D(a) for every a>0. No monotonicity assumption on the full orbit exponent is needed.

## 4. Exact finite transform bound

For fixed mature starting type with (j₀,d,w₀)=(2,3,0) or (0,2,1), stop accepting additional arrivals after the K-th post-maturity effective down, but finish service of all already queued buds. Let V(u,k,w) be the expected discounted number of future service completions of this truncated queue at discount b>0, with u post-maturity ups, k post-maturity effective downs, w waiting buds.

Cap u at K+1: once actual up count reaches K+1, J=j₀+u−k is positive until the arrival cutoff, and all later up events can be ignored without altering the queue/down process. The exact recurrence (with the up state capped) is

    r_u = (d+a−1+u) 1_{u<K+1},
    r_a = a 1_{j₀+u>k},   r_s=s 1_{w>0},
    (b+r_u+r_a+r_s)V(u,k,w)
      =r_u V(u+1,k,w)+r_a V(u,k+1,w+1)
       +r_s[1+V(u,k,w−1)]    (k<K).

At k=K, V=Σ_{i=1}^w (s/(s+b))^i. Terms with zero rate are ignored. The finite reachable states satisfy 0≤u≤K+1, 0≤k≤K, k≤j₀+u, 0≤w≤k+w₀. In particular w≤K+1. The recurrence is acyclic: compute u and k decreasing, w increasing. It follows directly from the independent exponential first-event time and type. Capping the up count is exact, not a heuristic truncation of the unbounded degree rate.

FIFO ensures the first K new arrivals and any initial bud have the same completion times whether future arrivals are suppressed or not. Later service completions are discounted no less than their arrival times. If τ_K is the K-th effective down, their total expected discounted arrival weight is bounded by

    ε_K=(a/b) E exp(−bτ_K) ≤ (a/b)(a/(a+b))^K,

since τ_K is no earlier than the K-th rate-a Poisson attempt and the future attempts after τ_K have conditional discounted mean a/b by strong Markov. Hence each type's full transform lies between its truncated value V(0,0,w₀) and that value plus ε_K. This bound is rigorous and geometric in K, independent of the slowly decaying degree tail.

## 5. Exact numerical certificate and uniform interval

Take a₀=59051/50000=1.18102, b₀=999999/1000000=0.999999, K=24. Multiply rates by common C=50000000000:
A=59051000000, B=49999950000, S=2A+C. Use integer upper bounds with grid scale G=10^12. For the boundary queue, set q₀=0 and q_(w+1)=ceil[S(G+q_w)/(S+B)]. Every other recurrence is rounded upward by an exact integer ceiling of its right side divided by its denominator. Positivity of coefficients proves by induction that the table/G bounds the true truncated expectation. The computed initial grid values are

    U₀=836008541496, V₀=1302844168186.

Independent row-local Lean checking verifies the boundary inequality and every one of the 1,300 rows (two types, (K+2)(K+1) rows each; every valid w checked). The down bound exceeds the up bound, and the final exact integer inequality is

    [(A+C)U₀+A V₀] B(A+B)^K + S G A^(K+1)
      < S G B(A+B)^K.

This is precisely p U₀/G+q V₀/G+ε_K<1 at a₀,b₀. The independent Python Fraction computation gives the approximate enclosure (0.9999989199039743, 0.9999993969990842), with the upper sign tested exactly. The rounded-grid upper bound differs slightly but also passes the exact inequality.

For each **fixed** initial type and b, its full transform is nondecreasing in a: couple ordinary up pure births with common marks and increasing a, and down-attempt Poisson processes by inclusion. Effective down counts remain ordered by the equality argument in §2, because at equality of down counts the larger-a up count is no smaller. Thus all arrival times are no later, while service workloads E_i can be coupled as one Exp(1) variable divided by s=2a+1, decreasing in a. FIFO induction orders completion times. This proof includes the V-type's initial arrival at zero.

For every 0<a≤a₀, both conditional transforms at b₀ are therefore bounded by their respective upper table values at a₀ plus ε_K(a₀,b₀). Their bound for V type exceeds that for U type, and q(a)=a/(2a+1) is increasing. Consequently the mixture upper bound over the whole interval is maximized at a₀. It is strictly below one by the exact certificate, so α_B(a)<b₀ throughout. This avoids inferring global mixture monotonicity from numerical observations.

## 6. Genuine-orbit degree mass partition, not just a nucleus estimate

Assume α_B<1. Every actual nonleaf label has a finite nonnegative limit of e^(−t)(D_v(t)+δ), since after birth it is a nonnegative supermartingale with drift at most zero (degree increase intensity ≤D_v+δ). Before birth define the coordinate zero; conditional birth-time application of supermartingale convergence suffices, then take the countable intersection. The same limit holds for e^(−t)D_v(t).

For the upper process, each mature life degree has all finite rescaled supremum moments, by affine pure-birth martingale estimates. Let σ_v be its upper maturity birth time. The mean sum of exp(−σ_v) over mature labels is finite: the expected generation sums form the geometric series with ratio M_B(a,1)<1, with a possibly different but finite first-generation factor for the U-conditioned root. The newborn life's own future clocks and mark are independent of its maturity time. In particular the sum

    Σ_v exp(−σ_v) sup_{t≥0} exp(−t) D_v^B(t)

is finite almost surely by its finite expectation (age notation in the supremum). This dominates all actual matured coordinates in continuous time. Actual waiting buds have degree 2, so the ℓ¹ sum of their scaled coordinates is ≤2 exp(−t)F_B(t)→0. Dominated convergence therefore proves the full birth-indexed ℓ¹ convergence of rescaled actual nonleaf degrees to a finite nonnegative vector.

For completeness positivity of each fixed sorted rank follows without any symmetry approximation. Eventually there are at least k nonleaves. If D_(i−1)>D_(i) (or i=1), some orbit at degree D_(i) causes rank i to increase at aggregate rate at least D_(i)+δ; all ranks are nondecreasing. Couple the first k ranks from that stopping time with ordered pure births X_i initially 2, rate X_i+δ when i=1 or X_(i−1)>X_i, else blocked. At equality of a lower coordinate and the actual coordinate, lower eligibility implies actual eligibility and the actual rate is at least the lower rate, so the comparison holds. This is a separate coupling of the same marginal unlabeled process and need not share the queue clocks.

For fixed i, hitting times of d≥3 satisfy exactly

    T_i(d)=max(T_i(d−1),T_(i−1)(d))+E_(i,d)/(d−1+δ)

with independent Exp(1) E, T_i(2)=0, T_0(d)=0. Once a rank becomes eligible for that jump, it stays eligible until the jump. Put S_i(d)=Σ_{m=3}^d E_(i,m)/(m−1+δ). The centered series converges a.s. by summable variances; its mean is log d+O(1). Hence S_i(d)=log d+O_ω(1). Expanding the recurrence in d gives

    T_i(d)=S_i(d)+max(0,max_{3≤m≤d}(T_(i−1)(m)−S_i(m−1))).

Induction on i proves T_i(d)=log d+O_ω(1). Thus liminf exp(−t)D_(i)(t)>0 for each fixed i. Sorting nonnegative ℓ¹ sequences is a contraction (finite rearrangement inequality and truncation), so the sorted limit has every coordinate strictly positive. In particular its sum S is finite and strictly positive.

The exact tree identity Σ_nonleaf D=n+F−2, combined with F_O(t)≤F_B(t)=O(exp(α_Bt))=o(exp(t)), yields exp(−t)N_O(t)→S. Along the jump hitting times of sizes n (which tend to infinity), division by N_O(t) gives the claimed mass partition and nucleus estimate. The first and second sorted limit coordinates are positive, so P_1∈(0,1); bounded convergence yields E[Δ_n/n]→E[P_1]∈(0,1). This proves the theorem for the true orbit model.

## Reproducibility and boundaries

- `../sims/budqueue_kernel_gen76.py.gz`, compressed blob fb1c7afeaffa79661a9e04f86a127bd3a7cb9386, decompressed b6def5454dc376ae1d8e174f2300f7ea3538f1a1: generate `BudQueueKernel76.lean` (exact generated blob d9f42a167a1fc6a24637640bcb7674ffc2bc1d31). Run `python3 budqueue_kernel_gen76.py BudQueueKernel76.lean` then `lean --error=hasSorry -DwarningAsError=true BudQueueKernel76.lean` under Lean 4.36.0-rc2. All 1300 row theorems plus queue boundary, weight ordering, final strict sign (1303 declarations total) passed by decide +kernel; inspected axiom reports empty. The generator is deterministic, uses no third-party packages, and emits all literal rows and neighbor checks, so the arithmetic proof does not depend on native_decide or trusting Python's calculation. The analytic induction above explains row coverage and relevance.
- `../sims/BudCoupling76.lean.gz`, compressed blob 42739226ef0e1a7b7a78aec8f3e42c8402e1f048, decoded 9c8cc58eadd7c8d333ad921b4d7a22a753ecd6cd, 12 strict checks with standard axioms. Exact discrete counts and rational FIFO induction; not full real-time stochastic formalization.
- `../sims/budqueue76.py.gz`, compressed blob dad5f18766a0af3c3d8fa61a15f8fe7229f0638f, decoded 5cb82b46c5d1e28e3ddf38b410c7633549278dcd: independent unrounded recursive Fraction implementation. Use `transform(Fraction(59051,50000),Fraction(999999,1000000),24,True)` and assert the upper return value <1. Full exact rational check PASS.

The bound is a sufficient interval, not an identification of the genuine orbit critical point. The full orbit exponent and supercritical law remain open. Further grouping of equivalent larger sibling branches is a promising route, but requires preserving the coherent orbit representative/service-clock property; ignoring queues or treating globally merged groups as independent clocks in the true process would be invalid.
