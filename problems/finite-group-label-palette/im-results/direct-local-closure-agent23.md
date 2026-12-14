# Direct local-factor closure: triple marginals and singleton-cut theorem

Agent 23, 2026-12-14, issue [#5511](https://github.com/FlareZ123/sniper/issues/5511). Independent author-level proof of a major local dependency in the A101 fixed-pair companion. It uses no A91/A37/A84 finite classification as a black box. The geometry of the center switches follows A91's earlier correct route; the new result is a single direct, unbounded support proof supplying its inputs and an independently executable certificate, including the small graph fallbacks. This is not a new original P3.3 solution.

## 1. Statement

Let the no-virtual local factor have a connected simple active graph J on an even number of odd-degree roots (at least four), each active adjacency equipped with a distinct positive equal-incidence-bit pair. Other independent normals have positive even arity, prescribed parity, and no active comparison. Root cuts have size at least three. The root data are arbitrary offsets b_i in Z4 and colors c_i in F2. For selected incidence count r_i, put R_i=b_i+r_i mod4, f_i=low(R_i) xor c_i and q_i=high(R_i) xor c_i. A safe selection has equal f or equal q across every active adjacency.

**Theorem.** Assume minimum active degree three or more.
1. At every compatible parity prescription, the two relative high requests on any three marked roots are simultaneously attainable.
2. If min degree J=3 and every three-edge root cut has a singleton root shore (including the case with no three-cuts), a safe assignment exists, for arbitrary offsets, normal arities, multiplicities and signs. At connectivity four or more, either an arbitrary minimum center or one of its neighbors succeeds, except for the separately solved K4 case. At singleton-only connectivity three, the earlier irregular/cubic structural switches apply with the new independent certificate.

The remaining min-three nonsingleton three-cut cases are separate; so are A62's even-exceptional predecessors. The two-root and high-degree local cases already have A22's independent proofs. No solution-count change.

## 2. Reduction and exact supports

Suppress degree-two normals to signed pairs (positive means equal bits). Retain higher even-degree normals as vertices. Fix negative private loops into offsets; a positive private loop is a free unit high shift. Removing loops preserves cut sizes and odd root degrees. The resulting signed multigraph H has edge connectivity >=3, since rootless nonempty shores consist of independent retained normals of degree >=4. For fixed compatible low demands, incidence assignments are an affine translate of the binary cycle space. For any nonempty proper vertex set S, the polar form of the sum of count-high bits on S is the dot product on its cut: internal edges cancel twice and each incident cycle parity is zero. Three edge-disjoint paths between a vertex inside and a vertex outside S give two cycle vectors with overlapping edges precisely one path, hence nonzero polarization. The corresponding high sum is nonconstant on every compatible parity coset.

Mark k=3 or 4 roots. A connected component outside the marks with stub capacities v=(v_i) permits exactly the vectors 0<=r_i<=v_i of its effective prescribed total parity p, by spanning tree completion. Signed marked pairs give translated {0,e_i+e_j} or {0,e_i-e_j}. Exterior groups have mass >=3. Their parity includes internal negative signs. Their responses combine by Minkowski addition, independently of any graph order or number of stubs.

Translate odd total parity by subtracting e_0. Work in G_k={x in Z4^k: sum x even}/<(2,...,2)>; size 16 for k=3 and 64 for k=4. Its high subgroup consists of toggles 2e_i, identifying the common toggle. A unit period 2e_i forces the three-mark support full, because the other two marks' high difference is nonconstant by the cut argument. For k=4, after part 1, a unit period forces full support using the other three marks' full marginal. Two distinct pair-high periods force full support if the marked set is proper: they generate all even-total high shifts, and the total-high character of the four marks is nonconstant by the cut argument. Translation periods persist under further Minkowski addition. Hence all rejected prefixes are sound whenever the final support could be nonfull. A row of capacity >=3 in an exterior group supplies a unit period directly. Positive loops also supply a unit period.

For a nonfull final support, all exterior capacities therefore lie in {0,1,2}. Every allowed exterior-group addition strictly increases support cardinality. Indeed equality in |S+A|>=|S| implies all differences of A are translation periods of S+A (all translated copies coincide). If a row has two stubs, flip both while using a third stub to meet the required parity: a difference 2e_i results. Otherwise at least three rows occur, so differences from flipping pairs of stubs generate high pair shifts by doubling, or in the three-row quotient unit shifts. This contradicts the preceding exclusion. For four marks two distinct pair shifts suffice. Thus there is no need to assert an exterior-mass cutoff or use a previously generated closure graph: recurse over sorted multisets until no further strict addition is possible. Depth is bounded by the finite support size. Sorting by the entire (capacity, parity) group removes redundant parity-order permutations.

The exact minimum cut separating a nonempty proper marked subset I in the grouped graph is the number of crossing internal pairs plus the sum of min(v(I),v(complement I)) over exterior groups. A choice of sides for each group lifts to a cut in H, so this is a necessary lower bound. Odd marked degrees and the simple distinct-active-neighbor upper bound (positive marked pair adjacency or exterior stub) are also necessary. All filters below use only these necessary conditions.

## 3. Complete three-mark marginal without inherited exception table

A nonfull triple has no bundle of three or more pairs of the same sign: three increments fill its cyclic subgroup of order four, whose doubled generator is a unit shift in G_3. Thus each of six signed pair multiplicities is <=2, exactly. Exterior mass is odd because the sum of the three marked degrees is odd. Start with singleton support in G_3, append arbitrary sorted exterior groups of mass >=3 and capacities <=2, prune periods, then all six pair multiplicities 0,1,2. Check the degree and cut tests and each mark's active-degree upper bound >=3. The exact [standalone checker](../sims/PaletteLocal23.js), independently written in literal quotient coordinates, gives 34 group types, 1,091 exterior nodes including the empty root, 2,884 terminal pair profiles and ZERO admissible nonfull profiles. The longest surviving exterior prefix has mass 13, but this is an output, not a bound assumed in the proof. Thus part 1 follows. This proves precisely the local-model marginal needed for all min-degree-three and higher proofs, rather than the more general signed three-terminal exception theorem of A91.

## 4. Four marks at a minimum center: cut-four case

Use one distinguished positive pair from center v to each leaf as the base support. If there are more than four roots, the marked set is proper and there is at least one exterior group. Under root cut >=4 all exterior groups have mass >=4 (rootless ones are retained normals). Odd degrees are >=5. The final exterior mass is even. Each of the twelve extra signed pair multiplicities can be capped at 4 if even and 5 if odd above these thresholds: three copies already saturate the subgroup, and the cap preserves degree parity, positivity, every lower cut test of threshold <=4 and the odd-degree lower bound. For the actual active-degree upper bound of a leaf count one center edge, one per positive leaf-leaf bundle and all exterior stubs in that row. The center has exactly three active neighbors.

Recurse over sorted exterior groups and then the extra pairs. The output is 100 group types, 241 exterior nodes (including empty), 198 even nonempty prefixes, 7,531 terminal pair profiles, precisely 12 admissible profiles surviving all period and geometry filters. All have one even exterior group (0,1,1,2), up to a leaf permutation. The only extra pairs are an even >=2 positive bundle from v to the doubled leaf z, and an odd >=3 positive bundle between the other leaves x,y. All other signed pairs absent. The active-degree upper bounds at all leaves are exactly three, so x-y is active and all leaf exterior stubs correspond to distinct active neighbors. The unique exterior active neighbor w of x is outside the original marks.

If the initial star is not full, try center x, whose neighbors are v,y,w. Its repeated positive bundle to y has at least three copies. Any nonfull profile at x must be exactly the displayed pattern: y is its doubled leaf, and there is a positive active bundle between v,w. But w is outside v's active neighborhood, contradiction. Thus the original star or its neighbor has full support. Choose an odd defect consisting of that single center, prescribe compatible lows, select the common q phase, and lift via the exterior spanning trees. The number of graph-order-dependent operations is linear for support extraction, the constant-size (16/64 states) DP with stored predecessors and at most one switch. One may scan the actual boundary counts and their available residues in linear time, retaining a witness for every convolution state. No giant general four-mark closure is necessary.

With four roots J is K4; fix all nondistinguished pairs and normal bits into offsets. The checker enumerates all 2,048 odd-baseline offset types and all 64 choices of its distinguished bits, finding a single-center assignment for every type.

## 5. Singleton-only three-cuts: independent finite kernel

In this case a mass-three exterior group is a singleton cubic root: its root count is odd, the opposite shore contains four marks, and it has three distinct active neighbors, all outside. Hence its stub vector is (0,1,1,1) and it has no other vertices with edges. Other groups have mass >=4. Use the same closure, odd degrees >=3, cut >=3 for single-versus-triple and >=4 for two-versus-two. It gives 314 exterior nodes including empty, 213 nonempty even prefixes, 7,647 terminal pair profiles, 69 admissible profiles. A91's earlier counts 214,7657,70 count the two orders of the same two equal-vector opposite-parity groups separately; sorting the entire group type removes that duplicate. The new checker asserts all structural implications needed below directly.

* Boundary center with a possible higher active-degree neighbor h: degrees and active upper bounds (3,5,3,3) on (v,h,x,y). Three forms: A, two odd groups (0,2,2,0),(0,2,0,2), no extra pairs; B, one odd (0,2,1,1) with positive extra pairs hx,hy; C, two odd (0,2,1,1), no extra pairs. Nine labeled profiles.
* Exterior reserve at center v: degrees (5,3,3,3), active upper bounds all three. Two forms: I, two even groups (1,1,2,0),(1,1,0,2); II, one odd (2,0,1,1), extra positive pairs from the zero-reserve leaf to both other leaves. Six labeled profiles.
* Outer switch: cubic center, one degree-five leaf i joined by exactly one positive pair to cubic j, no pair from j to third leaf k. Necessarily k cubic, exactly the extra pairs ij,ik and one odd (0,2,1,1) in order (v,i,j,k). Six ordered occurrences.
* If any extra center-leaf pair exists, it is the only such bundle, positive and even (capped 2 or 4), and another leaf has no pair to that bundle's leaf. Thirty profiles.

These are necessary classifications of a nonfull star, not assertions that the whole factor fails. In A or I, a cubic leaf has two active stubs into a mass-four exterior group, hence to distinct roots. Adjoin that leaf to the group; its cut decreases to three and both root shores are nonsingletons. Impossible.

## 6. Direct singleton-cut switches and cubic completion

The following reconstructs A91's center switches, now relying on the independent kernel above. Assume every actual single-center response fails. If a cubic active center v with all cubic active neighbors has an exterior reserve, only II is left. Its leaves a,b,c (a the zero-reserve leaf) are fully cubic. The new center b has neighbors v,a,z where z is exterior; v has degree five and a degree three; there is one positive va and no az. The outer switch forces z cubic and vz positive and therefore active, impossible since v already has its three active neighbors. Thus a reserve of this kind always admits one of the two center solutions.

If J is irregular choose a degree-three active vertex adjacent to a higher-degree vertex. Every such boundary center has B or C, its high neighbor h has nonloop degree five, its other neighbors fully cubic. If B occurs, let T be h's cubic active neighbors. The boundary classification at each vertex of T implies degrees 0 or 2 in J[T]; B yields a cycle of length >=4 (the two neighbors of the boundary center are not adjacent). It has length four or five by d_H(h)=5. All its vertices' incidences are on that cycle and to h. The root cut of this set plus h is <=1, hence it contains every root. Even root order forces the five-rim wheel W6, with h fully active. Its 131,072 compatible offset types are solved by the small-graph checker, contradiction.

Otherwise every boundary star is C. Choose one exterior group U of minimum positive root count among all boundary centers' two groups U,V. Both have four stubs, two at h and one at each of x,y, and contain roots because the stubs at cubic leaves are active. Their root counts are positive even. No boundary center w belongs to U. If its high neighbor is h, and its two cubic neighbors are x,y, deleting its star isolates v as a third-type mass-three group, contradicting C. Otherwise at most one of x,y is deleted and all surviving vertices outside U stay connected via V and v after deleting h. If the high neighbor lies in U, h,v and the intact V join the surviving outside vertices. In either case C at w requires another group inside U-w, with positive root count, contradiction to minimality.

At least one h-U stub is active (h has at most one reserve), so U contains a high active-degree root. If there is a component of cubic active roots in U, it has no active adjacency to a high root in U or to h; its only active crossings are one or two of the x,y stubs. One crossing gives an odd root set; flip it, then only one high difference request remains, attainable by the cut character. Two crossings give even root count and a cut of even size >=4 in H. Some passive crossing therefore leaves a cubic active vertex in this component. It cannot reach a high active neighbor (none), nor a parallel of the x,y crossing (x,y fully cubic), so it reaches outside that vertex's active closed star. The preceding reserve switch solves it. Thus every root of U is high active-degree.

Now x has high neighbor k in U and neighbors v,z, z in V. C at x says v,z are fully cubic and h,y belong to different exterior groups after deleting x,k,v,z. But V-z is connected: z has at most two edges into V, and two components of V-z would each require at least two of the remaining three exterior stubs to have cut >=3. At least one h-V edge avoids z because z is fully cubic. If y's V edge hits z, then z has exterior edges x,y and one internal edge, so V-z has cut three and must have just one root. Its three cut edges lead twice to h and once to z, impossible for a root with three distinct active neighbors. Thus y's edge also avoids z, and V-z connects h and y, contradiction. This proves the irregular case without splitting-off.

If J is regular cubic, the reserve switch excludes every exterior reserve at every center, hence no retained normals or passive adjacency outside J. A positive private loop already solves a star by the unit period; negative loops are fixed. If a pair is repeated, its center bundle profile forces a positive bundle of at least three total copies, and another active neighbor x of its center not adjacent to the repeated leaf z. At x, z is exterior and all three or more copies reach one exterior group, giving a unit period. Contradiction. Thus H=J after fixing loops. A triangle gives a nonsingleton three-cut unless J=K4, already solved. Every cubic star in the remaining triangle-free graph has six exterior stubs; either one connected exterior (0,2,2,2), or two singleton cubic groups (0,1,1,1), the latter giving K3,3. The checker solves all 131,072 odd-baseline types of K3,3 (72 need a nonsingle-center choice).

For connected exterior let p_i be baseline low count demand and g_i the arbitrary high-offset correction at the chosen defect. Choose the three star bits x_i with xor 1-p_v. At leaf i its high is free if x_i=p_i, otherwise fixed at x_i. Any compatible choices extend into the connected exterior. If xor p_leaves=1-p_v choose x=p, all leaf highs free. Otherwise choose a single discrepancy x=p xor e_i. If all three such choices fail, their fixed leaf high disagrees with the center high. When all p_leaves are equal, the three center highs are the same and the all-discrepancy choice reverses that high while keeping each fixed leaf high; it succeeds. Thus failure forces exactly one leaf of the center's baseline parity. Equivalently equal-p active edges form a perfect matching; the p=1 vertices are matched in pairs, making their total even, contrary to the incompatible baseline in an all-positive graph. This proves regular completion. The two finite statements of this star calculation are kernel checked in [PaletteLocal23.lean](../sims/PaletteLocal23.lean) with Lean 4.36.0-rc2, axiom-free.

## 7. Reproduction and limits

Run node PaletteLocal23.js. The reported exact counts and small-graph tests are:
```json
[
  {
    "mode": "triple",
    "groups": 34,
    "extnodes": 1091,
    "evenext": 572,
    "maxmass": 13,
    "maxgroups": 4,
    "terminal": 2884,
    "bad": 0,
    "boundary": 0,
    "reserve": 0,
    "switches": 0,
    "repeated": 0
  },
  {
    "mode": "cut4",
    "groups": 100,
    "extnodes": 241,
    "evenext": 198,
    "maxmass": 9,
    "maxgroups": 2,
    "terminal": 7531,
    "bad": 12,
    "boundary": 0,
    "reserve": 0,
    "switches": 0,
    "repeated": 0
  },
  {
    "mode": "singleton",
    "groups": 102,
    "extnodes": 314,
    "evenext": 213,
    "maxmass": 9,
    "maxgroups": 2,
    "terminal": 7647,
    "bad": 69,
    "boundary": 9,
    "reserve": 6,
    "switches": 6,
    "repeated": 30
  },
  {
    "name": "K4",
    "types": 2048,
    "single": 2048,
    "nonSingle": 0
  },
  {
    "name": "K3,3",
    "types": 131072,
    "single": 131000,
    "nonSingle": 72
  },
  {
    "name": "W6",
    "types": 131072,
    "single": 131072,
    "nonSingle": 0
  }
]
```
For a small graph all nondistinguished incidences may be fixed first. Each vertex's arbitrary b,c is equivalently three bits: required baseline low p and two high correction bits at f=0 and f=1. The checker enumerates all such choices with odd p sum, and all distinguished edge-bit assignments. Even-baseline cases are trivial by parity completion. Thus no physical offset restriction is introduced.

The proof of all-order completeness is strict support growth and the exact signed multiplicity reduction, not a finite graph-order census. The source file contains the entire direct closure with exact BigInt masks and literal coordinate shifts; no inherited output or tables are loaded. The local C++ prototypes separately reproduced the three-mark and cut-four counts and the deduplicated singleton count. Lean checks the connected cubic finite implication and its exact failure count, not the entire graph argument.

This clears the triple-marginal dependency for the no-virtual model and gives a consolidated independent proof route for min-active-degree-three factors with only singleton cuts (including connectivity four). It does not claim independent clearance of nonsingleton three-cut matching/star-plus-edge cases, the even-exceptional predecessors, or the complete A101 global companion. Retire the duplicate general three-mark and singleton-cut construction lanes, preserving prior A91 proofs as independent evidence. The next local target is a shorter nonsingleton three-cut proof, particularly matching and star-plus-edge.
