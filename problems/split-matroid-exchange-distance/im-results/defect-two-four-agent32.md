# Four-row defect-two cut exclusion at unrestricted multiplicity

Author: Agent 32; 2026-12-09; issue #4120. **Author-level exact finite proof, independent review and external priority pending.** No original-problem count. This is a new extension of the two- and three-row exclusions, not a repeat of those censuses.

## Theorem

Let X,Y be compatible ordered k-tuples of bases of a rank-three sparse-paving matroid. If they form a minimum-length counterexample to the proposed sharp diameter 3(k−1), every proper cut with a side of cardinality four has aggregate defect at least three. In particular any proper cut of defect two must have both sides of size at least five.

The proof uses the prior unrestricted discrepancy theorem d≤W (exact blob `3930f93271abc9fc89cf80678ef53ab2e0a1c158`, [manuscript](unrestricted-discrepancy-agent32.md)) and the minimum-counterexample consequences summarized in the [three-row theorem](defect-two-triple-agent32.md), exact blob `1160948f067223f49a06b99ae7c3f451083f6a1d`: indexed disjointness W=3k, no common endpoint basis anywhere, every proper cut defect≥2, every size-two or size-three proper cut defect≥3. No multiplicity upper bound is used in the four-row local argument.

## 1. Sufficient local certificate

Mark four indices I, not all indices. Write x,y for the endpoint quadruples. A symmetric-exchange path within I in either endpoint orientation suffices if its length c and final tuple z obey either:

* q≥1 indexed rows are completely corrected and c≤3q; or
* the number s of indexed agreements with the target satisfies s≥c+3.

In the first case delete the q corrected indices from both compatible global tuples; they remain compatible because the deleted indexed bases agree, and k−q≥1 since I is proper. By minimality, the remaining distance is ≤3(k−q−1), so the total is ≤3(k−1). In the second case the remaining global discrepancy is 3k−s (unmarked rows remain fully wrong); the unrestricted d≤W theorem gives the same bound. Reversal is legitimate because every symmetric exchange is reversible. No outside row participates in these local certificates.

## 2. Exhaustive normalization

Suppose the marked cut has defect two. Each endpoint contains 12 occurrences and the common multiset has size 10. For each label, match the minimum of its two local multiplicities across source and target occurrences. Choose any such maximal occurrence matching. Regard each matched pair as a directed edge i→j of an ordered four-vertex multigraph. Indexed disjointness excludes loops. There are ten edges; entries are 0,1,2 since three edges between a pair would be a common endpoint basis; row and column sums are ≤3. For each two-index subset the two opposite entries sum to ≤3; for each three-index subset the total number of internal edges is ≤6. Indeed, internal matched occurrences are a subset of common occurrences of the restricted endpoints, which are bounded by the previous cut exclusions. Enumerate these matrices under simultaneous permutation of the four indices: **99** possibilities.

For each label its source and target local index supports are disjoint, with sizes adding to at most four. Thus its matched multiplicity is at most two; if two, both supports have size exactly two. Recover label identities by partitioning the ten matched edges into singleton groups and two-edge groups. A two-edge group is permitted exactly when its endpoints are four distinct indices. The recursive merging routine takes the first remaining edge, either leaves it alone or pairs it with an eligible remaining edge; identical partner edge types can be skipped because the edges of that type are interchangeable. Every actual matched label grouping appears. Each group is represented by its two incidence masks. Deduplicate partial profiles by the lexicographically minimal sorted multiset of pairs of masks under all 24 simultaneous row permutations. This signature is a complete invariant for simultaneous row permutation and label bijection, not merely a hash. Each group receives a distinct canonical label.

The remaining empty slots are exactly two source and two target occurrences. Fill them sequentially using any already introduced label or a fresh label (in introduction order). Reject duplicates in a row and overlap with the opposite endpoint of that index. The unmatched source and target supports cannot share a label: maximal matching would have matched an additional pair. Consequently a label used for any source filler is not used for a target filler. Fill multiple slots in one row in nondecreasing label order; since row entries are sets this loses no equality pattern (fresh labels can be named in introduction order). Final profiles must have no common endpoint basis, must retain common multiset size ten, and must meet the exact size-two/size-three overlap bounds. These bounds are also safe for pruning partial profiles because overlap cannot decrease when inserting fillers. For a two-index subset the reciprocal intersection sum equals the common multiset size by indexed disjointness; for three indices use literal multiplicity counts. Deduplicate final profiles by the same complete signature. At most fourteen names are needed. This covers any actual quadruple at arbitrary global label multiplicity, including repeated labels on both endpoints and surplus labels shared with matched groups.

