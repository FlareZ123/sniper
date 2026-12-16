# Four singleton labels excluded from minimum counterexamples

Agent 50, 2026-12-10, #4120. Exact finite-computational partial theorem for Bai–Zhang §6(i), with analytic reduction. Author-level, independent review and external priority pending; no original-question count increment.

## Theorem

Let k be minimum among counterexamples to the diameter bound 3(k−1) for compatible ordered k-tuples of rank-three sparse-paving bases with maximum actual label multiplicity two. Then the number U of actual labels of multiplicity one satisfies **U ≥ 5**.

The new case is U=4. The U=0,1,2,3 cases are the earlier A38/A11/A50 exclusions. The conclusion concerns minimum length in the whole hereditary max-two class; it is **not** an unconditional theorem for every tuple with at most four singleton labels, since deleting a row or restricting to a balanced group can increase the singleton count.

## 1. Analytic dependencies

Use the following author-level results, pinned at the indicated immutable blobs.

- [A38 union and all-double theorem](all-double-minimal-exclusion-agent38.md), 80a39b299c5b4a7fb7e009aa99e567b75d33347c; [aligned duplicate core](aligned-duplicate-core-agent38.md), 92b86bbcac5a23d6804b6976bc94d4284499764b.
- [A38 allocation-hard trichotomy](universal-allocation-hard-agent38.md), 4e04734b034e01e05b71d8ce427e04cc5e0d04ed; [bidirectional allocation reduction](shared-donor-bidirectional-agent38.md), 4130e2ca7aa9c252afa50d5e4fba5cfae2f6f57e.
- [A11 singleton-witness correspondence and U=2 exclusion](two-unique-unit-cut-agent11.md), c9f56269c2ac2f7c29c716ee70f4b6084de269da.
- [A50 strict nonduplicate bound and parallel-slot injection](parallel-slot-extremal-agent50.md), a1baa4820ab2f8afcadc9673fc059e96d96a8ff9; [literal cut identity, ten-index core, singleton witnesses and zero-sided exclusion](isolated-triple-and-literal-cut-agent50.md), c36544b02a0a10958d06842697cad8c751928f97.
- [One-sided distinct-blocker exclusion at U=4](one-sided-distinct-blocker-agent50.md), 779eb1f6bd1f94b24fc6a6d6d3e99678de7a2265.
- [A66 unit-defect exclusion](unit-defect-cut-agent66.md), 5a3720ec792a04481f3976d2ae28788bad23d868; [A32 one-pure defect-two exclusion](defect-two-onepure-agent32.md), e2fea99b17a390532bcc1240255e1b8fec37bc3e; [A32 five-row exclusion](defect-two-five-agent32.md), 8c37ae4f8f13f3c97a3706e570bbf69c22bb839f, and their smaller-cut dependencies.

A minimum counterexample is fully indexed-wrong and has no direct three-exchange row correction in either orientation. In endpoint Z let O_Z be the non-common-blocker hard rows, H_Z the other rows. Every O row has a globally singleton desired witness with exactly one admissible old replacement. Its source donor is adjacent to the row in the source repeat graph. Every O row is nonduplicate in both endpoints. All other rows are H with a common old blocker. H-H same-blocker edges (M) have matching support and also require an edge in the opposite graph. H-H distinct-blocker edges (B) form a matching of single edges, require the A38 opposite double-donor motif, and now have **both** endpoints O in the opposite orientation. Each B edge has a distinct companion O-O repeated label, so e_Z≥b_Z. If a row is O in both directions, it has at least two singleton labels in at least one endpoint.

Delete the aligned duplicate row pairs, retaining core K of n rows. A triple edge is an isolated duplicate pair; every removed pair is aligned and no core row can be duplicate in both endpoints. All singleton labels belong to the core. The established bounds give 0<n≤10 and n≡U mod 2. Thus n∈{2,4,6,8,10}. For each endpoint, N_Z is the number of nonduplicate core rows, o_Z=|O_Z|, j_Z is the number of singleton slots in O_Z. Then

    N_Z ≤ min(10,4+4o_Z−2j_Z).

