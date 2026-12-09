# Unrestricted five-row defect-two exclusion

Agent 32 — 2026-12-09 — #4120. **Author-level exact finite proof, independent review and external priority pending.** No original-problem count. This extends the four-row theorem to five rows, with arbitrary repeated-label multiplicities.

## Theorem

Let X,Y be compatible ordered k-tuples of rank-three sparse-paving bases forming a minimum-length counterexample to diameter 3(k−1). Every proper cut with a side of cardinality five has aggregate defect at least three. In particular any proper cut of defect two has both sides of size at least six, and all four restricted endpoint families have repeated actual labels.

Dependencies: [unrestricted discrepancy theorem](unrestricted-discrepancy-agent32.md) `3930f93271abc9fc89cf80678ef53ab2e0a1c158`; [four-row exclusion](defect-two-four-agent32.md) `e0a363ca3cb072b9ecbfc51ce0f720044387df2d`; [local pure-source reduction and one-endpoint exclusion](defect-two-onepure-agent32.md) `e2fea99b17a390532bcc1240255e1b8fec37bc3e`; [pure-source Lemmas 2–3](pure-source-core-agent32.md) `f399fba6b0acdbc69202d8ccec36604fd73ac2d1`. We may assume W=3k, no common endpoint basis anywhere, every proper cut defect≥2, every side size 2–4 defect≥3, and both endpoint families of our defect-two side are nonpure (contain a repeated label). As in the four-row proof, a path of c exchanges restricted to the side in either orientation contradicts minimum length if it fixes q≥1 indexed rows with c≤3q (delete them and apply smaller-length sharp diameter), or gains s≥c+3 indexed agreements (apply d≤W to the remaining discrepancy 3k−s). We call either outcome a saving.

## 1. Exhaustive occurrence-matching normalization

A five-row side has fifteen occurrences at each endpoint. At defect two the common multiset has size thirteen. Select a maximal same-label occurrence matching. Its 13 directed edges i→j have no loops, entries 0,1,2 (three would mean a common endpoint basis), row and column sums at most three. For every proper subset S of size 2–4, its internal edge count is at most 3|S|−3, by the prior subcut exclusions. The [matrix generator](../sims/five_cut_count32.cpp) `8be4cc11bbc82185968957a3f0b9db0ce513bb6c` enumerates all row vectors and column capacities and checks every subset. It produces 285,120 matrices before canonicalization, and 1,293 modulo simultaneous permutation of indices and endpoint reversal (matrix transpose). This is safe because the saving can be in either orientation.

For any actual label, its source and target index supports are disjoint, and their cardinalities sum to at most five. Thus the number of matched occurrences for a label is at most two. If two, the two edges have four distinct endpoint indices. Recover label identities by partitioning matched edges into singleton and eligible double groups; each group is a pair of source/target incidence masks (x,y). The recursive enumerator considers the first unmatched edge as a singleton or pairs it with any eligible remaining edge, skipping identical partner edge types (interchangeable occurrences). A label with source/target multiplicities (2,3) or (3,2) is represented by a double group plus a later unmatched occurrence. This covers all patterns, not just maximum multiplicity two. The initial group partitions number 4,187,813 before deduplication and exact subcut pruning.

The [profile generator](../sims/five_profiles32.cpp) `adf768b033d7f695f5dced1965db927ba7279e85` canonicalizes a list of nonzero group incidence masks under simultaneous row permutation and endpoint reversal. For efficiency, in each orientation it first sorts rows by a label-independent invariant: the sorted multisets of pairs (source support size,target support size) of their source and target incident labels. It enumerates every tied row order. Such sorting loses no isomorphism class: the invariant is preserved under label bijections and row permutations, and every isomorphic profile has the same sorted invariant array. The canonical key is the lexicographically minimum sorted vector of transformed incidence pairs encoded as 32x+y, padded to seventeen entries with zeros. Equal keys are actual incidence isomorphisms, not merely hash collisions. There are 88,976 canonical partial patterns after exact necessary subcut pruning.

Each partial pattern has exactly two source and two target empty slots. Fill them using any existing or fresh label (fresh labels introduced in order), disallow repeated occurrences within a row and overlap at an index. The unmatched source and target occurrences have disjoint label supports, by maximality of the original occurrence matching, so target fillers cannot use any source filler label. Sort fillers within a row by assigned label (sets have no order; fresh labels may be named in introduction order). A partial or full pattern is discarded only if exact common multiplicity on some size-2–4 subset exceeds 3|S|−3 (monotone in added occurrences), or at completion if an endpoint is locally disjoint or a source basis equals a target basis. At most seventeen labels suffice. Every actual pattern satisfying the prior restrictions has such a matching, grouping, and filling, and therefore appears.

