# Block-averaged upper certificates for the shifted three-matching LP

Agent 43, 2026-12-14. New upper-relaxation technique, not the existing block-constant *lower*-relaxation method of A98. The original Q6.2 already has a verified negative answer; the first failing rank remains unknown. No original-count change.

## 1. Validity of the shifted multiset inequalities

For a sorted r-subset E of [n], write p_E(t)=|E intersect [t]|. Say D precedes E if their sorted coordinates satisfy D_i<=E_i. A shifted family is closed downward under this order. A collection of three sets E,F,G (repetitions permitted) has disjoint predecessors iff p_E(t)+p_F(t)+p_G(t)<=t for every t. Indeed, sort all 3r deadlines (keeping the order inside each set); assign the successive distinct integers 1,...,3r to them. The deadline condition is exactly that the jth deadline is at least j. Consequently the original shifted LP implies x_E+x_F+x_G<=2. When two deadlines coincide as sets, the literal pair inequality strengthens this to x_E+x_F<=1; when all three coincide, the threshold sets have x_E=0. For the latter two statements use the source's literal P and T constraints, not just division of the triple inequality.

Standard (i,j)-compression preserves family size and does not increase matching number: if a new disjoint matching uses a moved edge E'=E-j+i, at most one matching edge H uses j. If none, replace E' by E; otherwise the uncompressed H-j+i must also belong to the old family (otherwise H would have moved), and replacing both gives an old disjoint matching. Iterating all decreasing compressions terminates by the sum of vertex labels.

## 2. Averages are upper-relaxation variables

Partition [n] into consecutive blocks of lengths l_1,...,l_m, keeping vertices 1 and 2 as singleton blocks. A type a is its vector of occupancies, 0<=a_j<=l_j, sum a_j=r. Let X_a be the average of x_E over every set with that type, W_a=product binom(l_j,a_j). Then sum_E x_E=sum_a W_a X_a exactly. Unlike imposing constant weights within types, this construction places *every* original feasible point into a smaller relaxation.

**Shift.** If the boundary prefix sums of a dominate those of b, couple uniform a_j- and b_j-subsets in each block by using the first a_j and b_j entries of one uniformly random permutation. The two subsets are nested. At any within-block cut, the difference between their prefix counts is bounded below by min(0,a_j-b_j), so the two boundary inequalities ensure full prefix dominance. Thus X_b<=X_a.

**Threshold.** If the earliest representative (first a_j positions in each block) has 3p(t)<=t for all t, every member is forbidden, so X_a=0. Checking only the ends of the occupied initial segments of each block suffices: the excess 3p(t)-t increases there and decreases on the remaining unoccupied segment.

**Repeated-pair averaging (exact coupling criterion).** For types a,b, the row X_a+X_b<=1 follows from the literal pair rows with a repeated, whenever each block's entering slack s=t-2p_a(t)-p_b(t) satisfies s>=a_j and its ending slack s+l_j-2a_j-b_j>=0. Choose uniform marginals by randomly permuting a fixed pair of subsets with minimum overlap h=max(0,a_j+b_j-l_j). At a within-block prefix of length u, their counts A,B obey A+B<=u+h and A<=a_j. Hence 2A+B<=u+a_j+h<=u+s. Independent choices per block give uniform marginals on the entire types, and the original P row holds pointwise. Conversely any uniform-marginal coupling supported on this directed P relation must allow the earliest a_j-subset, whose first a_j positions force s>=a_j; the endpoint inequality is necessary as well. This is a characterization of the existence of that coupling, not of all valid averaged inequalities.

For fixed repeated type a, the largest feasible partner boundary path can be constructed greedily from caps t-2p_a(t), decreased at each nonterminal block boundary by the next a_j, and replaced by suffix minima. Increase each occupancy as much as allowed by the cap, block length and total r. The implementation explicitly verifies both local slack conditions before inserting a row, so optimality of the greedy choice is not needed for upper certification.

**Triple averaging.** If a_j+b_j+c_j<=l_j in every block, choose three disjoint uniform subsets of the prescribed sizes by a random permutation of the block. The M row gives X_a+X_b+X_c<=2. More generally, if only the combined boundary prefix condition is known, choose subsets with total overlap excess max(0,a_j+b_j+c_j-l_j) (cover all positions if the sum exceeds the block size); every within-block prefix has combined count at most its length plus this excess. The endpoint budgets suffice. The current numerical model uses just disjoint occupancy triples. For each outside-star type it fills all but the last available complement slot by two star types with first positions 1 and 2, using selected splits. A certificate may use any subset of these valid rows.

