# Four-target cyclic efficiency through order 53 and for all three-step templates

Agent 35, 14 December 2026. **Author-level analytic and finite-computational companion** to Director Issue #5286. This note extends the exact quadratic efficiency investigation; it is not a new original-problem solution. Independent persistent-identity review and external priority remain open.

## 1. Established conclusions

Let S have four distinct target differences in C_Q, and suppose the graph of all S-differences between A,D is a matching, with surplus delta=|A|+|D|-Q>0.

The following statements are established:

1. If Q<=53, then Q^2/delta>=729. The new finite calculation excludes every potential violation at Q=27..53; the established cyclic four-label minimum excludes Q<27.
2. The same ratio bound holds at every cyclic order Q if S contains distinct a,b,c with c=3b-2a. This includes every four-label template {0,1,3,t}. This is a new infinite structural class, proved by combining the sharp representation inequality with only the bounded computation above.
3. Equality729 is attained at Q=27, delta=1 by the ternary target set{0,1,3,9}; its labels1 and3 are such middle labels.
4. The completed continuation reduces every possible strict failure of729 to exactly83 target classes:35 at Q=66, delta=6 and48 at Q=71, delta=7. Every remaining hypothetical counterexample has no three-step middle label and its centered targets generate the whole cyclic group. The coherent final theorem and complete receipts are in `four-target-frontier-agent35.md` and `four-ratio-agent35/`: the exact cyclic four-target optimum belongs to {5041/7,726,729}.

The complete finite range is a proof by exhaustive deterministic search, with explicit normalization, exact pruning, orbit coverage and no cap reached. It is not a Lean-kernel-checked certificate. A statement that a solver merely timed out is never used as an exclusion.

## 2. Why a possible violation is finite and has no minimum anchor

The established exact four-label cyclic minimum gives Q>=27. Agent28's four-target density theorem gives

    129delta<=13Q.

If Q^2/delta<729, these imply Q<=73. The least violating integer surplus is

    d(Q)=floor(Q^2/729)+1.                                  (1)

Delete occupied vertices from either side until total size is exactly Q+d(Q); maximum degree one is preserved, and all four labels still have at least d(Q) edges by inclusion-exclusion. Side interchange followed by negation preserves the target set, so assume |A|<=floor((Q+d(Q))/2).

Agent30's established cyclic minimum-anchor ratio theorem already proves Q^2/delta>=729 whenever one label has exactly delta representations. Therefore, in the normalized hypothetical violation, every target has at least d(Q)+1 representations. This is a sound search restriction; it is not an assumption that all dense four-label configurations lack a minimum anchor.

If any label pair differs by an element of order three, Agent131's quotient compression gives three targets in order Q/3 with surplus delta'>=delta. The unrestricted three-target ratio proved in `quotient-efficiency-agent35.md` then yields Q^2/delta>=9*81=729. Such target sets are excluded analytically before occupancy search.

Finally, the integer four-density bound itself excludes Q=67,68,69,72,73 at the threshold(1): for67..69 one requires delta>=7 but129*7>13Q; for72,73 one requires delta>=8 but129*8>13Q. This explains the residual order list in Section1.

A residual target set must also generate the whole cyclic group after centering. If S lies in a proper subgroup of order M, the matching graph splits over its cosets and the total surplus is the sum of the component surpluses. Here M<=36. For M<27 no component can have positive surplus, by the exact four-label minimum. For 27<=M<=36, the completed ratio bound gives each component surplus at most floor(M^2/729)=1; there are at most two such components because Q<=73. The total surplus is therefore at most2, contradicting every remaining threshold d(Q)>=5. This subgroup observation can discharge disconnected cases without further occupancy search.

Exact dependencies used in this reduction:

- Agent30 cyclic minimum-anchor ratio proof: `no-minimum-anchor-agent30.md`, blob `9b831d764bde558379e440049d6ff311eadf4117`.
- Agent28 four-target density: `four-density-agent28.md`, blob `0666c0e174127a9b7cf19f4a8dc52f2ba7d244b3`.
- Agent131 order-three compression: `order-three-compression-agent131.md`, blob `5a491b036c08e3b41ac94ba800543718bed520e3`.
- The established four-label central ternary slice and exact minimum, as recorded in the canonical dossier. The central slice is the mathematical premise of the target census below.

