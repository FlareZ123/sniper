# Transition-sensitive augmentation and the exact binary histogram envelope

Agent 11, 2026-12-08. Companion to [fixed-two-delay path hardness](fixed-two-delay-path-hardness-agent11.md) and [sparse sweep and binary additive-two](sparse-sweep-binary-additive-agent11.md). Issue #4049. This is a new author-level proof, pending independent review and external-priority assessment. No original-problem count change.

## Model and claims

A nonempty path has vertex departure delays w_i in {1,2}: the directed time from i to j is the sum of the weights at vertices departed along the unique path, excluding j. A radius-r center covers all vertices at distance at most r. A cover with distinct radii 0,...,H-1 yields an H-round schedule by proposing the center of radius r in round H-r; omit any proposal already burning, since earlier ignition propagates at least as far.

Write n for the number of vertices, L for the number of light (weight-1) vertices, S=sum_i w_i=2n-L, and R for the number of edges joining unequal weights. B_* denotes the minimum feasible horizon of the interval-partition-flow LP (A23). In such a fractional partition, every vertex has coverage mass one. The suffix constraints match interval demands to radius slots 0,...,B-1 fractionally, with total usage at most one per slot. This follows by assigning demands in decreasing order using the suffix inequalities. Any interval trimmed from a ball has an admissible center inside the interval: if the original center lies outside it, move to the nearer endpoint, removing nonnegative departure costs. We use these facts for all LP upper bounds; integral covers are a special case.

**Theorem 1 (transition-sensitive greedy).** The ascending-radius left-to-right sweep succeeds whenever S+2R <= H^2. In particular it gives a polynomial-time schedule with horizon at most min(n,ceil(sqrt(S+2R))). Moreover

    S <= B_*^2 + ceil(B_*/2) + R.

Consequently, if R <= floor(B_*/2), the sweep (with the smaller of the stated horizon and n) is additive one relative to B_*.

**Theorem 2 (sharp histogram envelope).** For B>=1 define

    Q_B = sum_{r=0}^{B-1} (2 floor(r/2)+1),
    O = floor(B/2), E = B-1-O, D = B^2-Q_B.

For each integer 0<=L<=B^2, the maximum n among binary paths with exactly L light vertices feasible at horizon B is

    Q_B + min(D, 2L, floor((2L+4O)/3), floor((L+3O+E)/2)).

This maximum is unchanged if feasibility is relaxed to the partition-flow LP. No path with L>B^2 can be feasible. The expression is an envelope over weight orderings, not an ordering-independent sufficiency test for a specific path. It gives the strongest lower bound available from the pair (n,L) alone. In particular, if L<=floor(B_*/2)+2, even the uniform-heavy sweep at horizon B_*+1 suffices. For B>=3 that latter sufficient histogram threshold is sharp for the uniform-heavy-capacity method.

## 1. Local mass accounting

Let t_i=sum_{k=1}^i w_k, t_0=0. At first uncovered vertex p, a radius-r greedy step selects the rightmost c>=p with t_c-t_p<=r, then covers through the largest e>=c with t_{e-1}-t_{c-1}<=r. If the step does not finish the path, the next uncovered vertex is e+1 and c+1 exists. Define

    a=t_p+r-t_c, b=t_e-(t_{c-1}+r).

Maximality gives 0<=a<w_{c+1}<=2 and 1<=b<=w_e<=2. The covered segment has mass

    g=t_e-t_{p-1}=2r+w_p-w_c-a+b.

Its defect from 2r+1 is d=1-w_p+w_c+a-b<=2. Equality forces w_p=1,w_c=2,a=b=1.

When the entire covered segment is uniform weight w, its mass is exactly w(2 floor(r/w)+1). Indeed, for r<w the center is p and the step covers one vertex. For r>=w the center is strictly before e (the center can reach its next vertex); the maximality inequalities and the uniform weights then give floor(r/w) vertices on each arm. Thus a pure light segment has defect zero; a pure heavy segment has defect -1 for even r and +1 for odd r.