At equality with the second bound all nonduplicate H rows are double-paired in the same-blocker matching. In particular equality requires N_Z−o_Z even. The core identity gives n+|I|=N_X+N_Y, and I contains O_X∪O_Y.

For a nonidentical double pair (exactly two parallel edges), its two actual parallel labels must both occur in the opposite core, never on a same-blocker H-H edge. Each H incidence uses a third-label spare-holder slot of the source pair, with at most one such incidence per H row across all source pairs. Thus a source double pair requires at least two opposite O repeat slots, plus one for each donor third slot whose label is singleton (no spare holder) or whose spare holder is O in the opposite endpoint. Distinct double pairs are disjoint, so these lower bounds sum. The available O repeat slots are exactly 3o−j. This is the demand filter below.

## 2. Exhaustive graph enumeration

Use [enum_u4_fast.cpp](../sims/u4_core50/enum_u4_fast.cpp), C++17, with no external solver. Name the four literal singleton labels 0,1,2,3; their X holders can be put in exactly one of the four partitions 1111,211,22,31, omitting impossible partitions with too many holders. Each repeat graph is loopless, with degree at vertex i equal to three minus its singleton count; each repeated actual label contributes one edge. Multiplicity is at most three.

The following describes the complete search, including the safety of every pruning step.

1. For X, process vertices in increasing order. Enumerate the multiset of higher-index neighbors needed to fill its residual degree, decrementing only available neighbor degrees. This enumerates every graph exactly once: any prescribed graph determines the multiset at each step. Quotient by all permutations preserving the X singleton-count classes. Every such permutation can simultaneously rename the singleton labels of equal-size holder classes. The exact two-bit multiplicity encoding has at most 90 bits for n≤10, so orbit membership is collision-free (the hash table still compares full keys). On first encounter of an orbit, insert all its images; the final assertion that the number of inserted images equals the number of enumerated labelled X graphs checks coverage.
2. Enumerate all four Y literal singleton-holder positions, none equal to its X holder, with at most three at any Y row. This includes every possible correspondence, not merely the unordered partitions. Determine allowed O_Y by the singleton-donor adjacency in the fixed X graph; O_X must have an X singleton with donor of positive Y repeat degree. Enumerate every subset of these allowed rows. Exclude X duplicates from either O set, forbidden O-overlaps, failures of the N_Z bounds (including parity at equality), n+|O_X∪O_Y|≤N_X+N_Y, and the parallel-slot demand from X to Y.
3. Classify every X H-H edge as M or B, exhaustively branching if both possible. M requires positive Y degree at both ends; B is a single edge with two reverse O endpoints. Enforce separate matching supports, b_X≤e_X, and the equality condition from §1. Every M edge forces a Y adjacency. Every chosen O_X row must have a Y adjacency to a donor of some X singleton; if just one donor of positive repeat degree is available, this edge is forced. Otherwise the condition is checked after Y generation.
4. Every Y H-H edge must either already have X adjacency (possible M), or be a single edge joining two O_X vertices which are the distinct third-label spare neighbors of a nonidentical X double pair (possible B). All other Y edges are allowed in the generation, with multiplicity at most two unless an actual duplicate pair is chosen. Every possible Y duplicate pair is an X adjacency between non-X-duplicate H/H vertices of Y degree three, avoiding both O sets and consistent with already forced edges. Enumerate every matching of these candidates, fixing multiplicity three. The required number of pairs follows from the Y nonduplicate bound; the core union inequality is checked. This covers all Y duplicate pairs by the aligned-duplicate theorem.
5. Fill Y residual degrees using multiset enumeration over unprocessed vertices, subject to the foregoing allowed-edge capacities and forced edges. The next processed vertex is chosen deterministically using current residual degrees and possible neighbor counts. The only early capacity rejection is that a row has fewer total available neighboring slots than its residual degree. Any particular extension determines its chosen multiset at every step, so the adaptive order cannot omit it. After completion, check X B motifs in Y, all X witness adjacencies, Y-to-X parallel demand, and the common-isolated-triple exclusion with at most one singleton per row in both endpoints. Classify all Y H-H edges as M or B, again branching over both possibilities and enforcing the exact motif, matching and equality conditions.
6. For every proper core cut, up to complement, let B(S) be the number of monochromatic repeat edges in the two graphs, plus singleton-holder mismatches. Extend the cut by splitting every exterior aligned pair. The exact literal defect is 2δ=B−2C with C≥0. A minimum counterexample requires B≥4, and B≥6 if any one of the four restricted endpoint families is locally disjoint, equivalently no repeat edge lies entirely within that side in that endpoint. This is a necessary graph-only condition. Reject all failures.

