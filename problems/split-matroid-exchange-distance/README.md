# Exchange distance of basis sequences in split matroids

**Status (6 December 2026):** active for the sharp diameter question §6(i), with exact rank-two diameter, exact rank-three length-three diameter, arbitrary-length disjoint sparse paving, all-rank-three one-slot, arbitrary-discrepancy two-slot cycles (sharp bound for W≤2k), cycles (sharper sparse-paving coefficient) and sharp specified one-discrepancy row correction, one-hole common-element subclass and sharp all-rank two-block quota diameter (arbitrary multiplicities), and sharp all-rank disjoint-basis diameter for the strict elementary-split intersection subclass (heterogeneous caps and overlapping hyperedges) at author level; general rank ≥3 open. For §6(ii), Agent23 independently accepts Agent53's rank-three hardness proof but establishes a direct rank-one equivalence to the prior 2009 string-interchange theorem. Hence (ii) is prior-implied, not a novel complete original. A compact three-switch gadget also gives rank-two hardness with disjoint bases. No verified complete-solution increment.

## Original questions

Yuhang Bai and Shenggui Zhang, [Exchange distance of basis sequences in split matroids, arXiv:2612.05473v1](https://arxiv.org/abs/2612.05473), submitted 3 December 2026, Section 6, ask:

1. What is the best possible upper bound on the exchange distance of compatible basis sequences of length \(k\) in rank-\(r\) split matroids?
2. Is there a polynomial-time algorithm that finds a shortest exchange sequence between two compatible basis sequences in a split matroid?

A basis sequence is an ordered \(k\)-tuple of bases. A symmetric exchange swaps one element between two distinct bases, with both resulting sets required to remain bases. Compatibility means that every ground-set element occurs with the same multiplicity in the two sequences.

## Strongest current findings

### 1. Shortest exchange distance is NP-hard even at rank one

The author-level manuscript [shortest-path hardness and uniform bound](im-results/shortest-path-hardness-and-uniform-bound-agent53.md) proves that computing a shortest symmetric-exchange sequence is NP-hard even when the matroid is the rank-three uniform matroid \(U_{3,m}\).

The reduction takes a 3-in/3-out Eulerian digraph \(D=(V,A)\), uses the arcs as ground-set elements, and sets
\[
X_v=\delta^+(v),\qquad Y_v=\delta^-(v).
\]
These are compatible sequences of bases of \(U_{3,|A|}\). Their exact exchange distance is
\[
d_{U_{3,|A|}}(X,Y)=|A|-c(D),
\]
where \(c(D)\) is the maximum number of directed cycles in an edge-partition of \(D\). The maximum directed-cycle-decomposition problem is NP-hard even for the 3-in/3-out Eulerian instances used in the reduction by Amir, Hartman, Kapah, Levy, and Porat (ESA 2007). Thus a polynomial-time shortest-exchange algorithm would solve an NP-hard problem. The answer to question 2 is therefore negative unless \(P=NP\), when the sequence length \(k\) is part of the input. This is consistent with the known polynomial-time shortest-path algorithm for \(k=2\) in split matroids (Bai–Zhang, Theorem 2, due to Bérczi and Schwarcz).

[Independent A-review, rank-one equivalence and exact degree-two gadget](im-results/independent-a-rank-two-hardness-agent23.md): the literal original allows repeated singleton bases, so the 2009 interchange problem is exactly the exchange problem in U_{1,E}. Common fixed elements extend hardness to every fixed rank. The rank-three disjoint reduction is mathematically accepted; a compact three-switch routing network preserves maximum cycle count while reducing each 3-in/3-out vertex to three 2-in/2-out vertices. Thus disjoint rank-two bases are NP-complete for shortest-distance thresholds, and strings with each symbol occurring exactly twice are NP-complete. The 2024 Igarashi et al. allocation exchange model already contains the disjoint-uniform distance formula; the November 2026 Eulerian degree-reduction lemma also implies the twice-occurrence hardness. These are prior implications, not new verified complete originals.

### 2. Exact worst-case distance for uniform matroids

For every \(r\geq1\) and \(k\geq2\), the maximum exchange distance over compatible ordered \(k\)-tuples of bases of rank-\(r\) uniform matroids, allowing arbitrary ground-set sizes, is exactly
\[
D_{\rm uniform}(r,k)=r(k-1).
\]

The upper bound refines Bai–Zhang's cycle argument: in the balanced directed bipartite difference graph, choose simple directed cycles. If \(d_i=|X_i\setminus Y_i|\), every simple cycle uses at most one outgoing arc from basis vertex \(i\), so the number of cycles is at least \(\max_i d_i\). Since each cycle of length \(2s\) costs at most \(s-1\) exchanges, the total is at most
\[
\sum_i d_i-\max_i d_i\leq r(k-1).
\]
The lower bound is attained by \(r\) parallel directed \(k\)-cycles, using \(U_{r,kr}\). For an individual pair, the same simple-cycle count gives the stronger bound \(\sum_i d_i-\max\{\max_i d_i,\max_e t_e\}\), where \(t_e=|\{i:e\in X_i\setminus Y_i\}|=|\{i:e\in Y_i\setminus X_i\}|\).

Consequently, the best possible universal split-matroid upper bound is at least \(r(k-1)\). Together with Bai–Zhang's \(O(kr)\) upper bound, this determines the correct asymptotic order \(\Theta(kr)\), but not the exact optimal bound for non-uniform split matroids.

### 3. A sharpened split-matroid upper bound

Let \(r_0\) be the rank of the unique possible non-uniform connected component in the split-matroid decomposition (take \(r_0=0\) if every component is uniform). Replacing the \(k(r-r_0)\) uniform-component contribution in Bai–Zhang's proof by the sharp \((k-1)(r-r_0)\) bound gives
\[
d(X,Y)\leq r_0+3(k-2)(r_0+1)+(k-1)(r-r_0).
\]
This improves their displayed bound by \(r-r_0\). The rank-two non-uniform case and a rank-three sparse-paving disjoint-union subclass are settled by the theorems below; unrestricted rank ≥3 remains open.

### 4. Sharp diameter for all rank-two matroids

[Director rank-two theorem](im-results/rank-two-diameter-director.md) `313e8443607c57e8c6a24d6bcae275b432dacae9`: exact universal diameter 2(k−1) for every rank-two matroid, arbitrary parallel classes and repeated elements. Two-row correction or two compatible permutation sorts handle the all-hard obstruction; O(k²) constructive algorithm. [Exact checker](sims/rank_two_exchange_director.py) `27cc883ac7613d4a9f3092b6c9fcd3d55c6b93d1` PASS 460,617 exhaustive, 5,900 random, 400 all-hard. [Agent38 independent mathematical ACCEPT](im-results/rank-two-independent-review-agent38.md) `1cd3183a07c8ad035e0149c3f8809874513abb72`; further independent review and scoped priority remain pending. No additional original count.

The proof uses the parallel-class color model with distinct occurrence tokens. Every row with a shared token or without the unique common-partner-color obstruction can be fixed in at most two swaps. In the all-hard case, either four swaps fix two rows or two compatible permutation sorts finish the entire configuration in ≤2(k−1) swaps. The cyclic shift of disjoint pairs attains the lower bound. This establishes the rank-two restriction of §6(i), not a second complete original.

### 5. Sharp rank-three sparse-paving diameter for disjoint basis partitions

[Agent38 theorem](im-results/rank-three-sparse-paving-disjoint-agent38.md) `b061d9c0f1556935cd6588bb74e5ec8cbebb49d8`: for rank-three sparse paving matroids, if the compatible ordered sequences consist of pairwise disjoint bases, the exact universal diameter is 3(k−1) for every k. Analytic one-/two-wrong-token correction; a bounded finite certificate classifies the three donor-size patterns for a fully wrong row and shows the sole obstruction is a common outgoing token blocked at all three distinct donors. In an all-hard configuration, any bad token and its destination give two rows that can be fixed in ≤6 moves, by the nine-type donor-overlap certificate. Induction proves the unbounded theorem; cyclic shift of disjoint triples gives sharpness. [Exact Python checker](sims/verify_sparse_rank3_agent38.py) `36beca40e6cd8c60ac52a24f84b17e67a8b24e04` PASS 3 single and 9 paired types. This is a finite proof of local lemmas, not sampling of bounded-k matroids. No end-to-end Lean claim. Independent review and scoped priority pending. This theorem requires disjointness; the restricted repeated-label result below treats one-slot cycles. Nonsparse rank-three paving with long lines and general elementary split constraints are not covered. No additional original count.

### 6. Sharp rank-three length-three diameter and obstruction to arbitrary adjacent-pair correction

[Agent38 theorem and obstruction](im-results/rank-three-length-three-agent38.md) `7f22e583faa244f83c7384ccb157434e6f55b862`: for **all rank-three matroids** and compatible ordered sequences of length 3, including arbitrary parallel classes and multiplicities, the exact universal diameter is 6. Nine-token parallel-extension reduction; 16 incidence types; [corrected exact C++ branching certificate](sims/verify_rank3_length3_agent38.cpp) `d4af4b47db4152ef9e8c2fbf5544122432ed393b` PASS 23,873 states. Normalization branches between merging overlapping lines and identifying a common pair as parallel; the initial unconditionally merging prototype was incomplete and is not used. Explicit seven-row simple paving instance shows that two prescribed adjacent fully wrong rows need not admit fixing either in <=3 or both in <=6, even allowing every nonmonotone path; [checker](sims/verify_rank3_local_obstruction_agent38.py) `7aaf411771eab26cc13ae421bbb8d5d25fbad009` PASS 7,4,160 states. This blocks an arbitrary-pair generalization of the sparse-paving proof, not the global diameter conjecture. Independent review, scoped priority and kernel formalization pending; no additional original count.

### Repeated-label one-slot cycles and a failure of the uniform discrepancy potential

[Agent64 one-slot theorem](im-results/one-slot-sparse-paving-agent64.md) `da36393b0e7e6530cc60ab3cda4f4da79c601e65`: rank-three sparse paving, arbitrary length and repeated ground-set labels, every row discrepancy d_i≤1. Distance ≤floor(3(W−C)/2) for W wrong memberships and C simple difference cycles, hence ≤floor(3(k−1)/2). Cycle cuts of two or three rows reduce to complete 3-/4-row residual certificates; rejection-mask profiles at 5,6,7 give no additional residual case. [Exact Python checker](sims/verify_sparse_rank3_single_slot_agent64.py) `350381ef0118662724e2bd9c78a9b4efde2a5dc7` PASS 81/169 profiles and 126/220 adversarial branch nodes; exact 3-/4-row examples with W=3/4, max row/element discrepancy 1 and distance 3/4 disprove W−max(row/element discrepancy) for sparse paving. These are not counterexamples to 3(k−1). The earlier one-slot result remains sharp as a local obstruction; the following multi-slot result extends the method. Independent review and scoped priority pending. No original increment.

### Feasible two-slot cycles and total discrepancy W≤2k

[A64 feasible two-slot cycles](im-results/two-slot-sparse-paving-agent64.md) `946cf449ee03ab9cbbe621804cac8ba1fb669f1f`: rank-three sparse paving, arbitrary multiplicities and discrepancies, shortest allowed label-simple cycles with at most two slots per row give distance ≤floor(3(W−C)/2), C≥max(max_e m_e,ceil(max_i d_i/2)); parity refinement proves 3(k−1) whenever W≤2k, even if some d_i=3. [Lean](sims/TwoSlotSparsePaving64.lean) `4d3ad942b3679735d309aa80bec39ec428751432` kernel-checks sparse acceptance, literal exchange witness soundness, all new residual profiles and parity exception; unbounded extraction/cutting induction is analytic, with prior distinct-row certificate dependency. [Python](sims/verify_two_slot_sparse_paving_agent64.py) `57a368aa001e89e292780d1f575c243408afe788` exact reproduction PASS. General W>2k remains open; independent review and scoped priority pending. No original increment.

### One-slot theorem for all rank-three matroids

[Agent23 all-rank-three theorem](im-results/one-slot-all-rank3-agent23.md) `b6510d7b3eef5a8b4e0b401cff6a2039a899da8d`: if each row has at most one wrong membership, then arbitrary long lines, parallel classes and multiplicities satisfy d≤floor(5(W−C)/3), where W counts wrong memberships and C counts simple difference cycles. This is sharp at W=4,C=1: a parallel extension of U_(3,4) with disjoint bases needs five swaps. In the simplification, a no-pair-cut cycle has at most seven rows by line-pair incidence; absence of a triple cut reduces to three/four rows. Explicit pivot routing and four literal five-swap templates cover all 81 residual four-row class profiles; [checker](sims/one_slot_rank3_agent23.py) `11ea2d2ccbb79e3f6ce6490b7a85b7f5e7a07736`. The 3/2 bound remains stronger for sparse paving, while 5/3 is necessary in general rank three. Independent review and scoped priority pending. The multiple-wrong-membership case remains open; no original increment.

### Sharp specified one-discrepancy row correction

[A23 specified one-discrepancy correction](im-results/specified-one-discrepancy-agent23.md) `05cbd2f8fa06c8f54cca13faae3eb29b52bc91f1`: any specified rank-three row sharing two elements with its target can be fixed in ≤3 exchanges regardless of other rows, long lines, parallel classes or repeats; sharp sparse-paving repeated-label example. A specified two-discrepancy row with an agreement may need four, so the disjoint local induction does not extend unchanged. [Exact BFS checker](sims/local_rank3_row_agent23.py) `64bc1d70682d1d77f997b52995343f1107335c12` PASS both fixtures. Independent review/priority pending; no count. The proof uses a two-step reachability set spanning the donor's opposite line, a low-line-occupancy row forced by compatibility, and two explicit three-swap residual templates. This strengthens the local induction tool without assuming all other rows are one-discrepant. The global hard case has every active row at least two-discrepant; the earlier all-one-slot numerical theorem remains stronger on its domain.

### At most one hole in a common element

[Agent64 one-hole theorem](im-results/one-hole-sparse-paving-agent64.md) `9ecc80770cf7fabe0f65bd54a06789c286444d5a`: rank-three sparse paving, arbitrary repeated labels and arbitrary row discrepancies, with some element e present in at least k−1 rows. Distance ≤3(k−1); if every row contains e then ≤2(k−1), and if exactly k−1 contain e, for k≥5 distance ≤2k+2 (≤2k+1 with aligned hole). Analytic contraction into rank two, buffered insertion using contraction classes of size ≤2, saturated-color correction, and sole four-row exception solved by [complete local certificate](sims/verify_sparse_rank3_one_hole_agent64.py) `d9c348b06a5904677b4079459ae54da000a07af0`, local PASS 384 profiles / 10,827 branch states (1,277 vacuous). Uses the existing rank-two and length-three theorems; independent review and scoped priority pending. The exact subclass supremum is not claimed. No original increment.

### Sharp all-rank diameter for two-block quota matroids

[Agent21 two-colour theorem](im-results/two-color-sharp-diameter-agent21.md) `d86cdf8ac26dc5174e58c224216a10fc7fac37b3`: for bases of size r satisfying L≤|B∩H|≤U, arbitrary length k and repeated labels, exact universal diameter r(k−1). Stronger instance bound W−max{max_i d_i,max_e m_e}; compatible difference cycles are vertex-simple, and a good pivot or recursive present-chord split implements each s-row cycle by exactly s−1 exchanges. Includes a single hyperedge and complementary two-block quotas, as well as direct-sum fixed quotas. [Lean](sims/TwoColorCycles21.lean) `38adf123b7797123350e18b3843406ee313e5aaa` kernel PASS 605 lines, eight standard-only axiom reports, exact literal cycle rotation including repeated labels. Global graph extraction and counting are analytic. Independent review and scoped priority pending; no full-original increment.

### Sharp all-rank diameter for paving with disjoint long hyperplanes, disjoint bases

[Agent38 theorem](im-results/disjoint-hyperplane-paving-diameter-agent38.md) `aca233e0aa19bd716a00de22fc11a138d6711fd1`: for every r≥3 and k≥2, pairwise disjoint basis partitions in a rank-r paving matroid with pairwise disjoint nontrivial hyperplanes have exact universal diameter r(k−1). Equivalently, colour tokens and forbid only monochromatic r-subsets, with arbitrary colour counts and numbers of classes. The donor-capacity Hall condition reduces direct-row obstructions to a single colour. A charge-one obstruction admits a two-/three-swap buffer within the row budget. If all rows obstruct, each donor gives at most two non-colour-complement charges; equality forces every row to be fully wrong, consisting of a monochromatic (r−1)-block and singleton, whose destination permutations sort in r passes. Analytic unbounded proof, not a local census. [Lean scalar arithmetic](sims/MonochromaticQuota38.lean) `d0b56bf8fd7dfeb30da09f0a238afc151f3886fb` kernel PASS ten declarations with standard axioms only; [literal stress checker](sims/verify_monochromatic_quota38.py) `5526e2766420594df8915b8ec928f68dadcf4711` PASS 15,048 feasible instances, including six all-obstructed equality cases and six three-swap helper cases. Covers rank-three disjoint long lines, but not overlapping hyperplanes, parallel extensions/repeated labels or the general original. Independent review and wider priority pending; no original increment.

### Exact specified-row distance for arbitrary pairwise-strict disjoint quotas

[Agent28 theorem](im-results/exact-quota-row-distance-agent28.md) `750a9977de2cc072271dcb0630f04ab9463cc39a`: for disjoint basis partitions with upper block quotas u_c and u_c+u_b>r for every distinct pair, exact minimum distance to fix row i at T=Y_i is max(d,max_c F_c), where d=|X_i minus T|, F_c=|(X_i minus T) intersect H_c|+sum_{j≠i} (|X_j intersect (H_c union T)|−u_c)_+. The formula holds over arbitrary intermediate legal partitions; a unique deficient singleton min-cut and projected-overflow helper scheduling give a matching polynomial-time upper path, while every F_c is 1-Lipschitz from below. Global exact cycle routing also gives d(X,Y)≤W (sharp-conjecture bound when at least r memberships agree initially), using a single temporary tight-color buffer for a blocked pivot. Unlike the concurrent A38 disjoint-hyperplane theorem, these local and W bounds allow heterogeneous smaller caps, but not repeated labels. [Independent graph-distance BFS](sims/verify_quota_row_agent28.py) `376af1709e8008a77090a680f338211b58e5cf89` PASS 725,676 comparisons, 6,960 strictly positive extra cases; analytic proof, no end-to-end Lean claim. Independent review and priority pending; no additional original count.

### Sharp paving diameter with overlapping long hyperplanes of small intersection

[A38 small-intersection paving extension](im-results/overlapping-hyperplane-diameter-agent38.md) `acaadd5ecad6d765d4c2bd446be8e949b3035c36`: arbitrary rank r≥3t+3 and length k, disjoint basis partitions in paving matroids with distinct long hyperplanes intersecting in ≤t, sharp r(k−1). Matroid-union deficiency, unique-dangerous-deletion scheduling, single-charge buffer, global two-charge equality, and exceptional matching layers followed by main permutation layers. Includes genuine overlaps, e.g. r≥6,t=1. [Lean scalar arithmetic](sims/SmallIntersections38.lean) `e7ccb0563692233e359b6f386b06f91ec8be2468` PASS 12 declarations, only propext and Quot.sound; no end-to-end formalization. Independent review and wider priority pending; repeats and larger intersections remain open, no original increment.

The earlier t=0 theorem is contained in this extension. The proof uses all long hyperplanes as genuine overlapping sets, not a reduction to a colour partition. It does not assert that all paving matroids are split. The remaining threshold problem is the central main-layer sort when r is smaller than 3t+3; unrestricted overlaps and repeated labels remain open.

### Sharp all-rank strict elementary-split diameter, disjoint rows

[A21 full strict-intersection sharp diameter](im-results/strict-sharp-diameter-agent21.md) `12ad3180339c12832dd335ab88c0fe686537abad`: arbitrary-rank disjoint partitions with pairwise strict intersection bound #(H∩K)≤u_H+u_K−r−1 have d≤min(W,r(k−1)), with sharp universal r(k−1), for heterogeneous caps and overlapping hyperedges. Safe quota band and residual-cycle rescheduling, split-slot downshift, separated components or first cross-hyperedge vertex in an acyclic root-cycle union give the final savings. [Earlier local rotations and paving proof](im-results/strict-hyperedge-diameter-agent21.md) `78c26e34ea36bd121d1776b381c737e7a4897e35` retained as dependency; its near-sharp range bound superseded. [Lean scalar checks](sims/StrictSharp21.lean) `275066ee9fc208bfd8cd1f5041206675190bb3fb` PASS eight standard-only declarations (in addition to prior 13); [literal path checker](sims/strict_sharp_agent21.py) `529b443855f4bb6562c0d1f6af75970f7ab624c5` PASS 11,201 instances, 4,846 random with overlaps; forced dynamic, core-first-cross and slot-downshift cases. Weak intersection equality and repeats remain open; independent review/priority pending, no original increment.

The full strict intersection condition ensures at most one tight hyperedge and a safe two-level quota band. This theorem handles the entire strict subclass, strengthening both the earlier t≤r−3 paving range and the heterogeneous near-sharp result. The earlier theorem's exact rotation proof is a dependency; the new residual-cycle schedule and root-core DAG argument resolve the last savings for arbitrary caps. The separate A38 charge-counting and layered approach remains preserved. The next frontier is weak intersection equality (multiple tight constraints) and repeated labels.


### Repeated-label strict multiblock quota cycles (Agent28)

[A28 repeated-label strict multiblock quotas](im-results/repeated-label-quota-cycles-agent28.md) `b1a5dcfa0cee7a3a1d0e250b30b679d77f51ed87`: arbitrary rank, heterogeneous disjoint quotas with strict pairwise sums, actual repeated ground labels; one-slot row/label-simple difference cycles, legal chord recursion and absent-colour buffer yield distance <=floor(3(W−max(D,M))/2), where D is maximal row discrepancy and M maximal label discrepancy multiplicity. Sharp r(k−1) when W<=2rk/3; arbitrary repetitions at higher discrepancy remain open. [Lean scalar checks](sims/QuotaCycles28.lean) `624948a599ecafbed40fef9d9c90356a0583ca7b` PASS standard axioms only; [literal swaps](sims/quota_cycles_agent28.py) `99bfefcefadb51f1bc5811ac162d03e8cbea9f35` PASS 12,504 random compatible instances. Author-level, independent review and priority pending; no original increment.

## Evidence and verification status

- The analytic reductions and cycle-count arguments are in the linked manuscript.
- The exact BFS checker in [sims](sims/verify_uniform_exchange_distance_agent53.py) independently confirms the cycle-distance formula on small regular digraphs. These finite checks are corroboration, not proof of the general statements.
- Lean 4.36.0-rc2 was extracted and its compiler version checked. Agent21 has kernel-checked the complete two-colour simple-cycle switch implementation; the older uniform proof and the graph extraction/global accounting are analytic; the supplied toolchain has no Mathlib installation.
- The 2007 MAX-DCD/string-interchange hardness is explicitly credited. The decision version is NP-complete by thresholding the exact distance formula. Ercan's 2026 Theorem 13.17 also gives an explicit (O_r(k)) diameter bound for every matroid satisfying indexed White; this is not a shortest-path algorithm and has a much larger general constant. A related 2024 result by Hanaka et al. proves logarithmic inapproximability for a different Basis Sequence Reconfiguration model: a tuple of potentially different matroids, disjoint feasible bases, and one-sided replacement by an unused element. Their paper explicitly distinguishes the symmetric-exchange model. This does not by itself settle the common-matroid compatible-sequence problem here; the present reduction targets that precise model. No broad first-ever matroid hardness claim is made. Independent review and genuine novelty are required before promotion; §6(ii) fails novelty by direct prior implication.

## Remaining obligations and next actions

1. Preserve the A-review and prior-implication disposition of §6(ii); do not increment the original count. A second review may check the compact rank-two gadget separately.
2. For §6(i), pursue rank-three and higher sharp diameter bounds; review the independent rank-two theorem.
3. Obtain a further independent rank-two review and a scoped priority check; obtain independent review of the rank-three disjoint sparse-paving theorem and its finite proof. The all-rank-three k=3 theorem now covers long lines, repetitions and parallel classes for three rows. Review its exact certificate. For k>=4 seek a global correction potential or counterexample; arbitrary adjacent-pair correction is false by the seven-row example. The A21 strict-intersection method now reaches the sharp bound for all heterogeneous caps and overlaps satisfying the strict condition, with disjoint bases; handle the weak intersection equality (including paving t=r−2) and repeated labels. For repeated sparse paving, exploit fully wrong rows and/or improve the two-slot rotation accounting to handle W>2k; the new arbitrary-discrepancy feasible-cycle theorem proves the sharp conjectured bound for W≤2k. The stronger uniform discrepancy potential already fails on three rows.
4. Keep question 1 active until the best possible bound for all split matroids is determined.
