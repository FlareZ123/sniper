# Sparse heavy-delay clipping and exact repair parameter

Director, 2026-12-06. Author-level theorem and deterministic algorithm; independent review and external priority not yet established. Companion to Agent72's bounded-internal-delay geodesic rounding, not a resolution of the unrestricted additive-constant question.

## Statement

Let G be a finite nonempty proper interval graph with positive integral departure delays w, and let W>=1 be an integer. Write w'(v)=min(w(v),W), H={v:w(v)>W}, h=|H|, L=V\H and D=H union N(H). Define kappa_W as the minimum number of sets covering D from the family

* N[c] intersect D for each light vertex c in L;
* {v} for each heavy vertex v in H.

Empty sets may be omitted. Then

    b_{w'}(G) <= b_w(G) <= b_{w'}(G)+kappa_W <= b_{w'}(G)+2h.

In fact every clipped cover of horizon T can be repaired constructively to horizon T+kappa_W, with no increase at all when T<=W. The first two inequalities and the repair procedure work on arbitrary undirected graphs (with kappa defined by the same set-cover family); the bound 2h and polynomial computation of kappa use the proper interval property. No bound on the magnitude of the original heavy delays is needed. The perturbation theorem also holds on disconnected proper interval graphs.

## Proof: last-heavy departure repair

Recall that a radius r outgoing ball consists of vertices reached by a directed walk costing the sum of departure delays, excluding the destination. A horizon T has indexed slots r=0,...,T-1, at most one center per slot. The exact ball-cover characterization follows from earliest arrivals: the scheduled sources activate every vertex by T iff these outgoing balls cover. A scheduled center already activated earlier can be skipped, since its earlier activation propagates at least as early as the omitted source would. Repeated proposed centers therefore pose no difficulty. This is the same departure model as Agent72, not a symmetric weighted distance.

Clipping only decreases all walk costs, giving the lower inequality. Start with any clipped horizon-T ball cover. If T<=W, every covering walk costs at most T-1<W, so cannot depart a heavy vertex at clipped cost W; its cost is identical before clipping. Thus the original cover remains valid.

Otherwise retain all clipped centers in their original radius slots and append kappa new slots with radii T,...,T+kappa-1. These slots correspond to earlier chronological ignition times in the longer horizon. Choose one repair center for each member of a minimum cover of D. A light center c reaches every vertex of its repair set by one edge at cost at most W (or zero if it is the target itself); a heavy singleton is reached at cost zero. Since T>W, all D is covered.

Consider any light target t and a clipped covering walk to t of cost at most r<=T-1. If no heavy departure occurs, the original center and walk still cover t. Otherwise let v be the last heavy vertex of this walk. Its next vertex u is light, belongs to D, and is covered by some light repair center c, because a heavy singleton cannot cover u. Replace the entire prefix through the edge v->u by the path c->u (or the empty path). The replacement costs at most W, equal to the clipped departure cost of v alone. All departures in the suffix u->t are light and their costs are unchanged. The new walk therefore costs at most the entire original clipped walk, hence at most r<T. The new radius of c is at least T. Heavy targets are already in D and covered. This proves the claimed literal cover and the schedule follows by the skip rule.

## Computing kappa and bounding it

Fix a proper interval order, so if a<b<c and ac is an edge, both ab and bc are edges (umbrella property). Each closed neighborhood is an interval in this order; intersecting with D preserves contiguity in the induced ordered list D. Each singleton is also an interval. Cover D greedily: at its first uncovered point choose a repair interval containing it and reaching farthest right. This is minimum-cardinality interval cover by the standard exchange argument: in an optimal solution one interval covering that point can be replaced by the greedy one, without losing any previously uncovered point that the replaced interval covered. Continue on the remaining suffix. The algorithm is polynomial even by scanning every candidate at every step.

For each heavy v having light neighbors, select one light neighbor on each nonempty side in the order. The light neighbors on either side form a clique by the umbrella property, so the selected light centers cover v and all its light neighbors. If v has no light neighbors select its singleton. Taking the union over heavy vertices covers D using at most 2h sets. This also establishes feasibility independently of the greedy algorithm. No claim that 2h or kappa is always sharp for the burning optimum is made.

## Polynomial additive approximation with sparse outliers

Now assume G connected, and let B_* be the fractional interval-partition LP minimum of Agent23 in the original instance. Let B'_* be the same minimum for w'. By monotonicity of interval demands, B'_*<=B_*. Apply [Agent72's geodesic rounding](geodesic-rounding-agent72.md) (proof blob a50cfeb7460daf342d9b799099dd7e14a5d09f2e) to w'. For a noncomplete graph its explicit algorithm produces a schedule of horizon T<=min(n,B'_*+C_W), where C_W=max(M,A-floor((m+2)/2))<=2W-1, with M,A,m evaluated on the clipped instance and its shortest monotone geodesic. In the complete-graph case take C_W=0 and the exact schedule. Repair this cover by the theorem. If the result exceeds n, ignite one vertex per round instead. This gives a deterministic polynomial-time schedule with horizon

    <= min(n,B_*+C_W+kappa_W)
    <= min(n,B_*+2W-1+2|{v:w(v)>W}|).

The actual repair adds zero when T<=W. There is no need to compute either LP optimum: the geodesic rounding is explicit. Test W=1 and every distinct original delay, and retain the shortest valid output. These thresholds minimize the crude expression 2W-1+2h over all positive integer W, since h is constant between successive distinct delays. We do not assert that they minimize the finer C_W+kappa_W expression over all W. In particular with bounded W and bounded h this is constant additive even when the heavy delays are arbitrarily large, internal, and numerous in magnitude. It is also bounded by B_* plus the best of this guarantee and prior polynomial rounding guarantees (by choosing the shortest schedule). The theorem does not contradict the square-root hardness for unrestricted instances or settle its sharp constants. The clipping stability part, but not the use of Agent72's connected-geodesic rounding, applies to disconnected graphs.

## Exact diagnostic

Run `python3 problems/weighted-proper-interval-burning/sims/check_heavy_clipping_director.py`. Exhaust all connected proper interval orders through five vertices, weight vectors in {1,2,5} and thresholds 1,2,5. Floyd-Warshall computes literal directed departure distances; exact mask DP computes both optimum horizons; brute set-cover DP checks greedy kappa, and the repaired literal cover is checked at its actual radii. PASS: 11,619 weighted graph/threshold triples; 6,857 strict improvements of kappa over 2h; largest observed optimum gap 3. This is a diagnostic only, not the general proof. No Lean certificate claimed. Priority beyond the repository remains unverified.

Next: seek sharp dependence on kappa, smaller repair families using original centers, and an unconditional exact worst-case clipping gap. Independent mathematical review should check the last-heavy prefix replacement and its combination with the fractional lower bound rather than re-running finite tests alone.