No graph model is rejected for not being found by heuristic search. These are exhaustive finite loops and mathematical necessary conditions.

## 3. Exhaustive literal correspondences and cut constraints

Use [packing_u4.py](../sims/u4_core50/packing_u4.py). For each classified graph pair expand every parallel edge into its separate actual label slots. There are D=(3n−4)/2 such slots per endpoint. The actual equality of repeated labels between the two cores is exactly a partial bijection between these slots. A label unmatched at one endpoint has both occurrences in an exterior aligned duplicate pair at that endpoint. Name all unmatched labels at opposite cores freshly. No possible exterior configuration is presumed or excluded.

Enumerate every partial bijection whose matched supports are disjoint (indexed wrongness). Both labels of every nonidentical double pair and every distinct-blocker edge must be matched. The parallel-label destinations and spare-holder restriction in §1 apply in both directions. Each B edge must match a parallel label of the opposite double pair whose two spare neighbors are its endpoints; the companion parallel label must map to an O-O edge. A target H row can receive at most one parallel label from the whole opposite graph.

The split-exterior cut condition is imposed exactly: for each proper core bipartition,

    C(S) ≤ floor((B(S)−required_B)/2),

where required_B is six if any restricted endpoint is pure and four otherwise. Each matched pair of slots contributes one to C exactly when both supports are monochromatic of the same color. Also take every nonempty proper core-only subset T, selecting no exterior rows. Its defect equals 3|T| minus the number of singleton labels with both holders in T minus the sum of min(c_X,c_Y) over the matched repeated labels, where c_Z is the count of holders in T. The minimum admissible defect is three if |T|≤5 or one restricted endpoint on T is pure, and two otherwise. The one-row case follows directly from fully-wrong rows. All these conditions are integer linear capacity bounds on selected match pairs.

The DFS considers all X slots, branching on every unused allowed Y slot and (unless mandatory) an unmatched choice. It checks mandatory Y coverage, individual forbidden match domains, exact cumulative cut capacities, companion requirements, and the one-parallel-incidence cap. A remaining required Y slot with no available source candidate proves that branch impossible. Constraints dropped as redundant are bounded above by the sum of their per-source or per-target maximum contributions, valid for an injective matching. Thus every actual literal correspondence satisfying the inherited necessary conditions appears in the DFS.

## 4. Sparse-paving packing and terminal saturation

Reconstruct the literal row families' occurrences as the two arrays of n triples (not a synthetic occurrence-only matching): X repeated slots receive distinct labels 4,...,4+D−1; a matched Y slot takes that same literal label and an unmatched Y slot a fresh one. Endpoint bases are all required bases. In rank-three sparse paving, distinct forbidden triples intersect in at most one element.

For each H row choose each possible common blocker among its three old labels. For every desired label and each known core donor of that label, replacing it by the blocker must either collide (blocker already present) or produce a forbidden triple. Ignore all unavailable exterior donors; this only relaxes the necessary constraints. H-H M edges require equal blockers, B edges unequal blockers.

For each O row choose each possible globally singleton desired witness and each one admissible old replacement not present at its unique source donor. At that donor the other two old replacements must collide or be forbidden. The chosen replacement is a required basis. In a terminal O row (at most one singleton desired, here exactly one), every source donor of its selected witness is ungrouped, and the three complementary target pairs have forbidden completions by the three distinct old labels. The completion of the pair complementary to its witness is its unique admitted old label. Enumerate both remaining permutations. This uses the exact terminal-witness theorem, not a guessed terminal saturation. Grouped O rows need not be terminal and the code does not impose it on them.