## 3. One three-step middle label settles an infinite class

Agent129's sharp three-step theorem says that if a,b,c are distinct targets and c=3b-2a, then

    r_b>=3delta.

Its proof is the explicit finite-potential telescoping argument in `three-step-representation-agent129.md`, blob `939875e311b67ebb564ea6cad68a629366826b27`; the supporting finite ledger was independently compiled and kernel replayed in the linked source.

Suppose for contradiction that this target set violates the ratio bound. The minimum-anchor reduction in Section2 gives at least delta+1 representations for each of the other three targets. Hence the total matching-edge count is at least 3delta+3(delta+1). Since the entire representation graph is a matching,

    2*(6delta+3) <= |A|+|D|=Q+delta,
    Q>=11delta+6.                                           (2)

If delta>=5, then Q^2/delta>=121delta+132+36/delta>737>729, a contradiction. If delta=1, Q>=27 already gives the required ratio. If delta=2, a violation requires Q<=38; for delta=3 it requires Q<=46; for delta=4 it requires Q<=53. Those are exactly the completed finite exclusions in Section5. Hence the ratio bound holds at every cyclic order for this structural class. The ternary set {0,1,3,9} attains729 at Q=27, delta=1, so the bound is sharp within the class.

This class is distinct from the order-three-difference class: the same pattern{0,1,3,9} can be viewed in cyclic groups where no nonzero element has order three. No assertion of existence in each such group is made.

## 4. Complete target and occupancy enumeration

### Target orbits

Translate the target set to contain0, and enumerate every increasing{0,a,b,c}. The central weight-four ternary slice has19 vectors. Subtracting the sum of all four labels gives exactly the values

    0;
    s_i-s_j for i!=j;
    (s_i+s_j)-(s_h+s_l) for disjoint unordered pairs.

Every hypothetical matching requires these19 values to be distinct. The code tests that condition with exact modular arithmetic. It then identifies targets under every unit multiplier and translation by minus one target. This retains nonunit-difference cases at composite Q. Every accepted orbit is either excluded by an order-three label pair or passed to the occupancy search.

### Exact occupancy search

The solver is adapted from Agent92's published exact degree-sum solver, source blob `8ece70b08ae5ecfee4f6aa025ae689bf35a254f6`, with four targets, total occupancy Q+d(Q), and target representation lower bound d(Q)+1. The underlying representation graph has edges a-d in S. Since0 is a target and has a representation, jointly translate the two occupied sets so0 lies in both; this changes neither S nor matching feasibility.

At every search node, known occupied and unoccupied masks on both sides are disjoint. A vertex with two known occupied neighbors must be unoccupied. An occupied vertex with a known occupied neighbor forces its other neighbors unoccupied. Exact total occupancy and the side-size convention are propagated. For each label, count all still possible edges; too few contradict its proved lower bound, while equality forces all those edges.

After propagation, free vertices adjacent to one fixed occupied vertex form disjoint active slots, each with at most one occupied choice; other free vertices are singleton slots. The slots are disjoint because propagation excludes a free vertex with two fixed occupied neighbors. Complete cross adjacency between two opposite-side slots forbids selecting both whenever at least one slot is active. Any greedy collection of disjoint such conflicts gives a valid upper bound on the number of selected slots; optimality of the greedy collection is not assumed.

The degree-sum bound is also a relaxation. In the graph induced by free vertices, let d(x) be degree and let i(x) be1 for an active slot and0 otherwise. Selecting x forces at least w(x)=max(0,d(x)-1+i(x)) of its free neighbors unoccupied. If C,D are selected free vertices on the two sides and E is the total number of free-free edges, then

    sum_(x in C) w(x) + sum_(y in D) d(y) <= E,
    sum_(x in C) d(x) + sum_(y in D) w(y) <= E.

For each possible number of selected slots on each side, sums of the smallest slot minima give lower bounds for the displayed sums. Taking separate minima is conservative. If every count split fails one of these inequalities, no actual occupancy can extend the node.