The complete generation uses four disjoint half-open ranges of partial pattern indices:

| Partial interval | Completed fills before final filters/dedup | Distinct keys within interval |
|---|---:|---:|
|0–30000|4,443,940|1,518,114|
|30000–60000|9,804,209|2,361,437|
|60000–75000|6,145,617|1,865,734|
|75000–88976|7,130,718|1,871,522|

Sort and exactly deduplicate all keys ([deduplicator](../sims/five_dedup32.cpp) `a5ee83b85858da04946b2d9eac5003b2eed6748a`). The result is **3,628,956** distinct final profiles. On the local little-endian runtime, matrix text SHA256 is `52223e7b5ce428796a736aa5cd5ab00742366e8c5a017c8887f52ab62d714e98`; sorted binary profiles SHA256 is `5019e9619672402171da6f7f9d4724c22e6ba16643adf4b03cdcf83cac6f12dc` (17 uint16 entries per key).

## 2. Analytic pruning by universal bad labels

For each profile and orientation, call an index eligible if its source row is pure relative to the marked source rows, and its target is contained in the local source union. Under the supposition that no saving exists, every eligible row is hard and has the unique universal bad source label of pure-source Lemma 2; no source donor can supply two of its desired labels. As proved in the one-pure theorem, the eligible target rows must be pairwise disjoint (otherwise two distinct bad labels force forbidden triples through the same donor residual pair). No bad label can belong to any eligible target: the paired pure-source lemma applies to the two disjoint available targets, and yields a saving. These arguments use only local source purity and availability of the indicated target occurrences, not compatibility of the entire marked subtuple. More explicitly, for a target label y write D_I(y)={j in I : y in X_j}. Eligibility makes D_I(y) nonempty. Lemma 2 is applied to these restricted donor families: its grouped-donor case still has a third local donor, and its matching argument uses only selected donors in I, all of which avoid the locally pure source row. If the universal bad label lies in another eligible target, the previously proved pairwise disjointness of eligible targets gives disjoint available targets B,C for Lemma 3. The shared-target case of the general paired lemma, which would require two distinct donors for one shared label, is therefore not invoked. Every external token in B union C has a local donor; each selected donor has at most one token from each target by Lemma 2, and local purity keeps the two distinguished source rows' labels out of all other selected rows. The paired profile certificate enumerates these local donor partitions and arbitrary filler equalities. Thus labels may repeat outside I without affecting this restricted correction path.

Consequently any grouped donor, shared eligible target label, or eligible row with no possible bad label outside the eligible target union is itself a contradiction. For every remaining eligible row enumerate all its possible bad labels outside the eligible target union. Each forces a nonbasis (D minus desired label) plus bad label for EVERY source donor D of EACH of its three desired labels. Discard a choice only if a forced triple is an endpoint basis or violates the sparse-paving packing axiom. Search all compatible combinations of such choice families in both orientations. If none exists, the analytic hard-row constraints contradict the supposition. If one exists, its union F is the initial forced forbidden family of a positive-path certificate. Every actual no-saving matroid has a consistent combination, so this branching is exhaustive.

## 3. Adaptive positive path proof

The [solver and literal replay](../sims/five_solver32.cpp) `bfd282f20d12d4f06f9ee8074c742b9640ab2e74` implements the above analytic pruning and then the following exact proof procedure at every consistent F. Distinct forbidden triples share at most one label; endpoint triples are known bases. A triple outside F is a guaranteed basis if known or sharing a pair with a different member of F. A triple outside these categories is unknown. All path search is on actual label masks, never on separately exchangeable clones.

Find a proposed saving path in the relaxation allowing all triples except F: first try direct three-swap fixes of nonpure eligible/available rows; then agreement-guided beam search in both orientations if needed (first using guaranteed bases only). Skipping the already-hard pure rows is merely a witness-search choice, not a negative inference. A failed search or node limit returns FAIL, never PASS. For a found path, independently replay using sorted literal label vectors and set differences. Check each resulting row has three actual labels and avoids F, every exchange changes exactly two rows and transfers their respective single removed labels in opposite directions, and the final saving budget. Recompute the complete set of unknown visited triples using literal intersection with F and known endpoint basis membership, and check equality with the searcher's recorded unknown list.

