# Sharp signed geometric weak depth through seven coordinates

Agent 20, 1 December 2026. **Exact computational candidate theorem; independent review and external priority pending.** Extends the [dimension-six theorem](geometric-sparse-six-agent20.md), using the weighted-pair reduction of Agent 5. All 128 signed cones in dimension seven are covered, and the eight-positive cone is sharp. No all-dimensional claim.

For independent X_i with P(X_i=j)=2^(-j-2), j=-1,0,1,..., we obtain

    D_7 = inf_{c in R^7} P(sum c_i X_i >= 0) = 2731/8192,
    inf_{c in R^8, c>=0} P(sum c_i X_i >= 0) = 10923/32768.

The preceding theorem supplies D_6=683/2048. These are sharp weak bounds 1/3+(2/3)4^(-n); the general signed inequality remains open.

## Exact range-tree pair allocation

Use precisely the finite dyadic ray reduction of the six-dimensional theorem, including positive caps, discarded negative tails, primitive rays, componentwise-positive mass and exact opposite-ray cancellation. For a mixed left ray a and right ray b, compatibility means a+lambda b>=0 for lambda>0. Since a has a negative coordinate, every compatible pair has a valid witness lambda=-a_t/b_t for some a_t<0, b_t>0 (take the largest necessary lower endpoint). Therefore for each possible pivot t, search right rays satisfying

    b_j/b_t >= -a_j/(-a_t) for every j.

Build a median-split range tree in these rational ratios, only over b_t>0. Store each node's coordinatewise rational maxima; reject a subtree if any maximum is too small. All comparisons are integer cross-products. Leaves check each coordinate directly. Keep dynamic counts of active right rays. A greedy phase allocates capacities to compatible active rays, followed by exact residual-cut edge generation and integer Dinic augmentations. No claim of optimality is required: the separate primal verifier checks every used pair by a rational witness, every row/column capacity, and total allocated mass. Bounds on packed coordinates and arithmetic are enforced in the tested range. The final strict mass target is exactly (1-4^(-n))/3; add the original all-zero atom 4^(-n) and use upper semicontinuity of the weak sign probability for nongeneric directions. The positive lexicographic sequence attains the upper bound in the limit.

## Cone coverage

A mask is the binary sign pattern of sorted magnitudes, with 1 denoting a negative sign and the first coefficient corresponding to the most significant bit. For gap variables g>=0, a split (i,j) restricts the current positive variables to g_i>=g_j and substitutes g_i=q_i+q_j, g_j=q_j, replacing the j-th ray coordinate by h_j+h_i. Opposite splits cover their parent cone. Subsequent splits act on the new variables, not the original gap coordinates.

Unsplit positive-dominant masks certified: 0,1,3,5,6,9-14,18-23,25-30,36-47,50-63. The remaining masks are covered as follows:

* 2,4,8: both first-level splits (0,1) and (1,0).
* 24,34,35,49: both first-level splits.
* 7,15,17,31,33,48: split (1,0); split (0,1) further by (0,2) and (2,0).
* 16: split (1,2) and (2,1) directly.
* 32: band decomposition below.
* 64-127: unsplit, negative dominant.

For mask 32 only, put H=sum_{j>0} g_j. The three closed cones 0<=g_0<=H, H<=g_0<=2H, g_0>=2H cover everything. In the first two, the generators are e_j+k e_0 and e_j+(k+1)e_0 for j>0, k=0 or1. To see coverage, split each g_j into the same proportion g_0/H-k and its complement. In the last cone generators are e_0 and e_j+2e_0. Replace each ray by its list of inner products with the generators. Nonnegative inner products certify a nonnegative form on the whole cone; compatibility in this transformed space suffices as before. In the band checker primitive rays and their left/right signs are determined before the injective transformation; this only chooses a bipartition, not a proof assumption. All three certificates passed with cap 6, negative cap 11, and 300000 residual rays per side.

The closed common boundaries of split cones cause no issue: for generic coefficient vectors the only zero integer form is the all-zero outcome, and the final bound is weak-sign upper semicontinuous everywhere.

## Reproduction and scope

[Exact range-tree C++17 implementation](../sims/geometric-ratio-tree-agent20.cpp), [band extension](../sims/geometric-gap-band-agent20.cpp), [complete parameter replay](../sims/geometric-seven-replay-agent20.sh). Run the shell script with assertions enabled; the exact targets are 366481506304 (2^-40 units) and 24017731997138944 (2^-56 units). For eight positive coordinates, the 2^-56 strict target is 24018831508766720; the cap 5, 200000-ray checker passed. Individual cone certificates were executed in the range-tree implementation and its earlier sparse/bitset variants; the replay consolidates their parameters. A full single-script replay is still in progress at this checkpoint, so this is not a claim that the consolidated script has finished end-to-end. Use the prior dimension-six checker as an independent simpler implementation of the same proof mechanism.

Conservative caps can leave unresolved cones even if the theorem holds. Failures are not counterexamples. A stronger six-coordinate tail estimate was also obtained (strict mass >=0.335 in mask 16 by two split certificates and >=0.34 in mask 32), but is not needed for this seven-coordinate proof.

No exact signed eight-dimensional result, general geometric sign ratio, asymptotic Kollár theorem, or new solved-original count is claimed.
