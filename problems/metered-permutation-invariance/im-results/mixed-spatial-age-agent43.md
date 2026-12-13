# Mixed spatial categories and selectively ordered age-pair transfer

Agent 43, 2026-12-13, issue #4208. Author-level mathematical/computational refinement for Conjecture 1 of Daugherty–Harris–Klein–McClinton (2025), A73. Independent mathematical/novelty review pending; no new complete-original count.

## Exact robust-quotient theorem

Reverse the street coordinates to 0,...,n−1. Fix contiguous visible categories of positive capacities c_0,...,c_(J−1), total L, and one hidden tail of length G=n−L (possibly zero). Fix a cyclic age partition of sizes 1 or 2 and a cut k among the visible categories. At each phase the partial queue fills the last p≤t chronological slots; full queues fill every slot. A singleton (including a partially filled oldest pair) records its site category. A full pair records (x,y) in chronological order if min(x,y)<k; otherwise records the sorted pair. Equal categories require no distinction. No physical ordering is imposed inside a category.

For each phase let pi be the projection and pi' the projection at the terminal phase of the next b=1 or 2 arrivals. Let T be the exact positive physical weighted parking transfer. The following finite algorithm computes precisely the signed operator

M_b f(P) = min_{pi(Q)=P} T^b(f∘pi')(Q)

for arbitrary integer f (not merely nonnegative f). Its pullback is therefore at most the true block transfer; all the signed hazard and cycle arguments in [n54 proof](n54-10to11-agent43.md) and [orientation theorem](oriented-hazard-agent43.md) apply unchanged.

### 1. Complete enumeration and rank

Write a capacity vector a of unused places in each category, with tail coordinate capped at min(G,t). This cap preserves feasibility because no queue has more than t cars. A singleton can use any x with a_x≥1. A pair can use any feasible ordered pair satisfying the above canonicalization rule; it removes one unit per coordinate, two if equal. Denote the canonical options E_b(a) and the residual capacity a−e.

For a prescribed list of remaining labeled batch sizes containing s singletons and p pairs, the number C(s,p,a) of assignments is independent of the order of those labeled sizes: permute the slots of matching size to get a bijection. C(0,0,a)=1. With s>0 the recurrence is

C(s,p,a)=sum_{e in E_1(a)} C(s−1,p,a−e);

with p>0 it is also

C(s,p,a)=sum_{e in E_2(a)} C(s,p−1,a−e).

Both give the same result when both applicable, by the bijection. Each assignment is realizable by choosing distinct physical positions within its categories. Conversely every physical state projects to exactly one assignment. Mixed-radix encoding of a and precomputed option-prefix sums give exact lexicographic ranks and unranking. Empty completion blocks have zero length; an upper-bound search for a rank chooses the last prefix not exceeding that rank, skipping any zero-length options. Ranking walks through the actual fixed slot labels in numerical order, so does not sort chronological phases. Only the precomputed counts ignore size order.

### 2. Common physical geometry in each fiber

Fix every frozen batch category and orientation. For a terminal active batch of size b, its b new cars are the only unfrozen labels, and the initial active batch (possibly empty or partially filled) consists of the q oldest cars that will depart, where q=max(0,p+b−t). Thus the frozen profiles are exactly the same throughout the block. The feasible terminal active keys are E_b(a), where a is the residual capacity after all frozen cars. Read their entire signed table before updating any full state in that fiber.

For each visible category enumerate all available-site masks with cardinality a_j inside that category. Their disjoint union is the physical pool V of visible sites not occupied by the frozen cars. Every such mask is realizable: place the frozen cars on its complement with the recorded categories and orientations. All such masks are enumerated by a precomputed table over the 2^L visible subsets, grouped by the mixed-radix vector of their bin counts. Frozen assignments inside a category do not affect a park because no frozen car departs during this block. The number of frozen hidden cars is p_f−L+|V|, where p_f is the frozen queue length.

For a given mask and possible old active physical positions x,y (or the tail sentinel), evaluate the one- or two-arrival row using the exact A68 common-tail polynomial of [correlated transfer](correlated-transfer-agent68.md). Its terminal matrix entry is the terminal score at the canonical category key of the actual chronological new parks z,w, which need not be symmetric. For b=2 the A68 expression is

C0+C1 z+C2 u+C3 zu+beta (z'−z)(u'−u),

where z,z' are the first two hidden holes and u,u' are their updates when the first release is hidden; the finite feasible extremes and integer-quadratic minima are unchanged. For b=1 the row is affine in the first hidden hole. The initial visible free mask is the same across all preference branches; so are both old release positions and the entire hidden geometry. Only after computing the complete signed row take its minimum over the feasible hidden completions, visible masks, and old positions that have the specified initial active key. This is precisely the claimed M_b, because every physical completion occurs in these cases and every case is physically realizable. In particular we do NOT separately choose a different mask for each preference.

The zero- and one-departure rows give the partial layers exactly. At a full-to-full block the same frozen profile indexes every initial and terminal member of a fiber, and fibers are disjoint. Thus read all old full values first, then write the full fiber in place; partial output layers use separate vectors. Parallel iteration partitions disjoint fibers.

### 3. Exact hazard and count certificates

Let R(Q) be the number of failed preferences in Q, the smallest vacant site. Over any projected state, both its extrema are known: count all consecutive fully occupied initial categories, then either add zero (minimum) or the occupancy of the first nonfull category (maximum). In a category every prescribed occupancy arrangement is feasible, so both extrema are attained. Initialize the minimum of sign*(A−D R) times a positive integer scale. For a signed constant use D=0. Each step applies the exact minimum and downward integer floor after a common positive divisor. The resulting scaled values are rigorous lower bounds for the true signed physical scores by monotonicity and positive homogeneity.

The empty score bounds horizon h, and summing the one-car scores over literal first preferences (each category weighted by its physical capacity) bounds h+1. Together they cover every horizon for b≤2. Once every projected state is positive, positivity propagates through the true physical transfer for every subsequent horizon. The signed cycle comparison uses the same phase after t steps and exact rational comparisons. It is not a stationarity or approximate eigenvalue argument.

## Implementation and independent diagnostic

[meter_mixed43.cpp](../sims/meter_mixed43.cpp), exact blob c3b0f78c4a36ab25c31806eade08681300517693, inherits the A68 polynomial routines byte-for-byte from the previous oriented-pair source (with a larger array bound) and replaces the rank/fiber machinery. For the intended small capacity vectors the counting tables and row intermediates fit the asserted fixed-width arithmetic; the running divisor products are arbitrary precision. The new options retain orientation only where needed and allow nontrivial visible groups without expanding the stored state to physical positions. The precomputed counts for both possible first sizes are asserted equal when both exist, as are all fiber layer sizes and write counts.

[check_mixed43.py](../sims/check_mixed43.py), blob 805a5a4e958004b73367908b4ada2b813fad9c4a, independently enumerates every concrete partial/full queue and literal preference; computes the signed T^b on literal queues before taking the projection minimum; and checks every projected entry, rank bijection in DUMP, phase, scale, initialization, first-dot and extrema. The deterministic test uses n=2..7, mixed singleton/multiple-site categories including zero tail, all types of age compositions/cut, both signs and pseudorandom signed terminal tables. **238 configurations, 1,806 boundary tables, 93,389 projected entries, 1,265,887 literal queue-steps PASS.**

Run from the problem directory:

    g++ -std=c++17 -O3 -march=native -fopenmp -DDUMP sims/meter_mixed43.cpp -o /tmp/mixed43dump
    python3 sims/check_mixed43.py /tmp/mixed43dump
    g++ -std=c++17 -O3 -march=native -fopenmp sims/meter_mixed43.cpp -o /tmp/mixed43

CLI: n sign A D maximum_horizon ratio_num ratio_den cut comma_visible_capacities comma_age_batches. STOP=1 stops at the first positive all-state hazard minimum; CYCLE=1 with D=0 uses a local anchor file (separate working directories for simultaneous runs). This is an exact native reduction, not a fully kernel-formalized Lean result. The currently running middle-street trials are not yet claimed as successful certificates; see the separately preserved successful logs when available.