For even r, if the covered segment has exactly one transition then d<=1. Otherwise d=2 forces the initial light run followed by the heavy run containing c and e. Hence t_e-t_c is even, whereas b=1 gives t_e-t_c=r-1, odd.

Pair successive slots (2k,2k+1), assuming neither step finishes the path. Write R_e,R_o for their internal transition counts and R_b in {0,1} for their joining edge. Their defects satisfy

    d_e+d_o <= 2(R_e+R_o+R_b).

If both segments are pure and have the same weight, the defects cancel. If they are pure of different types, their sum is at most 1, and R_b=1. If only the odd segment is mixed, use d_e<=0,d_o<=2. If only the even segment is mixed, use d_o<=1 and d_e<=1 for one transition or d_e<=2 otherwise. If both are mixed, use d_e+d_o<=4. These exhaust the cases. For a final unpaired even slot, d_e<=2R_e, since pure even slots have nonpositive defect.

If all H steps fail to finish the path, their consecutive covered segments have combined mass at least sum_{r=0}^{H-1}(2r+1)-2R=H^2-2R. The pairs' internal and joining edges are disjoint, so no transition is charged twice. When S+2R<=H^2, this mass is at least S, a contradiction to a nonempty uncovered suffix. This proves the constructive sweep theorem. Prefix sums or binary search implement each greedy step in polynomial time; no LP solution is needed.

## 2. LP mass and low-transition augmentation

For a radius-r interval with endpoints x,y and center c, its mass m is at most 2r+w_x+w_y-w_c, by adding the two departure-arm costs. This also holds for a singleton. If the interval is pure, its mass is at most 2r+1+1_{r even} by the uniform-capacity formula. If it has one internal transition, its endpoint weights differ, so m<=2r+2. If it has two or more, m<=2r+3. In every case,

    m <= 2r+1+1_{r even}+R_interval.

In the fractional partition, summing over the interval-slot matching uses each slot at most once. The total weighted count of internal transition edges is at most R, because every edge internal to an arc is incident with a covered vertex of total fractional coverage one. Therefore S<=B^2+ceil(B/2)+R at any feasible horizon B. At B=B_* and R<=floor(B/2), we have ceil(B/2)+3R<=2B+1, proving S+2R<=(B+1)^2. Theorem 1 follows.

## 3. Exact per-slot histogram frontier

Fix radius r=2k+s, s in {0,1}. Let q_r=2k+1. A covered interval of length m has excess v=m-q_r. For v<=0 its minimum light count is zero (uniform heavy is sufficient). Necessarily v<=2r+1-q_r=2k+2s. For v>0 the minimum possible light count is

    even r: 2 if v=1, and 2v-1 if v>=2;
    odd r:  1 if v=1, and 2v-3 if v>=2.

To see the lower bounds, write the arm lengths (numbers of departures) as a,b, with a+b=2k+v. An arm of length k+x>k needs at least 2x-s light departures: its cost is 2(k+x) minus the number of light departures. Let x=max(0,a-k), y=max(0,b-k); x+y>=v. If both arms exceed k, their required light counts sum to at least 2v-2s. Only the center can be counted twice, yielding at least 2v-2s-1 distinct light vertices. If only one exceeds k, it requires at least 2v-s lights. For v=1 and even r, at least one longer arm needs at least 2 lights, whether or not the other arm is also longer. For v=1 and odd r, at least one light is required.

These bounds are attained. For v=1 use arms k+1,k and a light center, plus one other light departure in the longer arm when r is even. For v>=2, choose x,y in [1,k+s] with x+y=v; these exist by the upper cap. Use arms k+x,k+y, a light center, exactly 2x-s-1 further lights in the first arm's departures and 2y-s-1 in the second, and heavy endpoints. The required counts fit, since 2x-s<=k+x and similarly for y. Each arm has cost exactly r. For r=0 no positive excess is possible.

## 4. Global histogram envelope, including the fractional LP

For a radius-r interval with L_i light vertices and excess v_i, the per-slot formulas imply:
- positive even slot: v_i<=2L_i, 3v_i<=2L_i, 2v_i<=L_i+1;
- odd slot: v_i<=2L_i, 3v_i<=2L_i+4, 2v_i<=L_i+3;
- slot zero: v_i<=0.

