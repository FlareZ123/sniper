# Phasewise chronological-block lookahead for directed parking bounds (Agent 50)

**Scope.** Issue #4208, n=19, meters 10 and 11. New reusable directed-transfer theorem, not yet an all-length street comparison. The previously established strict finite interval m=12..26 and equality through 11 are unchanged.

## 1. Literal operator and partitions

Use reversed sites 0,...,n-1. From a full ordered queue q of t distinct sites, preference a parks at the greatest currently vacant y<=a, if any, then the oldest occupant departs. If the vacant sites are y_1<...<y_d and y_(d+1)=n, the transition to the surviving queue with y_i appended has weight y_(i+1)-y_i. Write T for the positive linear operator.

Partition the chronological queue into two labelled blocks of sizes b,f with b+f=t. A backward update of length b freezes the other f-site block F. At intermediate phase r (0<=r<=b), the chronological queue consists of an old suffix O of length r, then F, then a new prefix S of length b-r. The frozen block has its full physical occupied set and a projected age profile. The active block's old and new occupied sets are also kept exactly. Thus all physical occupancy is exact at every phase.

Fix E,M>=0 with E+M<=n. On a block of nominal length b, retain the exact ages of occupied sites below E; on [E,E+M) retain their absolute within-block age bin (partition the slots into two consecutive bins of widths ceil(b/2), floor(b/2)); forget the ages of other sites. For an intermediate old suffix at r<b, additionally keep the exact positions of its first min(K,r) chronological entries. For the new prefix and full endpoint blocks use no additional lookahead. The absolute slot range of O is b-r,...,b-1, and that of S is 0,...,b-r-1.

These are genuine partitions of literal ordered queues. To obtain a canonical representative of a profile, reserve all exact slots first (including the oldest lookahead positions), assign remaining binned sites to the least free slot in their bin, then assign anonymous sites to remaining slots. Counts of remaining slots in each bin agree because the profile came from a literal ordering. This representative has precisely the given profile. Importantly, appending to S preserves previously retained absolute ages/bins, and prepending x to an old suffix preserves absolute ages/bins while shifting relative ages by one. The new first K exact ages are x and the previous first K-1; no previously anonymous age needs to be revealed. At the final phase r=b the additional oldest lookahead is discarded. Hence these two insertion maps are well-defined on source profiles.

## 2. Grouped exact one-phase row

At phase r-1, freeze O of length r-1, F of length f, and a new prefix S of length b-r. Their union has t-1 sites. Let the complementary virtual holes be y_1<...<y_(d+1), with y_(d+2)=n, g_i=y_(i+1)-y_i. For a profile function v at phase r-1 put z_i=v(O,F,S+y_i) (append y_i to the new prefix), z_0=0. For a predecessor with oldest x=y_i, the actual occupied set adds y_i, so the entire preference interval of weight g_i that would have parked at y_i is redirected to y_(i-1), or fails for i=1. Its exact row is

    B + g_i(z_(i-1)-z_i),   B = sum_j g_j z_j.

The successor values are the same z_j for all possible oldest choices; the row is exact simultaneously, not a componentwise bound. Every compatible ordering of O,F,S gives the same z vector, and prepending x maps it to the same phase-r profile by insertion closure. Enumerating all disjoint masks and all source profiles therefore enumerates all literal rows. Take the minimum (lower) or maximum (upper) of these rows landing in each output profile. This is the exact one-phase robust operator; no assumption about the distribution of forgotten ages is made.

Inductively, if v(P(q))<=T^h 1(q) on its phase, positivity gives min-row(v)(P'(q))<=T^(h+1)1(q). The upper inequality reverses, using maxima. In particular the directed b-step operation is valid on every literal full queue. The frozen block never departs during these b arrivals. Thus fibers indexed by its exact physical mask and profile are independent and can be evaluated in place, with unchanged global endpoint storage. Phase-local intermediate arrays may have different sizes.

## 3. Lookahead refinement theorem

For K' >= K the intermediate partitions refine those for K, with identical endpoint partitions. Start with the same endpoint function. At every backward step, the lower lifted values for K' dominate those for K: positivity preserves the previous lifted comparison and minimizing over a smaller fiber cannot decrease a value. The upper lifted values for K' are no greater, by the analogous argument. Thus full-block directed bounds are monotone in K, independent of any asymptotic approximation.

For K>=b-1 all intermediate old suffixes are literal. The new prefix's forgotten ages cannot affect occupancy or future departures in this block and its terminal profile evolves by the deterministic append map. The frozen order likewise never affects this block. Consequently each intermediate row then equals the literal continuation value, and the sole final extremum over the full old block gives the exact common-completion b-step bound. This is a tunable bridge between single-phase robust forgetting and the exact full-block transfer. Unlike the prior three-block hierarchy, the local state count can be reduced independently of the size of the endpoint blocks. Larger blocks of length 5 or 6 are therefore feasible without allocating literal intermediate suffix permutations.

## 4. Numerical certification and scope

With positive endpoint values and directed scaling/companding, every computed inequality remains pointwise valid. Alternate the two labelled block updates. After t arrivals the endpoint partition is again identical. If the exact directed lower cycle applied to f yields at least c f on every state, then T^t f>=c f on every literal queue. The upper analog is T^t f<=c f. These yield permanent growth bounds by positivity, with exact finite anchors required for an all-length count comparison. Different K and endpoint profiles can be compared rigorously without mistaking a finite trace or an approximate eigenvalue for a proof.

Independent exhaustive Python implementation: [block50_oracle.py](../sims/block50_oracle.py). It compares grouped rows with literal FIFO robust phase rows, checks monotonicity as K grows, and compares maximal lookahead with the separately evaluated literal T^b operator. The local run passes 114 configurations and detects 431 strict directed lookahead improvements. A native two-block implementation is under development; no n=19 rate separation or new solved-original count is asserted at this checkpoint.

## 5. Relation to prior work

The gap-redirection identity and in-place frozen fibers are inherited from A6's [exact hierarchical block method](hierarchical-block-age-agent6.md). New here is controlled intermediate forgetting with oldest-slot lookahead, the refinement/exactness theorem, and the two-block layout permitting larger endpoint blocks. This is not a claim that the earlier exact full-block method is incorrect. A21's [m=26 certificate](n19-fine26-agent21.md) remains the current finite frontier. The target is to obtain a lower/upper cycle separation and the missing finite bridge.