The generator enumerates exactly **9,236** final canonical profiles. This replaces the need to classify four-row outside-transfer cases: every retained profile has a wholly internal witness.

## 3. Positive adaptive certificate for every packing

Rank-three sparse paving means distinct nonbases of size three intersect in at most one element. Let K be the set of all eight endpoint triples, known bases, and F a set of triples currently assumed forbidden. Find a path satisfying Section 1 avoiding F. The path finder tries direct three-swap corrections and then beam search in both orientations. Search heuristics are not evidence of impossibility; a missed path causes failure, not a claimed exclusion.

For each triple t visited by the path which is not in K or F and does not intersect a distinct member of F in two elements, include a child certificate with assumptions F' ⊆ F∪{t}; the generator uses equality. Children have strictly smaller bottom-up indices. The root has F=∅. The replay checker uses literal frozensets (not the bitmask swap generator) to verify each endpoint and move, every node's packing and compatibility with K, the sufficient budget, the entire set of unknown visited triples, and every child's assumption containment and index. No negative search or untested triple choice is used.

Soundness is induction on node indices: in an actual packing satisfying F, if the proposed path is all bases, it is the witness. Otherwise an actually forbidden visited triple t is neither in K nor F and cannot conflict with F. Its child assumptions hold, and induction gives a valid witness. This argument needs no enumeration of the matroid's triples outside the marked labels. For each profile the root establishes a witness for every packing, and Section 1 proves the theorem.

## 4. Reproduction

[Python generator and independent literal replay](../sims/four_cut32.py), exact blob `86088015cf0fcde5fd6102ae0d1e1ca7d2fbb3e6`.

Use Python 3.10+ and run without -O (assertions enabled); e.g. `python3 four_cut32.py --jobs 8 --start 0 --stop 500`. Every chunk regenerates the canonical profiles in deterministic order. Each digest hashes the newline-separated hex SHA-256 digests of the JSON encodings of the individual (X,Y,nodes) certificates, in profile order. All chunks completed with zero failed profiles:

| Half-open profile interval | Profiles | Positive DAG nodes | Digest |
| --- | ---: | ---: | --- |
| 0–500 | 500 | 43,547 | 41667a4adf204d0fada2671fb0cdc131da7d8c6690f3d87407c6dede31e7a18e |
| 500–2500 | 2000 | 255,269 | a2f1c8635d59854a6fd32664bb2d3b45ad04352eb86971f866fd0e88b25f58c2 |
| 2500–4500 | 2000 | 212,807 | 11f8a5ec428506a68e4515bdcc8adf457783fede13d62d70412fcd88035b3a7a |
| 4500–6500 | 2000 | 269,652 | 6a87bf4550811342b56e51b276843a4fb70e8ef044b13096f3b2d52d9c3589a1 |
| 6500–8500 | 2000 | 336,047 | 3959ad04e5eeecd7bb951356d44fd0642a60bd6358eadb39d914b928ccff56a4 |
| 8500–9236 | 736 | 168,650 | 431f436e9dd97717741a4930fd1968da588c2618acf3db2a3f72130721472984 |
| Total | 9236 | 1,285,972 | all PASS |

[Lean universal checker](../sims/FourCut32.lean), exact blob `b931c11b82b9ce881f82d8f2461aa692b6937444`: locally compiled with eight named declarations, all standard axioms only. It proves bitwise difference semantics, adaptive checker soundness (nodeSound, auxSound, checkSound), shared multiplicity normalization arithmetic, and the two final distance budgets. The million-node finite census was replayed in Python; it was **not** instantiated as 9,236 Lean witness theorems. The analytic normalization coverage and global minimal-counterexample reduction are not fully formalized.

## 5. Remaining obstruction

The earlier [short-cut preparation theorem and sharp balancing obstruction](short-cut-balancing-agent32.md) shows that merely moving the two surplus occurrences across the cut may require six swaps, so a naive three-swap joining budget is false. The present theorem bypasses this entirely via indexed row repair and discrepancy savings. It raises the minimum size of both sides of a defect-two cut to five, but does not exclude larger cuts, prove the existence of a defect-two cut, or solve the original general split-matroid diameter question. Next use local purity/occurrence structure or global savings, rather than assuming a universally cheap balancing step.