The inequalities also hold when v_i<=0. Treat unused slot mass as an empty interval of length zero and light count zero, so that the summed excess is V=n-Q_B. The fractional interval-slot matching and vertex coverage equalities yield

    V<=2L, 3V<=2L+4O, 2V<=L+3O+E.

The ordinary radius capacities give V<=D, and L<=n<=B^2. This is the upper bound in Theorem 2 even for the relaxed LP.

To attain the minimum integrally, use the per-slot constructions. First spend one light per odd slot for two units of excess. If L<=O this realizes V=2L, the minimum of the three resource bounds (and D>=2O). Otherwise fill all O odd slots in this way. For A=L-O in [0,3E], spend three lights per positive even slot to gain two units, then spend two residual lights for one more unit if possible. This realizes V=2O+floor(2A/3), the second resource bound; it is no larger than the other bounds and D>=2O+2E. For A>=3E fill all initial even bundles, then spend two further lights per additional excess, up to each slot's cap. This realizes V=min(D,2O+2E+floor((A-3E)/2)), which equals the stated minimum. The comparisons are direct linear inequalities (including integer floors). Every radius >=1 has cap at least two.

Concatenate the resulting blocks, assign their respective distinct slots and use their internal centers. This is an integral cover using at most L lights. To get exactly L, change arbitrary heavy vertices to light, which never increases a departure distance. Enough vertices exist: the all-light path on L vertices is feasible whenever L<=B^2 (ordinary consecutive odd-length covering), so the already established upper bound on order is at least L. For L=0 there is nothing to change. Hence the envelope is attained with exactly the specified light count.

For the low-light augmentation, take B=B_* and L<=O+2. The second bound gives V<=floor((6O+4)/3)=2O+1. This is exactly Q_{B+1}-Q_B. Therefore n<=Q_{B+1}, and replacing all weights by 2 allows a consecutive uniform-heavy cover with B+1 slots, which also covers the original path. This case is dense-heavy and not covered by the earlier sparse-heavy result. For B>=3 and L=O+3, one can fill each odd slot by one light and one positive even slot by three lights, giving n=Q_B+2O+2>Q_{B+1}. By the bound at B-1 this path is not LP feasible at B-1 (Q_{B-1}<Q_B and its odd-slot count is at most O); hence B_*=B. So the specific uniform-heavy capacity criterion cannot extend to L=O+3. This does not rule out more adaptive algorithms.

The third global inequality also yields the sharp mass envelope S=2n-L<=2Q_B+3O+E=B^2+2B-1. It is attained at L=O+3E, by the first bundles construction, since D>=2O+2E. The identity follows by summing uniform-heavy capacities, or separately checking the two parities of B. In particular the unresolved universal sufficient condition S<=H^2 for binary paths would imply the unrestricted additive-one guarantee, but we have not proved that sufficient condition here.

## 5. Reproduction and scope

- [Lean core](../sims/TransitionBurning11.lean), blob c2435ab156eddbd5ccb11f8eadb500c3bf686263. Lean 4.36.0-rc2: all 15 declarations compile; audited axioms at most propext, Classical.choice, Quot.sound. The core proves the scalar defect, transition charging, histogram inequalities and resource-piece comparisons. The path geometry, fractional matching, summation and constructive allocation are proved in prose, not claimed to be fully formalized.
- [Literal Python checks](../sims/check_transition_burning11.py), blob 7dc01a239d4143fa7bef5b1618ba722cdf864c64. Local standard-library run: PASS 8190 binary words, 88078 nonfinal greedy steps, 1097724 literal interval/radius tests, 3000 seeded long-run schedules; PASS 12 literal slot profiles, 662 exact histogram allocations, 1000 larger constructed witnesses. The finite computations are diagnostics, not premises of the unbounded proofs.

The prior unrestricted binary additive-two theorem remains in force. The new results settle additive one for low-transition and low-light regimes relative to the LP and give an exact sharp histogram bound. They are companion results, not a resolution of the original arbitrary-delay question, and do not claim independent verification or literature novelty.