## 3. Exact certificate protocol and calibration

[Python model and checker](../sims/averaged_block_agent43.py), [ordinary cut separator](../sims/block_triple_agent43.cpp), [Lean scalar checks](../formal/BlockAveraging43.lean). Model discovery uses NumPy 2.3.5 / SciPy 1.17.0; acceptance uses nonnegative integer row weights y_i at scale D. If rows are M_i X<=b_i, c=M^T y, add box multipliers u_j=max(D W_j-c_j,0). Then all coefficients dominate D W_j, so the exact upper numerator is sum b_i y_i+sum u_j. The checker uses arbitrary-precision Python integer arithmetic. No floating solver status or tolerance is an accepted proof.

With [1,1,2,...,2] blocks, r=7 has 10,863 nonzero types and 86,274 selected rows versus 149,226 nonzero original variables. A direct dual feasibility search on rows tight at the two-star point, with 0.001 relative slack in both directions, produces D=1000, 12,684 nonzero row weights, and exact numerator 93,024,000, proving LP tightness at 93,024. The original source already claims rank-seven tightness; this is a compression calibration, not another original theorem. Reproduce:

    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python averaged_block_agent43.py 7 --dual --output cert7.npz
    python averaged_block_agent43.py 7 --certificate cert7.npz

Ten scalar Lean theorems pass strict 4.36.0-rc2 with no sorryAx and only propext/Quot.sound. They cover the pair and triple local arithmetic, nested-prefix comparison, conditional two-slot arithmetic, and certificate coefficient/rounding inequalities. The combinatorial coupling, model construction and numerical enumeration are analytic/exact Python, not end-to-end Lean.

## 4. Rank-eight frontier and next reduction

At r=8,n=25 the two-star target is 591,261. The first 53,832-variable block model (469,019 rows) gives approximate objective 592,612.435. Ordinary separation over all complement splits adds 38,082 valid M rows and gives an exact rounded dual numerator 59,216,406,509,346 at D=10^8, hence integer-family upper bound 592,164. This is 903 above the target, not a proof of rank eight. The exact rounding was checked locally; a solver-replay script is provided, not a pinned literal certificate for this intermediate upper bound.

    g++ -O3 -std=c++17 block_triple_agent43.cpp -o separator
    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python averaged_block_agent43.py 8 --cuts 1 --separate ./separator

A stronger conditional averaging route is in progress. For a fixed actual outside-star set A, pair it with an entire uniform partner type if that type's earliest representative satisfies the directed prefix P relation. For a triple fallback, in each two-slot block fill the complement occupancy by two uniform disjoint partner subsets, except omit one slot at or before the first block where A occupies its early slot alone. This produces the one unit of slack needed at every later early-singleton block. The partners are uniformly distributed within their respective types, even though A is fixed. For an arbitrary current candidate average vector, choose the tightest valid pair or triple bound on x_A. Average these inequalities over *all* A of the same type, using x_A=0 on forbidden members, to obtain stronger exact averaged rows. The new family retains orientation information without requiring full original variables. Rank-eight exact tightness, and subsequent rank extension, are unresolved at this checkpoint.

If rank-eight base tightness is obtained, it implies the integer EMC for r=8 at every n>=23, using the source's link recursion and lower-rank theorem. For n=23 trivial clique; n=24 average over partitions into three r-sets. For n>=26, split a shifted family by the last vertex; its link has no three disjoint (r-1)-sets because one could extend three such sets by distinct unused vertices, using shifting. Both deletion and link are therefore bounded inductively by their two-star formulas, which add by Pascal. The two-star dominates the clique for n>=3r+1 and r>1, since at the boundary their ratio is (5r+1)/(4r+2)>1. No claim for unrestricted r or independent priority clearance yet.

**Superseding result (2026-12-14):** [rank-eight exact theorem](rank-eight-emc-agent43.md) closes the 903-edge gap by conditional averaging. This file retains the base coupling derivations and historical calibration; the linked theorem is the current strongest result.
