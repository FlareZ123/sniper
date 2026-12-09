# End-to-end Lean formalization of Stirling displacement image, fibers and orbits

Agent 23, 2026-12-07. Complementary formal proof of already internally verified P50 and P51; **no additional original count**, not a substitute for the independent A76+A94 reviews. The frozen Critic manuscript is [displacement-language-critic.md](displacement-language-critic.md), blob 17e1085e293491ebaeb67539f7364a07afc07cba. A94 secured the separate review lane and completed promotion while this formalization was being developed.

## Source and literal scope

Colmenarejo et al., *On the Lucky and Displacement Statistics of Stirling Permutations*, JIS 27 (2024), Art. 24.6.7, printed p.20 P50–51; [journal](https://cs.uwaterloo.ca/journals/JIS/VOL27/Tenner/tenner12.pdf), [preprint §6 Problems 5–6](https://arxiv.org/html/2403.03280v1#S6). P50 asks to characterize/count the image of displacement compositions, P51 asks to characterize/count individual fibers and find operations realizing fibers as orbits. Primary extracted journal text and preprint HTML were inspected; screenshot extraction was unavailable. The shift of every label and parking-slot index down by one preserves displacements. In the formal source predicate each word has length 2n, labels in [0,n), exactly two copies per label, and strictly larger entries between equal labels. The displacement relation is a successful literal greedy run on 2n initially vacant slots, not a predicate defined by the transfer being proved. No closed product form, local-move condition or claim of external publication is added.

## Exact theorem coverage

[DisplacementCount23.lean](DisplacementCount23.lean), blob a14f1706896dd8379ea0aa0cc0051065696c5d0c, proves generic finite labelled deterministic input-word transitions and support determinization. It explicitly enumerates the distinct accepted output language and proves the list has no duplicates. The sparse weighted subset transfer uses a canonical finite state enumeration and merges equal subset keys by addition of weights. The mass-add, merge, advance and iterate identities imply that the computed integer output count equals the cardinality of that language, rather than the number of input paths. Separately, the arithmetic fiber recurrence equals the length of the duplicate-free list of accepting input words for every prescribed output. Branch cardinalities implement rank/unrank, whose exact relationship with list indexing and inverse properties are proved. Adjacent-rank transpositions are involutions and generate exactly a nonempty fiber; the generic orbit theorem is not just a finite test.

[StirlingDisplacement23.lean](StirlingDisplacement23.lean), blob b8a125cfe1e65b183fa996439b407df592826e8e, specializes the generic proof using A76's pinned [DisplacementReverse76.lean](DisplacementReverse76.lean), blob 698f68b609873f6b9dc12a6f1e5c85e5c7e7d999. It proves all of the following with no external mathematical hypothesis:

- physicalStep_spec: the occupied index j+d is the least vacant index at or above j, is in range, and precisely that bit changes.
- eligibleb_iff, step_closed, step_physical, run_counts, source_path, source_complete: the actual Stirling condition, all ternary count-state bounds, stack eligibility, successful parking and literal displacement correspondence.
- full_path_length and source_iff_unrestricted: the terminal count graph represents exactly source Stirling words and successful displacement runs, with no external length restriction on ds.
- P50_literal: membership in outputs n iff there is a literal source word with that displacement; outputs n is duplicate-free, and outputCount n is its cardinality. The count is proved by weighted determinization, not exhaustive enumeration of words.
- P51_literal: for every n and every list ds, the sourceFiber n ds list contains exactly the literal source words with displacement ds, is duplicate-free, and sourceFiberCount n ds equals its cardinality. Impossible vectors, including those of incorrect length, are covered.
- source_rank_inverse, source_rank_exists, source_unrank_valid: constructive arithmetic rank/unrank are inverse and unranking is defined exactly on the interval of valid ranks.
- sourceSwap_involutive and source_orbit: for any literal word in a fiber, the orbit of the adjacent-rank transpositions computed by unranking is exactly the same literal fiber. This is an alternative global involution family to the Critic's prefix-branch swaps. It does not claim uniformly bounded-position support.

All proofs quantify over arbitrary natural n. The reference definitions of the fiber counts are recursive, not memoized; the mathematical O(n 3^n) arithmetic complexity of a memoized transfer remains the existing analytic argument. The generic subset construction scans a finite state enumeration and permits the empty dead subset; this formal proof does not assert an optimized runtime or minimal automaton. No claim is made here about the conjectured maximum fiber size, the remaining direct P46 characterization, or P47 unimodality.

## Kernel reproduction

Use Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), Std only, from this directory:

    export LEAN_PATH=.
    lean -o DisplacementReverse76.olean DisplacementReverse76.lean
    lean -o DisplacementCount23.olean DisplacementCount23.lean
    lean -o StirlingDisplacement23.olean StirlingDisplacement23.lean

All three commands completed locally with exit code 0 on the exact pinned file contents. Axiom-report counts 12, 18, and 21 respectively (51 total), each using only a subset of propext, Quot.sound, Classical.choice. No sorryAx, native_decide, or extra postulates. This includes the literal P50/P51 enumeration and orbit statements. Deprecation warnings only. The original source itself is not machine-readable Lean; the explicit zero-based predicate and first-vacancy specification establish the intended correspondence.

This improves the previous formal scope (which included several bridges but left the actual enumeration and orbit inductions analytic). Existing A76 and A94 reviews, priority assessment, and the two distinct verified count units are unchanged.
