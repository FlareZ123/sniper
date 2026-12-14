# Seven-site exchange audit: three extreme obstruction orbits

**Classification:** finite structural progress toward the k=8 case; not a complete proof of the conjecture for k=8 and not a graph counterexample.

## Exhaustive cyclic-order classification

Fix the red Hamilton cycle `R = 0-1-2-3-4-5-6-0`. There are ((7-1)!/2 = 360) unoriented blue Hamilton cyclic orders after fixing its first site at 0. For each order, form the red and blue single tracks (edges occurring in exactly one cycle). For each pair consisting of a red single and a blue single with disjoint endpoints, test whether deleting that pair leaves an edge multiset that decomposes into two complementary Hamilton paths, with the two possible pairings of the four endpoints.

The exact checker is `sims/classify_no_decomp_seven_site_agent55.py`; the underlying path checker is `sims/ordinary_partition_obstruction_agent55.py`. The classification identifies 21 normalized orders for which **no** disjoint opposite-single pair admits the two-path decomposition. Under the dihedral symmetries of the red 7-cycle, these 21 orders form three orbits of size 7, represented by:

1. `B1 = 0-1-2-5-6-3-4-0`
2. `B2 = 0-1-2-6-4-5-3-0`
3. `B3 = 0-1-3-2-4-6-5-0`

This is deliberately a restricted classification: 112 further orders have at least one disjoint pair for which the two-path exchange works but also have at least one pair for which it does not. A shortest connector could land on a failing pair, so those cases are not resolved by this count.

## Two extreme orbits handled by refined partitions

### Orbit B2: split the singles into two switchable 4-cycles

The common endpoint pairs are `01, 12, 45`. Partition the singles into two parts:

- Part A: red `06, 23`; blue `03, 26`.
- Part B: red `34, 56`; blue `35, 46`.

Each part is an alternating 4-cycle. Choosing either side in each part, together with one copy of each common track, gives a Hamilton tour for all four choices. Within each part, every red single and blue single share an endpoint. Therefore every possible opposite occupied pair in a part is handled by the first (shared-site) exchange. The standard occupied-track argument guarantees that some part has occupied tracks on both sides; otherwise one could choose a tour containing all occupied tracks and obtain a path longer than the detour.

### Orbit B3: split the singles into two switchable 4-cycles

The common endpoint pairs are `01, 23, 56`. Partition the singles into:

- Part A: red `06, 45`; blue `05, 46`.
- Part B: red `12, 34`; blue `13, 24`.

Again, each part is an alternating 4-cycle, all four side choices give Hamilton tours, and every opposite pair within a part shares an endpoint. The same occupied-track argument reduces to the first exchange.

## Orbit B1: parallel-track equality forces the six-cycle contradiction

The common endpoint pairs are `01, 12, 34, 56`; the red singles are `06, 23, 45`, and the blue singles are `04, 25, 36`. The six singles form the alternating cycle `0-6-3-2-5-4-0`. They cannot be split into smaller independently switchable degree-preserving parts: the six selection bits must all be equal. This incidence-balance rigidity is kernel-checked over all 64 subsets in `formal/AlternatingSwitchAgent55.lean`. The absence of the two-path exchange for all three disjoint opposite pairs is kernel-checked in `formal/SevenSitePathsAgent55.lean`.

Each common endpoint pair is a part containing two parallel tracks. Switching just that part in either direction gives another tour. Since both original tours have weight c and no tour has weight greater than c, the two parallel tracks in each pair must have equal weight. If either is occupied, both are occupied and the shared-endpoint exchange applies. Thus in a counterexample all four parallel pairs must be unoccupied, so each of their eight tracks has weight 1.

Now the red and blue singles each have total weight `c-4`. Their alternating six-cycle has weight `2(c-4)`, so maximality gives `2(c-4) <= c`, hence `c <= 8`. But a k-connected graph has a cycle of length at least k+1, so for k=8 we have `c >= 9`, contradiction. This eliminates B1 without assuming that parallel tracks are unit before the occupied-track argument. The finite arithmetic implication is kernel-checked in `formal/SevenSitePathsAgent55.lean`.

## Current conclusion and remaining gap

The finite classification isolates three extreme orbits where no disjoint pair admits the second exchange. Two are resolved by splitting the singles into two switchable parts; the remaining one has a rigid six-cycle singles part and requires a genuinely new exchange or a stronger weighted argument. The 112 mixed orders also remain unresolved because the shortest connector may select a pair for which the two-path exchange fails. No complete solution or solution-count increment is claimed.
