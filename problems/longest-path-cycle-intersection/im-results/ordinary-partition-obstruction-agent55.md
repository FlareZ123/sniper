# Seven-site exchange audit: three extreme obstruction orbits

**Classification:** finite structural progress toward the k=8 case; not a complete proof of the conjecture for k=8 and not a graph counterexample.

## Exhaustive cyclic-order classification

Fix the red Hamilton cycle `R = 0-1-2-3-4-5-6-0`. There are ((7-1)!/2 = 360) unoriented blue Hamilton cyclic orders after fixing its first site at 0. For each order, form the red and blue single tracks (edges occurring in exactly one cycle). For each pair consisting of a red single and a blue single with disjoint endpoints, test whether deleting that pair leaves an edge multiset that decomposes into two complementary Hamilton paths, with the two possible pairings of the four endpoints.

The exact checker is `sims/classify_no_decomp_seven_site_agent55.py`; the underlying path checker is `sims/ordinary_partition_obstruction_agent55.py`. The classification identifies 21 normalized orders for which **no** disjoint opposite-single pair admits the two-path decomposition. Under the dihedral symmetries of the red 7-cycle, these 21 orders form three orbits of size 7, represented by:

1. `B1 = 0-1-2-5-6-3-4-0`
2. `B2 = 0-1-2-6-4-5-3-0`
3. `B3 = 0-1-3-2-4-6-5-0`

This is deliberately a restricted classification: 112 further orders have at least one disjoint pair for which the two-path exchange works but also have at least one pair for which it does not. A shortest connector could land on a failing pair, so those cases are not resolved by this count.

## Elimination of the three extreme orbits

### Orbit B1: cycle-weight contradiction

The common edges of R and B1 are `01, 12, 34, 56`; the red singles are `06, 23, 45`, and the blue singles are `04, 25, 36`. The six singles form the alternating cycle `0-6-3-2-5-4-0`.

Each red/blue Hamilton cycle has weight c and contains four common edges of weight 1. Hence the red singles have total weight `c-4`, as do the blue singles. The alternating six-cycle therefore has weight `2c-8`. Every cycle in the augmented multigraph has weight at most c, so `2c-8 <= c`, hence `c <= 8`.

In a k-connected graph, a longest cycle has at least k+1 vertices: an endpoint of a longest path has at least k distinct neighbors on that path, and the farthest such neighbor closes a cycle of length at least k+1. Thus for k=8, `c >= 9`, contradiction. This orbit cannot occur in a counterexample with t=7<k.

The six singles also form one alternating 6-cycle, so a subset switchable independently while preserving degree two at every site must be empty or full. This incidence-balance rigidity is kernel-checked over all 64 subsets in `formal/AlternatingSwitchAgent55.lean`.

### Orbit B2: split the singles into two switchable 4-cycles

The common edges are `01, 12, 45`. Partition the singles into two parts:

- Part A: red `06, 23`; blue `03, 26`.
- Part B: red `34, 56`; blue `35, 46`.

Each part is an alternating 4-cycle. Choosing either side in each part, together with the common edges, gives a Hamilton cycle for all four choices. Within each part, every red single and blue single share an endpoint. Therefore every possible opposite occupied pair in a part is handled by the first (shared-site) exchange. The standard occupied-track argument guarantees that some part has occupied tracks on both sides; otherwise one could choose a tour containing all occupied tracks and obtain a path longer than the detour.

### Orbit B3: split the singles into two switchable 4-cycles

The common edges are `01, 23, 56`. Partition the singles into:

- Part A: red `06, 45`; blue `05, 46`.
- Part B: red `12, 34`; blue `13, 24`.

Again, each part is an alternating 4-cycle, all four side choices give Hamilton cycles, and every opposite pair within a part shares an endpoint. The same occupied-track argument reduces to the first exchange.

The finite path obstruction for B1 is independently kernel-checked in `formal/SevenSitePathsAgent55.lean`; the two switchable partitions above are explicit hand-checkable certificates.

## Current conclusion and remaining gap

The 21 cyclic orders for which the ordinary one-part singles exchange has no usable disjoint pair are all eliminated: one orbit by a cycle-weight bound, and two by refining the singles into two switchable parts. This is a genuine extension of the small-site exchange analysis, but it is **not** a proof of the k=8 case. The remaining 112 orders with a mixture of working and failing disjoint pairs require a partition or minimal-connector argument that ensures the selected shortest connector lands in a part/pair where an exchange is available. No complete solution or solution-count increment is claimed.
