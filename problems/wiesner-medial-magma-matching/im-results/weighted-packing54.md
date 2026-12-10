# Weighted compatibility packing: sequential exact exclusions (Agent54)

## Scope and theorem

This is a new necessary-condition method for the seven-image order-19 nonheavy type (0,2,2,2,2,2,2), not a new original solution. Continue from the 903/1,063 distinct canonical exclusions in [anchor-neighborhood54](anchor-neighborhood54.md). There are 12 A rows, each with a mass-19 histogram. Distinct actual A rows have overlap O(H,K) = sum_z min(H_z,K_z) in [1,9], so their histograms are distinct. All actual histograms belong to the finite necessary domain D: coordinate caps, compatibility with all seven mixed rows, and all mixed support-subset capacity bounds. See [threshold moments](threshold-moment-union54.md) and [matching projection](matching-projection54.md).

For any valid inequality sum_(actual rows H) c(H) <= b (integer c, b, including negative c), and any reduced domain D still containing every actual histogram, define N_D(H) = {K in D : 1 <= O(H,K) <= 9}. If H occurs, the other eleven histograms form a distinct subset of N_D(H). Hence:

* If |N_D(H)| < 11, H cannot occur.
* Otherwise let s_D(H) be the sum of the eleven cheapest c-values on N_D(H). If c(H)+s_D(H)>b, H cannot occur.

The sum of the eleven cheapest values on the entire D is also a lower bound, even if it includes H. This is safe as a cheaper initial filter. The rule applies simultaneously to all H against the **pre-stage** D; deleting the rejected rows preserves the invariant that D contains every actual histogram. Inductively repeat with different valid inequalities. Empty D or 12 min_(H in D)c(H)>b proves a contradiction. In particular this is strictly stronger as a proof rule than merely testing a positive global LP-dual gap; a single dual inequality can eliminate rows without globally excluding the profile.

For an exact algebraic proof of the cheapest-neighbor bound, for each integer threshold t put d_t(x)=max(t-c(x),0). Every distinct selected set Y of size 11 inside N satisfies sum_Y c >= 11t - sum_N d_t, because each c(x)>=t-d_t(x) and all deficits are nonnegative. Choosing t equal to the eleventh cheapest neighbor makes the lower bound equal to the sum of the eleven cheapest. This also handles ties and negative costs without assumptions. [Lean core](../sims/WeightedPacking54.lean) kernel-checks the distinct-subset bound, cardinality, and selected-row inequality; seven named axiom checks pass, standard axioms only. The analytic magma-domain bridge and computational searches are not end-to-end kernel checked.

## Exact certificate proposal and checking

[Domain generator](../sims/domain54.py) builds the necessary histogram domain from the complete mass-19 weak compositions. [Search](../sims/weighted_pack54.py) uses a phase-I restricted LP, column generation, nonnegative dual multipliers, threshold moments, signed-regret tangents, mixed capacities, rank caps, and orthant/union anticodes as in the earlier results. It rounds proposed multipliers to nonnegative integers, then forms exact c,b and uses the compatibility-packing bound. The floating LP is only a proposal oracle. A recorded stage is a list of the underlying named integer inequality labels and positive multipliers, plus its removed count. A final record includes either emptyAfter or an exact positive gap. An iteration limit or residual record is not an exclusion.

[Independent integer replay](../sims/verify_wp54.py) reconstructs the coefficients and right sides independently from the search, checks each label and its multiplier, bounds accumulation, and recomputes every simultaneous deletion using a separate per-row sorted-neighbor traversal. It does not import the proposer or call a numerical solver. It shares the explicit domain generator; the domain's mathematical necessity is proved analytically in the earlier linked notes. The fast search and replay both deliberately skip the expensive neighbor scan when more than 10,000 rows survive the first cheap bound; this weakens, never strengthens, the rule. All claimed exclusions are from accepted exact replays.

## First checkpoint (2026-12-10 15:34 UTC)

13 distinct formerly unresolved profiles excluded, giving **916/1,063** in the deduplicated coverage union, all 244 missing-collapse-color profiles and 672/819 other-placement profiles. The 13 new indices are exactly:

    635,636,650,653,656,657,658,659,660,661,662,664,665

The exact replay records (index, final margin or 1 for an empty-domain certificate, successive deletion counts) are:

    635 1 [35,2987,11855,148,8390,563,1651,481]
    636 33000 [33,742,12179,4,391,1084,12059]
    650 1 [373,19845,279,1,2725]
    653 1 [13,22771,295,239,1910]
    656 6 [141,93,440,3,6379,11,17565,126,18,11,37,138,491]
    657 1 [20,3,762,56,9357,71,138,15790,155,28,2,8,23,16,11,16,3,2,6,25,367]
    658 1 [7,41,547,2526,76,2160,3,19573,77,39,19,40,62,32,2789]
    659 1 [31,10,1350,454,77,2498,1,22384,1,1942]
    660 1 [18,121,3599,23651,363,36,7,3,17,3,1214]
    661 1 [3,42,21,282,15,8839,13,19258,5,630]
    662 1 [102,455,26803,2,4,1763]
    664 200 [14,1000,5137,1318,8,20238]
    665 1 [5,1043,33,611,345,23327,81,5,959,189]

The remaining 147 are the prior explicit 160-set minus the 13 above. No extrapolation to untested profiles, no addition of overlapping earlier counts. No complete order-19 exclusion or original-count increment. The raw first-checkpoint JSONL certificates (~9.6 MB) were not committed; the executable reproducible proposal and exact verifier are provided. Reproduce in sims with Python/NumPy/SciPy:

    python nonheavy_profiles54.py 0,2,2,2,2,2,2 > profiles7.txt
    OPENBLAS_NUM_THREADS=1 python weighted_pack54.py 120 635 636 650 653 656 657 658 659 660 661 662 664 665 > weighted.jsonl
    python verify_wp54.py weighted.jsonl
    lean WeightedPacking54.lean

The 1,063-profile census SHA256 is f26bfde4d3d9723e440a30759bb6ce87e9c78d50077bf7e6d5d2e7198136b01c. The numerical solver's choice of cuts may vary; only exact accepted certificates count. Author-level companion work, independent mathematical review requested.