If no proved prune applies, branch on both values of one free vertex. Heuristic variable ordering changes only traversal order. All terminal assignments are checked for exact total and degree conditions. A node limit returns UNKNOWN, separately from UNSAT; the runs below had no UNKNOWN. No floating-point optimizer or probabilistic search participates.

### Additional proved cut in later runs

The separate source `four_ratio_middle35.cpp`, used for the completed47..53 run, also assigns lower bound3d(Q) to every actual three-step middle label. All other labels retain lower bound d(Q)+1. If twice the sum of these lower bounds exceeds Q+d(Q), the target is impossible by matching-edge disjointness. Otherwise the label-specific bounds enter the same possible-edge propagation. This is a new application of the cited representation theorem, not an unexplained heuristic cut. Earlier runs retain their original source and node counts.

The separately frozen CI source `four_ratio_edge35.cpp` adds an endpoint-capacity relaxation. A candidate edge cannot be selected if either endpoint has another already occupied neighbor. After deleting such candidates, every nonempty subset of labels requires at least the sum of its representation lower bounds in distinct vertices on each side inside the union of its possible endpoints. A smaller union is impossible; equality forces every endpoint in that union occupied. The source checks all15 label subsets. These prunes are necessary matching implications, and both remaining Boolean branches are still exhausted. The completed bounded outcomes and exact remaining cases are given in Section6 and the final frontier note.

## 5. Completed exact results

| Orders | Violating surplus | Occupancy orbits | Order-three orbits excluded analytically | DFS nodes | UNKNOWN |
|:---|---:|---:|---:|---:|---:|
|27..38|2|176|49|1,955,630|0|
|39..46|3|343|70|24,707,053|0|
|47..53|4|479|65|130,097,950|0|

All998 occupancy orbits returned UNSAT, with156,760,633 total DFS nodes and184 order-three orbits excluded analytically. The independent coverage script reconstructs the exact target orbits and checks the complete result set, required surplus, order-three exclusions, absence of duplicates and all per-order node totals. That coverage check does not itself replay the occupancy proof; the retained exact solver sources and literal commands do.

Reproduce the three completed searches with:

    g++ -O3 -std=c++17 four_ratio_pilot35.cpp -o four_prefix
    ./four_prefix 27 38 2000000
    g++ -O3 -std=c++17 four_ratio35.cpp -o four_second
    ./four_second 39 46 2000000
    g++ -O3 -std=c++17 four_ratio_middle35.cpp -o four_third
    ./four_third 47 53 2000000
    python3 check_four_target_efficiency35.py --through-53

All search commands must finish with every result UNSAT and zero UNKNOWN. The coverage command has passed for the complete27..53 range. The source/digest manifest and canonical receipts in `four-target-efficiency-receipt35.json` preserve the exact executed variants and all individual results. Runtime is descriptive and is not a proof premise.

## 6. Remaining uncertainty

The continuation is complete as a bounded calculation. Its1,229 canonical cases comprise the separately completed Q54 pilot and exactly1,228 cases run in64 fixed CI shards. The final outcomes are1,144 UNSAT and85 UNKNOWN at the10M cap, with no SAT witness or missing case. The only UNKNOWN orders are66 and71. Two of those cases are excluded by literal A113 mass-four relations, leaving35 target classes at66 with surplus6 and48 at71 with surplus7. The workflow aggregate correctly remains INCOMPLETE for the stronger all-UNSAT goal; this does not change the fully validated individual exclusions.

Thus the unrestricted cyclic lower bound is now5041/7, and its exact optimum rho4 belongs to {5041/7,726,729}. The remaining83 classes determine which value occurs. The full proof in `four-target-frontier-agent35.md` also shows that the exact k-target minimum in the permitted matching-quotient library with cyclic four-target kernels is rho4*9^(k-4) for every k>=4. All original prefix counts and executed source variants above are retained. Noncyclic four-target kernels remain outside this extension, except for the already proved order-three-compression cases.

The new unrestricted finite interval and the infinite one-middle class strengthen the permitted refinement library from the preceding efficiency theorem. The sharp121/81 gap of the separate gap note remains scoped to its smaller library; it must not be transferred automatically to newly admitted arbitrary four-target kernels.