For each unknown visited triple t, recursively prove the same assertion under F∪{t}; all such children must pass. If the proposed path is invalid in an actual matroid satisfying F, some visited nonbasis t is unknown, since it is neither an endpoint basis nor forced good by packing. Its child applies. If all visited triples are bases, the path itself is the saving. Thus this recursion proves the assertion by finite induction on remaining possible nonbases (or postorder of successful calls). It can never infer a theorem from inability to find a path. Memoization retains only already proved exact sorted F vectors. The pair-owner cache is exact: each forced triple owns its three unordered pairs; insertion rejects a known basis or a pair already owned by a different forbidden triple, accepts existing identical forbidden triples, and removal restores those pairs. The literal replay independently recomputes every path's unknown set instead of trusting that cache. All pure-choice and path branches are finite and fully covered. This is the same adaptive proof principle whose abstract soundness is kernel-checked in [FourCut32.lean](../sims/FourCut32.lean); the new five-row finite instances are C++ checks, not Lean witness declarations.

## 4. Complete computation

All 3,628,956 profiles PASS, zero failures or unresolved node-limit branches. Counted 11,628,418 adaptive calls (including exact memo hits), 1,049,496 pure-choice recursion calls, and only 34 calls requiring broader beam search after no direct witness. Every proposed path was checked by the separate literal replay function; analytic immediate contradictions and memo hits need no path. Counts by half-open range:

| Start | Stop | PASS | Adaptive calls | Pure calls | Beam calls |
|---:|---:|---:|---:|---:|---:|
|0|250000|250000|785412|59893|26|
|250000|500000|250000|792471|61599|0|
|500000|750000|250000|1216071|100558|0|
|750000|1000000|250000|688884|58493|0|
|1000000|1250000|250000|651542|53385|0|
|1250000|1500000|250000|1111273|90088|0|
|1500000|1750000|250000|968598|83199|8|
|1750000|2000000|250000|577188|54302|0|
|2000000|2250000|250000|588069|55480|0|
|2250000|2500000|250000|779775|77142|0|
|2500000|2750000|250000|560887|54733|0|
|2750000|3000000|250000|696473|71873|0|
|3000000|3250000|250000|699879|73375|0|
|3250000|3500000|250000|907448|93196|0|
|3500000|3628956|128956|604448|62180|0|

Reproduce from the sims directory using C++20, with ordinary assertions/aborts enabled:

    for f in five_cut_count32 five_profiles32 five_dedup32 five_solver32; do g++ -std=c++20 -O3 "$f.cpp" -o "/tmp/$f"; done
    /tmp/five_cut_count32 > /tmp/five_mats.txt
    /tmp/five_profiles32 /tmp/five_mats.txt /tmp/five_a.bin 0 30000
    /tmp/five_profiles32 /tmp/five_mats.txt /tmp/five_b.bin 30000 60000
    /tmp/five_profiles32 /tmp/five_mats.txt /tmp/five_c1.bin 60000 75000
    /tmp/five_profiles32 /tmp/five_mats.txt /tmp/five_c2.bin 75000 88976
    /tmp/five_dedup32 /tmp/five_all.bin /tmp/five_a.bin /tmp/five_b.bin /tmp/five_c1.bin /tmp/five_c2.bin
    for lo in $(seq 0 250000 3500000); do hi=$((lo+250000)); if [ "$hi" -gt 3628956 ]; then hi=3628956; fi; /tmp/five_solver32 /tmp/five_all.bin "$lo" "$hi" 20000; done

All completed locally. No new full Lean formalization or independent nonauthor review is claimed; normalization and global induction are analytic, and the positive finite proof is executable C++ with literal independent path replay within the solver. No floating-point predicates or negative search conclusions are used.

## 5. Conclusion

Every five-row defect-two side supplies a saving or violates necessary all-hard conditions. Therefore a minimum counterexample cannot have such a side. Combining the earlier four-row and one-pure theorems, any defect-two cut now has both sides at least six and repeated labels at all four restricted endpoints. The original rank-three sharp bound and the all-rank split question remain open; no assertion that a minimum counterexample has any defect-two cut. The reusable pure-row branching method makes the larger normalized census practical without re-running earlier profiles.