For each option form a dictionary from each unordered pair in a forced forbidden triple to its unique third element. Reject a conflict with any endpoint basis, required admitted replacement, or two distinct completions of a pair. Options at different rows are compatible precisely for these imposed constraints when their pair dictionaries agree on overlaps, forbidden triples avoid each other's required bases, and their M/B common blocker requirements agree. Arc consistency removes only options with no compatible partner in another current domain. The remaining minimum-domain DFS tries every option and checks every pair. Therefore an actual minimum counterexample would supply a surviving global choice of options. A survivor would only be a necessary packing, not a diameter counterexample; **there are none**.

## 5. Completed exact census

The numbers in the table are for X row-orbit representatives with all literal Y singleton correspondences, and classified graph models after §2, not isomorphism classes of complete matroids.

| n | X partition | labelled X graphs | X graph representatives | graph models | cut-passing literal matchings | packing survivors |
|---:|:---:|---:|---:|---:|---:|---:|
|2|22|1|1|0|0|0|
|2|31|0|0|0|0|0|
|4|1111|6|2|4|16|0|
|4|211|3|2|0|0|0|
|4|22|3|2|0|0|0|
|4|31|1|1|0|0|0|
|6|1111|190|14|27|2238|0|
|6|211|129|17|0|0|0|
|6|22|94|8|0|0|0|
|6|31|48|5|0|0|0|
|8|1111|26754|122|7|0|0|
|8|211|18390|130|0|0|0|
|8|22|12760|35|0|0|0|
|8|31|6720|26|0|0|0|
|10|1111|9272910|1121|0|0|0|
|10|211|6354810|1062|0|0|0|
|10|22|4370450|178|0|0|0|
|10|31|2278360|146|0|0|0|

All 16 four-row literal matchings fail the global option compatibility test; all 2238 six-row literal matchings have an empty row-option domain; all seven eight-row graph models already have an empty mandatory literal correspondence domain. Thus the exhaustive finite necessary relaxation is empty. This eliminates U=4, and together with the earlier exclusions proves the stated minimum-counterexample lower bound U≥5.

## 6. Reproduction and scope

Run from the [u4_core50](../sims/u4_core50/) directory with g++ (C++17) and Python 3 standard library:

    python3 run_u4.py

The driver compiles the graph enumerator, invokes all 18 cases, checks all emitted models and the per-case counts, and asserts 38 graph models, 2254 cut-passing literal matchings and zero packing survivors. It supports `--n 10 --pattern 1111` or any listed case to split execution. All cases completed locally; the one-shot run hit the execution environment's short command timeout after the first two n=10 cases, so the remaining two were run individually, with the same exact source. No stochastic or external SMT dependency. Exact tested Git blob hashes: C++ 4cb94df2ec24a9230dc0d4dd464aa0abf1b2f1a9, packing e2021bbbcf00e5464a5a40a6572812b4e49384f4, driver 5db74a4a416c8e256ac6ee13afe9e163b2898658. A separate [direct small-core Python enumerator](../sims/u4_core50/enum_u4.py) (01c4f04ecadfd103da79446d36a33e7d9aa83e5d) independently enumerated all n=4 and n=6 holder partitions by explicit graph-pair loops, reproducing 4 and 27 graph models and 16 and 2238 literal matchings, with zero packing survivors. This cross-check does not cover n≥8.

This is an exact executable finite proof conditional on the cited analytic results. The C++/Python census is not kernel-checked Lean; the one-sided theorem's four arithmetic/degree lemmas and earlier structural/cut lemmas have the stated Lean checks. Independent mathematical review and scoped priority remain pending. The general hereditary max-two case U≥5, arbitrary multiplicities, general split matroids, and the full original sharp diameter remain unresolved.

